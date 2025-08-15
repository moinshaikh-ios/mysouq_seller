//
//  OrdersViewController.swift
//  Bazaar Ghar
//
//  Created by Developer on 17/10/2023.
//

import UIKit
import Presentr

class OrdersViewController: UIViewController , UITabBarDelegate{
    
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var allorderlbl: UILabel!
    @IBOutlet weak var ordersTblV: UITableView!
    @IBOutlet weak var emptyLbl: UILabel!


    var orderResponse: [MyOrderResult]? {
        didSet {
            if orderResponse?.count ?? 0 > 0 {
                emptyLbl.isHidden = true
            }else {
                emptyLbl.isHidden = false
            }
        }
    }

    var orderItems: [NewOrderItem]?
    var myString: String = ""
    var iscomehome = Bool()
    var status = String()
    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        mySwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)
        NotificationCenter.default.addObserver(self, selector: #selector(self.methodOfReceivedNotification(notification:)), name: Notification.Name("ishome"), object: nil)

    }
    
    func LanguageRender(){
        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
        allorderlbl.text = "allorders".pLocalized(lang: LanguageManager.language)

    }
    
    @objc func methodOfReceivedNotification(notification: Notification) {
        let status = notification.userInfo?["status"] as? String
        self.status = status ?? ""
        iscomehome = true
        
    }
    
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }
    
    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
        mySwitch.isOn = false
        self.navigationController?.navigationBar.isHidden = true
        if(AppDefault.currentUser?.role == "requestedSeller"){
         
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }
        if AppDefault.currentUser?.sellerDetail == nil {
            let vc = createStore_popupViewController.getVC(.main)
            guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: createStore_popupViewController.self)) as? createStore_popupViewController else {return}
            let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.23), center: .center))
            presenter.roundCorners = true
            presenter.cornerRadius = 10
            vc.isComeFrom = "home"
            vc.nav = navigationController
            UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else {
            if iscomehome {
                allorderfilteredapi(limit: 20, page: 1, sortBy: "-createdAt", status: status)
            }else {
                myOrders(limit: 20, page: 1, sortBy: "-createdAt")
            }
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        if self.tabBarController?.selectedIndex == 1 {
            iscomehome = false
        }
    }
 
    func myOrders(limit:Int,page:Int,sortBy:String){
        APIServices.myorder(limit:limit , page: page, sortBy: sortBy){[weak self] data in
            switch data{
            case .success(let res):
              print(res)
                self?.orderResponse = res.results ?? []
//                for i  in res.results ?? []{
//                    self?.orderItems = i.orderItems
//                }
                self?.ordersTblV.reloadData()
             
            case .failure(let error):
                print(error)
            }
        }
    }
    func allorderfilteredapi(limit:Int,page:Int,sortBy:String,status:String){
        APIServices.allorderfiltered(limit:limit , page: page, sortBy: sortBy, status: status){[weak self] data in
            switch data{
            case .success(let res):
              print(res)

                self?.orderResponse = res.results ?? []
                
                self?.ordersTblV.reloadData()
            case .failure(let error):
                print(error)
            }
        }
    }

    @IBAction func logoBtnTapped(_ sender: Any) {
        tabBarController?.selectedIndex = 0
    }
    

}

extension OrdersViewController: UITableViewDelegate, UITableViewDataSource {
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
                return orderResponse?.count ?? 0
        }
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let gradientLayer = CAGradientLayer()
            let cell = tableView.dequeueReusableCell(withIdentifier: "MyOrderCell", for: indexPath) as! MyOrderCell
               
                let data = orderResponse?[indexPath.row]
                cell.selectionStyle = .none
           
            cell.deliverychargeslbl.text = "deliverycharges".pLocalized(lang: LanguageManager.language)
            cell.orderIdlbl.text = "orderid".pLocalized(lang: LanguageManager.language)
            cell.orderItemsResponse = data
                
                cell.orderId.text = data?.orderID ?? ""
                cell.orderTotalprice.text = ("SAR \(data?.subTotal ?? 0)")
            
                cell.orderBtn.setTitle(orderResponse?[indexPath.row].orderStatus?.name ?? "", for: .normal)
                
                
                if(orderResponse?[indexPath.row].orderStatus?.name ?? "" == "cancel"){
                    cell.orderBtn.setTitle("Cancelled", for: .normal)
                    cell.orderBtn.backgroundColor = UIColor(hexString: "FE0909")
                }else if(orderResponse?[indexPath.row].orderStatus?.name ?? "" == "ready"){
                    cell.orderBtn.setTitle("Ready", for: .normal)
                    cell.orderBtn.backgroundColor = UIColor(hexString: "FE0909")
                }else if(orderResponse?[indexPath.row].orderStatus?.name ?? "" == "completed"){
                    cell.orderBtn.setTitle("Completed", for: .normal)
                    cell.orderBtn.backgroundColor = UIColor(hexString: "00CE00")
                }else if(orderResponse?[indexPath.row].orderStatus?.name ?? "" == "delivered"){
                    cell.orderBtn.setTitle("Delivered", for: .normal)
                    cell.orderBtn.backgroundColor = UIColor(hexString: "09BBFE")
                }else if(orderResponse?[indexPath.row].orderStatus?.name ?? "" == "new"){
                    cell.orderBtn.setTitle("New", for: .normal)
                    cell.orderBtn.backgroundColor = UIColor(hexString: "FE0909")
                }
                else{
                    cell.orderBtn.setTitle("Confirmed", for: .normal)
                    cell.orderBtn.backgroundColor = UIColor(hexString: "00CE00")
                }
               
   
                 return cell
        }
        func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            let item = orderResponse?[indexPath.row]
            if(item?.orderItems?.count ?? 0 == 1){
                return CGFloat(275 * (item?.orderItems?.count ?? 0))
            }else{
                
                let value = 160
                let height = 115 * (item?.orderItems?.count ?? 0)
                
                
                return CGFloat(value + height)
            }
         
          
        }
        
        func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
          
            let vc = OrderDetails_VC.getVC(.main)
            vc.orderItems = orderResponse?[indexPath.row].orderItems
            vc.orderStatusname = orderResponse?[indexPath.row].orderStatus?.name ?? ""
            vc.orderResult = orderResponse?[indexPath.row]
//            vc.orderItems = orderItems
            self.navigationController?.pushViewController(vc, animated: false)
        }
      
        
    }
