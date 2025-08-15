//
//  Inbox_VC.swift
//  bazaar Ghar
//
//  Created by Umair ALi on 25/08/2023.
//

import UIKit
import SocketIO
import SwiftyJSON
import Presentr
import Foundation

class Inbox_VC: UIViewController {
    @IBOutlet weak var Inbox_tableview: UITableView!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var livelbl: UILabel!

    @IBOutlet weak var nochatrecord_lbl: UILabel!
    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
  
  
    var manager:SocketManager?
    var socket: SocketIOClient?
    var isrelaoddaataa = false
    
   
    var messages: [PMsg]? = nil {
           didSet {
               filteredMessages = messages ?? []
           }
       }
       var filteredMessages: [PMsg]? = nil {
           didSet {
               if filteredMessages?.count ?? 0 > 0 {
                   nochatrecord_lbl.isHidden = true
               }else {
                   nochatrecord_lbl.isHidden = false
               }
               Inbox_tableview.reloadData()
           }
       }


    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationController?.navigationBar.isHidden = true
        self.connectSocket()

        Inbox_tableview.dataSource  = self
        Inbox_tableview.delegate = self
        searchTF.delegate = self
        searchTF.returnKeyType = .search
        mySwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)
        searchTF.addTarget(self, action: #selector(searchTextChanged), for: .editingChanged)

    }
    
    @objc func searchTextChanged() {
          guard let searchText = searchTF.text?.lowercased(), !searchText.isEmpty else {
              filteredMessages = messages ?? []
              return
          }
          
          filteredMessages = messages?.filter { message in
              guard let customerName = message.idarray?.customerName?.lowercased() else { return false }
              return customerName.contains(searchText)
          } ?? []
      }
    
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }
    
    func languagerender() {
        searchTF.attributedPlaceholder = NSAttributedString(string:"search".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        Inbox_tableview.isUserInteractionEnabled = true
        languagerender()
        mySwitch.isOn = false
        if(AppDefault.currentUser?.role == "requestedSeller"){
            
            let vc = Nonactive_Popup.getVC(.main)
            vc.isComeFrom = "inboxPage"
            
            let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
            presenter.roundCorners = true
            presenter.cornerRadius = 10
            presenter.backgroundTap = .noAction
            
            vc.nav = navigationController
            UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        } else {
            if AppDefault.currentUser?.sellerDetail == nil {
                let vc = createStore_popupViewController.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: createStore_popupViewController.self)) as? createStore_popupViewController else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.23), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                vc.isComeFrom = "home"
                vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
            }
        }
    }

   
    @IBAction func logoBtnTapped(_ sender: Any) {
        tabBarController?.selectedIndex = 0
    }
    
//    deinit {
//            // Disconnect the socket when the view controller is deallocated
//        socket?.disconnect()
//        }
    
}
extension Inbox_VC:UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredMessages?.count ?? 0
        }
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "Inbox_TableViewCell", for: indexPath) as! Inbox_TableViewCell
            let data = filteredMessages?[indexPath.row]
            cell.inbox_lbl.text = data?.idarray?.customerName
            cell.selectionStyle = .none
            cell.namelbl.text = data?.idarray?.brandName?.first?.description ?? ""
            if data?.unreadCount ?? 0 > 0 {
                cell.lblcount.isHidden = false
                cell.lblcount.text = (data?.unreadCount ?? 0) > 9 ? "9+" : "\(data?.unreadCount ?? 0)"
            } else {
                cell.lblcount.isHidden = true
            }
            return cell
        }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        Inbox_tableview.isUserInteractionEnabled = false
        var ispass = false
        self.isrelaoddaataa = true
        let data = filteredMessages?[indexPath.row]
        self.socket?.emit("room-join", ["brandName":data?.idarray?.brandName ?? "","customerId":data?.idarray?.customerId ?? "","isSeller":true,"sellerId":data?.idarray?.sellerId ?? "","storeId":data?.idarray?.storeId ?? "","options":["page":1,"limit":200]])
        self.socket?.on("room-join") { datas, ack in
            if let rooms = datas[0] as? [String: Any]{
                
                var obj = PuserMainModel()
                
                do {
                    // Convert the dictionary to JSON data
                    let jsonData = try JSONSerialization.data(withJSONObject: rooms, options: .prettyPrinted)
                    
                    // Convert JSON data to a string
                    if let jsonString = String(data: jsonData, encoding: .utf8) {
                        print(jsonString)
                        let jsonData = jsonString.data(using: .utf8)!
                        let parsedData = try JSONDecoder().decode(PuserMainModel.self, from: jsonData)
                     
                        obj = parsedData
                        
                    }
                } catch {
                    print("Error converting dictionary to JSON: \(error)")
                }
                print(obj)
                if(ispass == false){
                    let vc = ChatViewController.getVC(.main)
                    vc.socket = self.socket
                    vc.manager = self.manager
                    vc.messages = data
                    vc.latestMessages = obj.messages?.chat
                    vc.PuserMainArray = obj
                    self.navigationController?.pushViewController(vc, animated: true)
                    ispass = true
                }
            }
        }
        
     
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
}
extension Inbox_VC{
    
    
    
