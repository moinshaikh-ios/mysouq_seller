//
//  HomeController.swift
//  Bazaar Ghar
//
//  Created by Developer on 12/09/2023.
//
import UIKit
import SocketIO
import SwiftyJSON
import MarqueeLabel
import Presentr
import Alamofire

class HomeController: UIViewController {
    
    @IBOutlet weak var videoOndemandHeight: NSLayoutConstraint!
 
    @IBOutlet weak var mainview_height: NSLayoutConstraint!
    @IBOutlet weak var welcomebacklbl: MarqueeLabel!
    @IBOutlet weak var homeitemlbl: UITabBarItem!
    @IBOutlet weak var bulkuploadbtnlbl: UIButton!
    @IBOutlet weak var addanewbtnlbl: UIButton!
    @IBOutlet weak var downloadbtnlbl: UIButton!
    @IBOutlet weak var bulkuploadlbl: UILabel!
    @IBOutlet weak var productlbl: UILabel!
    @IBOutlet weak var golivebtnlbl: UIButton!
    @IBOutlet weak var recordbtnlbl: UIButton!
    @IBOutlet weak var videolbl: UILabel!
    @IBOutlet weak var cancelledlbl: UILabel!
    @IBOutlet weak var deliveredlbl: UILabel!
    @IBOutlet weak var confirmedlbl: UILabel!
    @IBOutlet weak var newlbl: UILabel!
    @IBOutlet weak var countviewallbtn: UIButton!
    @IBOutlet weak var viewallbtn: UIButton!
    @IBOutlet weak var videoondemandlbl: UILabel!
    @IBOutlet weak var videoondemandtableview: UITableView!
    @IBOutlet weak var orderslbl: UILabel!
    @IBOutlet weak var chatresponseratelbl: UILabel!
    
    @IBOutlet weak var Videoviewallbtn: UIButton!
    @IBOutlet weak var videoondemandlbll: UILabel!
    @IBOutlet weak var positivefeedbacklbl: UILabel!
    @IBOutlet weak var shipontimelbl: UILabel!
    @IBOutlet weak var totalorders: UILabel!
    @IBOutlet weak var completedorderslbl: UILabel!
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var followerslbl: UILabel!
    @IBOutlet weak var cencelled: UILabel!
    @IBOutlet weak var delivered: UILabel!
    @IBOutlet weak var confirmed: UILabel!
    @IBOutlet weak var new: UILabel!
    @IBOutlet weak var chatResponseRate: UILabel!
    @IBOutlet weak var positiveFeedback: UILabel!
    @IBOutlet weak var shipOnTime: UILabel!
    @IBOutlet weak var totalOrder: UILabel!
    @IBOutlet weak var completeOrder: UILabel!
    @IBOutlet weak var followers: UILabel!
    @IBOutlet weak var viewallbtnlbll: UIButton!
    @IBOutlet weak var notificationCount: UILabel!

    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    var manager:SocketManager?
    var socket: SocketIOClient?
    var messageItem = [[String : Any]]()

