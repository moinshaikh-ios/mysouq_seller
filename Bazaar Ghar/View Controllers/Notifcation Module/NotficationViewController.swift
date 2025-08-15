//
//  NotficationViewController.swift
//  Bazaar Ghar
//
//  Created by Zany on 20/12/2023.
//

import UIKit
import SocketIO
import SwiftyJSON


class NotficationViewController: UIViewController {
    @IBOutlet weak var NotificationTableView: UITableView!
    @IBOutlet weak var emptyLbl: UILabel!
    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }

    var manager:SocketManager?
    var socket: SocketIOClient?
    var messageItem = [[String : Any]]() {
        didSet {
            if messageItem.count > 0 {
                emptyLbl.isHidden = true
            }else {
                emptyLbl.isHidden = false
            }
        }
    }
    
    var customer = String()
    var notificationId = String()
    var token = String()
    var nID = String()
    var vID = String()
    override func viewDidLoad() {
        super.viewDidLoad()

        NotificationTableView.dataSource  = self
        NotificationTableView.delegate = self
        mySwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)


    }
    override func viewWillAppear(_ animated: Bool) {
        mySwitch.isOn = false
        self.SocketConeect()
        self.NotificationTableView.reloadData()
    }
    
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }

    
    private func VideoRoom(customer:String,notificationId:String, token:String){
        APIServices.videoRoom(customer: customer, notificationId: notificationId, token: token){[weak self] data in
            switch data{
            case .success(let res):
                self?.getVideoToken(room: res.socketid ?? "", token: AppDefault.accessToken, notificationId: notificationId)
               case .failure(let error):
                print(error)
            }
        }
    }
    private func getVideoToken(room:String, token:String, notificationId:String){
        APIServices.getVideoToken(room: room, token: token){[weak self] data in
            switch data{
            case .success(let res):
                
                self?.socket?.emit("notifyChineseBell", ["status":"accept", "id": notificationId , "videoCallId":room])
                
                
                 let vc = VideoViewController.getVC(.main)
                vc.accessToken = res
                vc.videoCallId = room
                self?.navigationController?.pushViewController(vc, animated: true)

               case .failure(let error):
                print(error)
            }
        }
    }
}
  extension NotficationViewController:UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.messageItem.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationTblCell", for: indexPath) as! NotificationTblCell
        let data = messageItem[indexPath.row]
        
        cell.inbox_lbl.text =  data["fullname"] as? String ?? "N/A"
        cell.selectionStyle = .none
        cell.userDescriptioLbl.text  = data["description"] as? String ?? "No Description"
        cell.namelbl.text = (data["fullname"] as? String)?.first?.description ?? "N/A"
        
        if let action = data["action"] as? String {
            if action == "reject" {
                cell.statusLabel.text = "Cancelled"
            }else {
                cell.statusLabel.text = "Accepted"
            }
            cell.acceptBtn.isHidden = true
            cell.cancelBtn.isHidden = true
            cell.statusLabel.isHidden = false
        } else {
            cell.acceptBtn.isHidden = false
            cell.cancelBtn.isHidden = false
            cell.statusLabel.isHidden = true
        }

        cell.acceptBtn.tag = indexPath.row
        cell.cancelBtn.tag = indexPath.row
        cell.acceptBtn.addTarget(self, action: #selector(AcceptBtnTap(_:)), for: .touchUpInside)
        cell.cancelBtn.addTarget(self, action: #selector(CancelBtnTap(_:)), for: .touchUpInside)

        return cell
    }
    
      @objc func AcceptBtnTap(_ sender: UIButton) {
          let data = messageItem[sender.tag]
          let sellerID = data["sellerId"] as? String ?? ""
          let notificationID = data["id"] as? String ?? ""
        VideoRoom(customer: sellerID, notificationId: notificationID, token: AppDefault.accessToken)
      }
      
      @objc func CancelBtnTap(_ sender: UIButton) {
          let data = messageItem[sender.tag]
          let notificationID = data["id"] as? String ?? ""
          self.socket?.emit("notifyChineseBell", ["status": "reject", "id": notificationID])
      }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 90
    }
}

extension NotficationViewController {
    func SocketConeect() {
       
        manager = SocketManager(socketURL: AppConstants.API.chinesBellUrl, config: [.log(true),
                                                                                  .compress,
                                                                                  .forceWebsockets(true),.connectParams( ["token":AppDefault.accessToken])])
        socket = manager?.socket(forNamespace: "/chat/v1/notification")

        socket?.on(clientEvent: .connect) { (data, ack) in
            self.socket?.emit("allNotifications", ["userId":AppDefault.currentUser?.id ?? "","page":1,"limit":100])
            self.socket?.emit("unreadNotifications", ["userId":AppDefault.currentUser?.id ?? ""])
           }
        
        self.socket?.on("allNotifications") { data, ack in
            
            if let rooms = data.first as? [String: Any]{
                if let item = rooms["results"] as? [[String: Any]]{
                    
                    self.messageItem.removeAll()
                    
                    self.messageItem = item // Store raw dictionaries directly

                
                    self.NotificationTableView.reloadData()
                    
                }
 
            }
        }
        
        self.socket?.on("notifyChineseBell") { data, ack in
            print("chinise bell",data)
            if let rooms = data.first as? [String: Any]{
                if let item = rooms["message"] as? String{
                        self.socket?.emit("allNotifications", ["userId":AppDefault.currentUser?.id ?? "","page":1,"limit":100])
                }
            }
        }
    
        self.socket?.on("unreadNotifications") { data, ack in
            print("chinise bell",data)
            
        }
       
        self.socket?.on("chineseBell") { data, ack in
            print("chinise bell",data)
            if let rooms = data.first as? [String: Any] {
                
                // Parse the data into a JSON object (or directly access dictionary values)
                let obj = notificationmodel(jsonData: JSON(rooms))
                
                // Insert the new notification at the top of the `messageItem` array
                self.messageItem.insert(rooms, at: 0)
                
                self.NotificationTableView.reloadData()
                
            }
          
        }
        
        socket?.connect()
        
        socket?.on(clientEvent: .disconnect) { data, ack in
           // Handle the disconnection event
           print("Socket disconnected")
       }
      
    }

    
}
