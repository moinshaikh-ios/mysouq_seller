////
////  Profile_VC.swift
////  Bazaar Ghar
////
////  Created by Umair ALi on 06/10/2023.
////
//
//import UIKit
//
//class Profile_VC: UIViewController {
//    @IBOutlet weak var chatResponseRate: UILabel!
//    @IBOutlet weak var positiveFeedback: UILabel!
//    @IBOutlet weak var shipOnTime: UILabel!
//    @IBOutlet weak var completeOrder: UILabel!
//    @IBOutlet weak var followers: UILabel!
//    
//    @IBOutlet weak var mySwitch: UISwitch!{
//        didSet{
//            mySwitch.onTintColor = .white
//            mySwitch.tintColor = .white
//            mySwitch.subviews[0].subviews[0].backgroundColor = .white
//        }
//    }
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
////        OrderCounts(seller: AppDefault.userId ?? "")
//        // Do any additional setup after loading the view.
//        self.followers.text = String(AppDefault.OrderCountResponseData?.followers ?? 0)
//        self.completeOrder.text = String(AppDefault.OrderCountResponseData?.completed ?? 0)
//        self.shipOnTime.text = String(AppDefault.OrderCountResponseData?.shipped ?? 0)
////        self.positiveFeedback.text = String(AppDefault.OrderCountResponseData?.ready ?? 0)
////        self.chatResponseRate.text = String(AppDefault.OrderCountResponseData?.completed ?? 0)
//    }
//    @IBAction func videomanagementbtn(_ sender: Any) {
//        let vc = Videomanagement_VC.getVC(.main)
//      self.navigationController?.pushViewController(vc, animated: false)
//    }
//    @IBAction func accountsettingbtn(_ sender: Any) {
//        let vc = AccountSetting_VC.getVC(.main)
//      self.navigationController?.pushViewController(vc, animated: false)
//    }
//    @IBAction func logutBtn(_ sender: Any) {
////        AppDefault.islogin = false
//        AppDefault.userLogedIn = false
//        
//        
//
//        
//    }
//}
import UIKit
import WebKit
import Presentr

class Profile_VC: UIViewController {
    @IBOutlet weak var profileitemlbl: UITabBarItem!
    @IBOutlet weak var versionnamelbl: UILabel!
    @IBOutlet weak var aboutus_btn: UIButton!
    
    @IBOutlet weak var accountsettinglbl: UIButton!
    @IBOutlet weak var privacypolicylbl: UIButton!

    @IBOutlet weak var videomanagementlbl: UIButton!
    @IBOutlet weak var invitefriendlbl: UIButton!
    @IBOutlet weak var termsconditionlbl: UIButton!
    
    @IBOutlet weak var deleteaccountbl: UIButton!

    @IBOutlet weak var logoutlbl: UIButton!
    @IBOutlet weak var faqslbl: UIButton!
    @IBOutlet weak var shipontimmelbl: UILabel!
    @IBOutlet weak var positivefeedbacklbl: UILabel!
    @IBOutlet weak var changelanguagebtn: UIButton!
    @IBOutlet weak var chatresponseratelbl: UILabel!
    @IBOutlet weak var chatResponseRate: UILabel!
    @IBOutlet weak var positiveFeedback: UILabel!
    @IBOutlet weak var shipOnTime: UILabel!
    @IBOutlet weak var completeOrder: UILabel!
    @IBOutlet weak var followers: UILabel!
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var followelbl: UILabel!
    @IBOutlet weak var completedorders: UILabel!
    @IBOutlet weak var userNameLbl: UILabel!

    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    var isDelete = false
    var systemVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"]