    var customer = String()
    var notificationId = String()
    var token = String()
    var nID = String()
    var vID = String()
    override func viewDidLoad() {
        super.viewDidLoad()
     
        videoondemandtableview.delegate = self
        videoondemandtableview.dataSource = self
        notificationCount.layer.cornerRadius = 10
        notificationCount.layer.masksToBounds = true
        
        
        mySwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)
        welcomebacklbl.type = .continuous
        welcomebacklbl.scrollDuration = 5.0
        welcomebacklbl.animationCurve = .easeInOut
        welcomebacklbl.fadeLength = 10.0
        welcomebacklbl.leadingBuffer = 30.0
        welcomebacklbl.trailingBuffer = 20.0

    }
    
 
    
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }

    
    func LanguageRender(){
            livelbl.text = "live".pLocalized(lang: LanguageManager.language)
//            homeitemlbl.title = "home".pLocalized(lang: LanguageManager.language)
        videoondemandlbll.text = "videoondemand".pLocalized(lang: LanguageManager.language)
         
            followerslbl.text = "followers".pLocalized(lang: LanguageManager.language)
            completedorderslbl.text = "colmpletedorders".pLocalized(lang: LanguageManager.language)
            totalorders.text = "totalorders".pLocalized(lang: LanguageManager.language)
            shipontimelbl.text = "shipontime".pLocalized(lang: LanguageManager.language)
            positivefeedbacklbl.text = "positivefeedback".pLocalized(lang: LanguageManager.language)
            chatresponseratelbl.text = "chatresponserate".pLocalized(lang: LanguageManager.language)
            orderslbl.text = "orders".pLocalized(lang: LanguageManager.language)
            viewallbtn.setTitle("viewall".pLocalized(lang: LanguageManager.language), for: .normal)
            newlbl.text = "new".pLocalized(lang: LanguageManager.language)
            confirmedlbl.text = "confirmed".pLocalized(lang: LanguageManager.language)
            deliveredlbl.text = "delivered".pLocalized(lang: LanguageManager.language)
            cancelledlbl.text = "cancelled".pLocalized(lang: LanguageManager.language)
            videolbl.text = "video".pLocalized(lang: LanguageManager.language)
            recordbtnlbl.setTitle("record".pLocalized(lang: LanguageManager.language), for: .normal)
            golivebtnlbl.setTitle("golive".pLocalized(lang: LanguageManager.language), for: .normal)
            productlbl.text = "products".pLocalized(lang: LanguageManager.language)
            bulkuploadlbl.text = "Bulkupload".pLocalized(lang: LanguageManager.language)
            downloadbtnlbl.setTitle("downloadnow".pLocalized(lang: LanguageManager.language), for: .normal)
            addanewbtnlbl.setTitle("addanew".pLocalized(lang: LanguageManager.language), for: .normal)

            bulkuploadbtnlbl.setTitle("bulkupload".pLocalized(lang: LanguageManager.language), for: .normal)
            viewallbtn.setTitle("viewall".pLocalized(lang: LanguageManager.language), for: .normal)
        countviewallbtn.setTitle("viewall".pLocalized(lang: LanguageManager.language), for: .normal)
        Videoviewallbtn.setTitle("viewall".pLocalized(lang: LanguageManager.language), for: .normal)
//        viewallbtnlbl.setTitle("viewall".pLocalized(lang: LanguageManager.language), for: .normal)
//
//            UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
//            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left

    }
       
    override func viewWillAppear(_ animated: Bool) {
        navigationController?.navigationBar.isHidden = true
        LanguageRender()
            if AppDefault.currentUser?.agreement == false{
                appDelegate.showagreementControllerHeight(btn1Title: "Agree", btn1Callback: {
                    self.userdetailapi(id: AppDefault.currentUser?.id ?? "", fullname: "", email: "", phone: "", password: "", agreement:"true")
                }, btn2Title: "Cancel") {
                    AppDefault.userLogedIn = false
                    appDelegate.GotoLoginVc()
                }
        }
      
        mySwitch.isOn = false
        if(AppDefault.currentUser?.role != "requestedSeller"){
            OrderCounts(seller: AppDefault.userId ?? "")
        }else{
            self.followers.text = "0.0"
            self.completeOrder.text = "0.0"
//                self?.positiveFeedback.text = "\(res.pending)"
            self.totalOrder.text = "0.0"
            self.totalOrder.text = "0.0"
            self.shipOnTime.text = "0.0"
            self.chatResponseRate.text = "0.0"
            mainview_height.constant = 770
            videoOndemandHeight.constant = 0
            
        }
       
        
        if let userName = AppDefault.userName {
            let firstLetter = String(userName.prefix(1))
            let capitalizedFirstLetter = firstLetter.uppercased() + userName.dropFirst()
            welcomebacklbl.text = "Welcome Back " + capitalizedFirstLetter 
        } else {
            welcomebacklbl.text = "Welcome Back"
        }
        if(AppDefault.currentUser?.role != "requestedSeller"){
            self.SocketConeect()
        }
    }
    func userdetailapi(id:String,fullname:String,email:String,phone:String,password:String,agreement:String){
        APIServices.updateuserdetail(id: id, fullname: fullname, email: email, phone: phone, password: password,agreement:agreement){[weak self] data in
            switch data{
            case .success(let res):
                print(res)
                self?.view.makeToast("Successfully Updated")
                AppDefault.currentUser = res
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    AppDefault.userLogedIn = false
                }
                appDelegate.GotoDashboard()
            case .failure(let error):
                self?.view.makeToast(error)
                print(error)
            }
        }
    }
    private func VideoRoom(customer:String,notificationId:String, token:String){
        APIServices.videoRoom(customer: customer, notificationId: notificationId, token: token){[weak self] data in
            switch data{
            case .success(let res):
                self?.getVideoToken(room: res.socketid ?? "", token: AppDefault.accessToken, notificationId: notificationId, sockedid: res.socketid ?? "")
               case .failure(let error):
                print(error)
            }
        }
    }

    private func getVideoToken(room:String, token:String, notificationId:String, sockedid:String){
        APIServices.getVideoToken(room: room, token: token){[weak self] data in
            switch data{
            case .success(let res):
                
                self?.socket?.emit("notifyChineseBell", ["status":"accept", "id": notificationId , "videoCallId":room])
                
                
                 let vc = VideoViewController.getVC(.main)
                vc.accessToken = res
                vc.videoCallId = room
                vc.sockeridval = sockedid
                self?.navigationController?.pushViewController(vc, animated: true)

               case .failure(let error):
                print(error)
            }
        }
    }
  
   
    private func OrderCounts(seller:String){
        APIServices.orderCountApi(seller:seller){[weak self] data in
            switch data{
            case .success(let res):
                AppDefault.OrderCountResponseData = res
                self?.followers.text = "\(res.followers)" 
                self?.completeOrder.text = "\(res.completed)"
//                self?.positiveFeedback.text = "\(res.pending)"
                self?.totalOrder.text = "\("")"
                self?.totalOrder.text = "\(res.total)"
                self?.shipOnTime.text = "\(res.shipped)"
                self?.chatResponseRate.text = "\(res.ready)"

                self?.new.text = "\(res.new)"
                self?.confirmed.text = "\(res.confirmed)"
                self?.delivered.text = "\(res.delivered)"
                self?.cencelled.text = "\(res.cancel)"
                case .failure(let error):
                print(error)
            }
        }
    }
    
    
    
    
    @IBAction func newbtntap(_ sender: Any) {
        if( AppDefault.currentUser?.role == "requestedSeller"){
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else{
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
                NotificationCenter.default.post(name: Notification.Name("ishome"), object: nil , userInfo: ["status": "new"])
                tabBarController?.selectedIndex = 1
            }
        }
     
    }
    @IBAction func confirmedbtntap(_ sender: Any) {
        if( AppDefault.currentUser?.role == "requestedSeller"){
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else{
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
                NotificationCenter.default.post(name: Notification.Name("ishome"), object: nil , userInfo: ["status": "confirmed"])
                tabBarController?.selectedIndex = 1
            }
        }
    }
    @IBAction func cancelbtntap(_ sender: Any) {
        if( AppDefault.currentUser?.role == "requestedSeller"){
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else{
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
                NotificationCenter.default.post(name: Notification.Name("ishome"), object: nil , userInfo: ["status": "cancel"])
                tabBarController?.selectedIndex = 1
            }
        }
    }
    @IBAction func deliveredbtntap(_ sender: Any) {
        if( AppDefault.currentUser?.role == "requestedSeller"){
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else{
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
                NotificationCenter.default.post(name: Notification.Name("ishome"), object: nil , userInfo: ["status": "delivered"])
                tabBarController?.selectedIndex = 1
            }
        }
    }
    
    @IBAction func downloadbtn(_ sender: Any) {
      
            if let url = URL(string: "https://bazaarghar-main.s3.me-south-1.amazonaws.com/ProductCsvTemplate.csv") {
                UIApplication.shared.open(url)
            }
        
    }
    
    @IBAction func addANewBtnTapped(_ sender: Any) {
        if( AppDefault.currentUser?.role == "requestedSeller"){
            let vc = Nonactive_Popup.getVC(.main)
            guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
            let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
            presenter.roundCorners = true
            presenter.cornerRadius = 10
            vc.isComeFrom = "home"
            vc.nav = navigationController
            UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else{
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
                let vc = Addproduct_VC.getVC(.main)
                self.navigationController?.pushViewController(vc, animated: true)
            }
        }
    }
  

    @IBAction func viewAllOrderbtn(_ sender: Any) {
        if( AppDefault.currentUser?.role == "requestedSeller"){
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
                }else{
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
                        tabBarController?.selectedIndex = 1
                    }
            }
    }
    @IBAction func recordbtn(_ sender: Any) {
        if( AppDefault.currentUser?.role == "requestedSeller"){
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else{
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
                let vc = Record_VC.getVC(.main)
                self.navigationController?.pushViewController(vc, animated: false)
            }
        }
    }
    @IBAction func golivebtn(_ sender: Any) {
        if( AppDefault.currentUser?.role == "requestedSeller"){
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else{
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
                let vc = GOLIVE_VC.getVC(.main)
                self.navigationController?.pushViewController(vc, animated: false)
            }
        }
    }
 
    @IBAction func viewAllProductbtn(_ sender: Any) {
        if( AppDefault.currentUser?.role == "requestedSeller"){
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else{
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
                tabBarController?.selectedIndex = 2
            }
        }
    }
    @IBAction func bulkuploadbtn(_ sender: Any) {
        if( AppDefault.currentUser?.role == "requestedSeller"){
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else{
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
                let documentPicker = UIDocumentPickerViewController(forOpeningContentTypes: [.commaSeparatedText])
                documentPicker.delegate = self
                documentPicker.allowsMultipleSelection = false
                present(documentPicker, animated: true)
            }
        }
    }
    
    @IBAction func videoviewallbtn(_ sender: Any) {
        if( AppDefault.currentUser?.role == "requestedSeller"){
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else{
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
                let vc = NotficationViewController.getVC(.main)
                self.navigationController?.pushViewController(vc, animated: true)
            }
        }
    }
    

    @IBAction func chinesbell(_ sender: Any) {
        if( AppDefault.currentUser?.role == "requestedSeller"){
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else{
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
                let vc = NotficationViewController.getVC(.main)
                self.navigationController?.pushViewController(vc, animated: true)
            }
        }
    }
    
 

    
      
}