     func connectSocket() {
        
         
         
       
         manager = SocketManager(socketURL: AppConstants.API.baseURLChat, config: [.log(true),
                                                                                   .compress,
                                                                                   .forceWebsockets(true),.connectParams( ["token":AppDefault.accessToken])])
         socket = manager?.socket(forNamespace: "/chat/v1/message")
 
        
         if((self.socket?.connect()) != nil){
             
         }else{
          
             socket?.connect()
         }
        
        
         socket?.on(clientEvent: .connect) { (data, ack) in
           
            
            
             self.socket?.emit("allUnread", ["userId":AppDefault.currentUser?.id ?? ""])
             print(self.socket?.status)
             print("socketid " + (self.socket?.sid ?? ""))
            print("Socket Connected")
            
        
            
            }
            
        
    
        self.socket?.on("allUnread") { data, ack in
            if let rooms = data.first as? [[String: Any]]{
                print("json ---------", "\(rooms)"  , "---------------")
                
                
                
                
                
                
                var messageItem: [PMsg] = []

                // Parse the JSON array
          
                

                // Loop through each item and append to the messageItem array
                for item in rooms {
                
                    
                    do {
                        // Convert the dictionary to JSON data
                        let jsonData = try JSONSerialization.data(withJSONObject: item, options: .prettyPrinted)
                        
                        // Convert JSON data to a string
                        if let jsonString = String(data: jsonData, encoding: .utf8) {
                            print(jsonString)
                            let jsonData = jsonString.data(using: .utf8)!
                            let parsedData = try JSONDecoder().decode(PMsg.self, from: jsonData)
                            messageItem.append(parsedData)
                            
                            
                        }
                    } catch {
                        print("Error converting dictionary to JSON: \(error)")
                    }
                    
                    
                    
                 
                }
             
                   
                self.messages = messageItem
                if messageItem.count > 0 {
                   self.nochatrecord_lbl.isHidden = true
                }else{
                 self.nochatrecord_lbl.isHidden = false

                }
                
                self.Inbox_tableview.reloadData()
                
              
               
                
            }
        }
         
         
         
//         self.socket?.on("unread") { data, ack in
//             if let rooms = data[0] as? [[String: Any]]{
//                 print(rooms)
//             }
//         }
//         self.socket?.on("newChatMessage") { data, ack in
//             if let rooms = data[0] as? [[String: Any]]{
//                 print(rooms)
//             }
//         }
//         }
//         self.socket?.on("messages") { data, ack in
//             if let rooms = data[0] as? [[String: Any]]{
//                 print(rooms)
//             }
//         }
         
         
         
         socket?.on(clientEvent: .disconnect) { data, ack in
            // Handle the disconnection event
            print("Socket disconnected")
        }
        
        
      
    
       
    }
   
  
    
    
}
extension Inbox_VC: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == searchTF {
            textField.resignFirstResponder()
            searchTextChanged()
            return true
        }
        return false
    }
}