    override func viewDidLoad() {
        super.viewDidLoad()
        versionnamelbl.text = "Version Name \(systemVersion ?? "")"
        
        let Eng = {(action: UIAction) in
            
            AppDefault.languages = "en"
            LanguageManager.language =  AppDefault.languages
            UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
                        UITabBar.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
            NotificationCenter.default.post(name: Notification.Name("RefreshAllTabs"), object: nil)
            
            self.tabBarController?.selectedIndex = 0
        }
        let Arabic = {(action: UIAction) in
            
            AppDefault.languages = "ar"
            LanguageManager.language =  AppDefault.languages
            UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            //            UITabBar.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
            NotificationCenter.default.post(name: Notification.Name("RefreshAllTabs"), object: nil)
            
            self.tabBarController?.selectedIndex = 0
        }
        
        changelanguagebtn.menu = UIMenu(children: [
            UIAction(title: "English", state: .on, handler:
                        Eng),
            UIAction(title: "عربي", handler: Arabic),
            
        ])
        
        changelanguagebtn.showsMenuAsPrimaryAction = true
        changelanguagebtn.changesSelectionAsPrimaryAction = true
//
//        UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
//        UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
        //        OrderCounts(seller: AppDefault.userId ?? "")
        // Do any additional setup after loading the view.
        self.followers.text = String(AppDefault.OrderCountResponseData?.followers ?? 0)
        self.completeOrder.text = String(AppDefault.OrderCountResponseData?.completed ?? 0)
        self.shipOnTime.text = String(AppDefault.OrderCountResponseData?.shipped ?? 0)
        self.chatResponseRate.text = String(AppDefault.OrderCountResponseData?.ready ?? 0)

        //        self.positiveFeedback.text = String(AppDefault.OrderCountResponseData?.ready ?? 0)
        //        self.chatResponseRate.text = String(AppDefault.OrderCountResponseData?.completed ?? 0)
        mySwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)
        
    }
    
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }
    
    override func viewWillAppear(_ animated: Bool) {
        mySwitch.isOn = false
        self.LanguageRender()
        
        if let fullName = AppDefault.currentUser?.fullname {
            let capitalizedFullName = fullName.capitalized
            userNameLbl.text = capitalizedFullName
        } else {
            userNameLbl.text = "Default Name"
        }
    }
 
    private func deleteAccount(userId:String,status:String){
        APIServices.deleteAccount(userId:userId, status: status){[weak self] data in
            switch data{
            case .success(let res):
              print(res)
                AppDefault.userLogedIn = false
                appDelegate.GotoLogin()
            case .failure(let error):
                print(error)
            }
        }
    }
    
    @IBAction func aboutus_btntap(_ sender: Any) {
        let vc = AboutUs_ViewController.getVC(.main)
      self.navigationController?.pushViewController(vc, animated: false)
    }
    @IBAction func logoBtnTapped(_ sender: Any) {
        tabBarController?.selectedIndex = 0
    }
    
    @IBAction func faqsbtn(_ sender: Any) {
        let vc = Web_ViewController.getVC(.main)
        vc.url = "\(AppConstantsURls.APIURL.baseURL)sellerfaqs/"
      self.navigationController?.pushViewController(vc, animated: false)
      
        
  
    }
    @IBAction func privacypolicybtn(_ sender: Any) {
        
        let vc = Web_ViewController.getVC(.main)
        vc.url = "\(AppConstantsURls.APIURL.baseURL)privacy/"
      self.navigationController?.pushViewController(vc, animated: false)
      
   
    }
    @IBAction func termsconditionbtn(_ sender: Any) {
        let vc = Web_ViewController.getVC(.main)
        vc.url = "\(AppConstantsURls.APIURL.baseURL)terms/"
      self.navigationController?.pushViewController(vc, animated: false)
   
    }
    @IBAction func videomanagementbtn(_ sender: Any) {
        if(AppDefault.currentUser?.role == "requestedSeller"){
            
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
                let vc = Videomanagement_VC.getVC(.main)
                self.navigationController?.pushViewController(vc, animated: false)
            }
        }
    }
        @IBAction func accountsettingbtn(_ sender: Any) {
            let vc = AccountSetting_VC.getVC(.main)
          self.navigationController?.pushViewController(vc, animated: false)
        }
    @IBAction func invitefriendbtn(_ sender: Any) {
        let vc = inviteFriends_Vc.getVC(.main)
      self.navigationController?.pushViewController(vc, animated: false)
    }
    
    
    func LanguageRender(){
        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
        followelbl.text = "followers".pLocalized(lang: LanguageManager.language)
        completedorders.text = "colmpletedorders".pLocalized(lang: LanguageManager.language)
        shipontimmelbl.text = "shipontime".pLocalized(lang: LanguageManager.language)
        positivefeedbacklbl.text = "positivefeedback".pLocalized(lang: LanguageManager.language)
        chatresponseratelbl.text = "chatresponserate".pLocalized(lang: LanguageManager.language)
        
        profileitemlbl.title = "profile".pLocalized(lang: LanguageManager.language)
        videomanagementlbl.setTitle("videomanagement".pLocalized(lang: LanguageManager.language), for: .normal)
        accountsettinglbl.setTitle("accountsetting".pLocalized(lang: LanguageManager.language), for: .normal)
        changelanguagebtn.setTitle("language".pLocalized(lang: LanguageManager.language), for: .normal)
        invitefriendlbl.setTitle("invitefriends".pLocalized(lang: LanguageManager.language), for: .normal)
        logoutlbl.setTitle("logout".pLocalized(lang: LanguageManager.language), for: .normal)
        deleteaccountbl.setTitle("deleteaccount".pLocalized(lang: LanguageManager.language), for: .normal)
        aboutus_btn.setTitle("aboutus".pLocalized(lang: LanguageManager.language), for: .normal)
        privacypolicylbl.setTitle("privacypolicy".pLocalized(lang: LanguageManager.language), for: .normal)
        termsconditionlbl.setTitle("termsandconditions".pLocalized(lang: LanguageManager.language), for: .normal)
//        versionnamelbl.text = "versionname".pLocalized(lang: LanguageManager.language)
        UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
        UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
    }
        
        @IBAction func logutBtn(_ sender: Any) {
            if LanguageManager.language == "ar"{
                appDelegate.showCustomerAlertControllerHeight(title: "هل أنت متأكد أنك تريد تسجيل الخروج؟", heading: "تسجيل الخروج", btn1Title: "إلغاء", btn1Callback: {

                    }, btn2Title: "تسجيل الخروج") {
                        AppDefault.userLogedIn = false
                        appDelegate.GotoLogin()
                }
               }else{
                   appDelegate.ChineseShowCustomerAlertControllerHeight(title: "Are you sure you want to Logout?", heading: "Logout", note: "", miscid: "self.miscid", btn1Title: "Log out", btn1Callback: {
                       AppDefault.accessToken = ""
                       appDelegate.GotoLoginVc()
                       
                   }, btn2Title: "Cancel") { token, id in
                   }
                   
                  
               }
            
           
            
        }
    
    @IBAction func deleteAccountBtnTapped(_ sender: Any) {
        
      
            

       
        if LanguageManager.language == "ar"{
          
            appDelegate.ChineseShowCustomerAlertControllerHeight(title: "هل أنت متأكد أنك تريد حذف الحساب؟", heading:  "حذف الحساب", note: "", miscid: "self.miscid", btn1Title:"إلغاء", btn1Callback: {
                
            }, btn2Title:  "حذف") { token, id in
                self.deleteAccount(userId: AppDefault.currentUser?.id ?? "", status: "inactive")
            }
           }else{
               
               appDelegate.ChineseShowCustomerAlertControllerHeight(title: "Are you sure you want to delete Account?", heading: "Delete Account", note: "", miscid: "self.miscid", btn1Title: "Delete", btn1Callback: {
                   self.deleteAccount(userId: AppDefault.currentUser?.id ?? "", status: "inactive")

                   
               }, btn2Title: "Cancel") { token, id in
               }
           }
        
        
        
        
    
    }
    
    @objc func callback() {
        print("done")
    }
    
}