extension HomeController:UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return messageItem.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "videodemandtableviewcell", for: indexPath) as! videodemandtableviewcell

        let data = messageItem[indexPath.row]

        cell.inbox_lbl.text = data["fullname"] as? String ?? "N/A"
        cell.userDescriptioLbl.text = data["description"] as? String ?? "No Description"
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
        let sellerID = data["userId"] as? String ?? ""
        let notificationID = data["id"] as? String ?? ""
        VideoRoom(customer: sellerID, notificationId: notificationID, token: AppDefault.accessToken)
    }
    
    @objc func CancelBtnTap(_ sender: UIButton) {
        let data = messageItem[sender.tag]
        let notificationID = data["id"]
        self.socket?.emit("notifyChineseBell", ["status": "reject", "id": notificationID])
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 75
    }
    
}
   
  
    
extension HomeController {
    func SocketConeect() {
       
        manager = SocketManager(socketURL: AppConstants.API.chinesBellUrl, config: [.log(true),
                                                                                  .compress,
                                                                                  .forceWebsockets(true),.connectParams( ["token":AppDefault.accessToken])])
        socket = manager?.socket(forNamespace: "/chat/v1/notification")

        socket?.on(clientEvent: .connect) { (data, ack) in
            self.socket?.emit("allNotifications", ["userId":AppDefault.currentUser?.id ?? "","page":1,"limit":10])
            self.socket?.emit("unreadNotifications", ["userId":AppDefault.currentUser?.id ?? ""])
           }
        
        self.socket?.on("allNotifications") { data, ack in
            if let rooms = data.first as? [String: Any] {
                if let items = rooms["results"] as? [[String: Any]] {
                    self.messageItem.removeAll()

                    self.messageItem = items // Store raw dictionaries directly

                    // Reload the table view
                    self.videoondemandtableview.reloadData()

                    // Adjust UI heights
                    if self.messageItem.isEmpty {
                        self.videoOndemandHeight.constant = 0
                        self.mainview_height.constant = 770
                    } else {
                        self.mainview_height.constant = 980
                    }
                }
            }
        }

        
        self.socket?.on("notifyChineseBell") { data, ack in
            print("chinise bell",data)
            if let rooms = data.first as? [String: Any]{
                if let item = rooms["message"] as? String{
                    if item == "reject" {
                        self.view.makeToast("Call request rejected")
                        self.socket?.emit("allNotifications", ["userId":AppDefault.currentUser?.id ?? "","page":1,"limit":100])
                    }else {
                        self.socket?.emit("allNotifications", ["userId":AppDefault.currentUser?.id ?? "","page":1,"limit":100])
                    }
                }
            }
        }
    
        self.socket?.on("unreadNotifications") { data, ack in
            print("chinise bell",data)
            if let rooms = data.first as? [String: Any]{
                if let item = rooms["count"] as? Int{
                 print(item)
                    if item > 0 {
                        self.notificationCount.isHidden = false
                        self.notificationCount.text = "\(item)"
                    }else {
                        self.notificationCount.isHidden = true
                        
                    }
                }
            }
        }
       
        self.socket?.on("chineseBell") { data, ack in
            print("chinese bell", data)

            // Ensure that `data` is a valid array and access the first item
            if let rooms = data.first as? [String: Any] {
                
                // Parse the data into a JSON object (or directly access dictionary values)
                let obj = notificationmodel(jsonData: JSON(rooms))
                
                // Insert the new notification at the top of the `messageItem` array
                self.messageItem.insert(rooms, at: 0)

                // Reload the table view to reflect the updated data
                self.videoondemandtableview.reloadData()
            }
        }
        
        socket?.connect()
        
        socket?.on(clientEvent: .disconnect) { data, ack in
           // Handle the disconnection event
           print("Socket disconnected")
       }
      
    }

    
}

 



extension HomeController : UIDocumentPickerDelegate {
    
    
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let selectedFileURL = urls.first else { return }
                print("Selected file URL: \(selectedFileURL)")
        
                // Start file upload
                uploadCSVFile(fileURL: selectedFileURL)
        }

    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
            // Handle the cancellation
            print("Document picker was cancelled")
        }
    
    
    func uploadCSVFile(fileURL: URL) {
        // Start accessing the security-scoped resource
        UIApplication.startActivityIndicator()
        guard fileURL.startAccessingSecurityScopedResource() else {
            UIApplication.stopActivityIndicator()
            print("Unable to access the file at: \(fileURL.path)")
            return
        }
        defer { fileURL.stopAccessingSecurityScopedResource() } // Ensure to stop access
        
        // Validate that the URL points to a valid file
        do {
            let resourceValues = try fileURL.resourceValues(forKeys: [.isRegularFileKey])
            guard resourceValues.isRegularFile == true else {
                UIApplication.stopActivityIndicator()
                print("The URL provided is not a valid file: \(fileURL.path)")
                return
            }
        } catch {
            UIApplication.stopActivityIndicator()
            print("Error validating file URL: \(error.localizedDescription)")
            return
        }
        
        // Copy the file to the app's sandbox (temporary directory)
        let destinationURL = FileManager.default.temporaryDirectory.appendingPathComponent(fileURL.lastPathComponent)
        if !FileManager.default.fileExists(atPath: destinationURL.path) {
            do {
                try FileManager.default.copyItem(at: fileURL, to: destinationURL)
                print("File copied to: \(destinationURL.path)")
            } catch {
                UIApplication.stopActivityIndicator()
                print("Error copying file: \(error.localizedDescription)")
                return
            }
        }
        
        // Use the copied file for upload
        let uploadURL = "\(AppConstants.API.baseURL)products/bulk-upload/\(AppDefault.userId ?? "")" // Replace with your endpoint
        let accessToken = AppDefault.accessToken // Replace with your token

        // Create a URLRequestConvertible
        var urlRequest = URLRequest(url: URL(string: uploadURL)!)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        
        // Use Alamofire to upload the file
        Alamofire.upload(
            multipartFormData: { multipartFormData in
                multipartFormData.append(destinationURL, withName: "csvFile", fileName: "file.csv", mimeType: "file/csv")
            },
            with: urlRequest
        ) { encodingResult in
            switch encodingResult {
            case .success(let uploadRequest, _, _):
                uploadRequest.responseJSON { response in
                    switch response.result {
                    case .success(let data):
                        UIApplication.stopActivityIndicator()
                       if let jsonResponse = data as? [String: Any],
                         let message = jsonResponse["message"] as? String {
                             if message == "" {
                                 self.view.makeToast("Upload Successfully")
                             }else {
                                 self.view.makeToast(message)
                             }
                        } else {
                          print("Response format is not as expected.")
                        }
                    case .failure(let error):
                        UIApplication.stopActivityIndicator()
                        print("Error during file upload: \(error.localizedDescription)")
                    }
                }
            case .failure(let encodingError):
                UIApplication.stopActivityIndicator()
                print("Encoding error: \(encodingError.localizedDescription)")
            }
        }
    }

}
