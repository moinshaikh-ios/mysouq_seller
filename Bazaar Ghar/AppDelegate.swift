//
//  AppDelegate.swift
//  Bazaar Ghar
//
//  Created by Developer on 18/08/2023.
//

import UIKit
import IQKeyboardManagerSwift
import SocketIO
import Firebase
import FirebaseMessaging
import FirebaseCore
import FirebaseAuth
import UserNotifications
import Presentr

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?
 
    let gcmMessageIDKey = "gcm.message_id"
      var fcmtoken = String()
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
       
        UITabBar.appearance().tintColor = UIColor(named: "headercolor")

        IQKeyboardManager.shared.enable = true
        AppDefault.languages = "en"
        LanguageManager.language = AppDefault.languages
        
        // Override point for customization after application launch.
        if AppDefault.accessToken != ""{
            GotoDashboard()
        } else {
            GotoLogin()
        }
        
        FirebaseApp.configure()
        Messaging.messaging().delegate = self
              // [END set_messaging_delegate]
              // Register for remote notifications. This shows a permission dialog on first run, to
              // show the dialog at a more appropriate time move this registration accordingly.
              // [START register_for_notifications]
              UNUserNotificationCenter.current().delegate = self
              let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
              UNUserNotificationCenter.current().requestAuthorization(
               options: authOptions,
               completionHandler: { _, _ in }
              )
              application.registerForRemoteNotifications()

        return true
    }
    
   
    func GotoLogin(){
        let loginclass = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "Register_VC") as! Register_VC
        let nav = UINavigationController(rootViewController: loginclass)
        window?.rootViewController = nav
        window?.makeKeyAndVisible()
    }
    func GotoLoginVc(){
        let loginclass = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "Login_VC") as! Login_VC
        let nav = UINavigationController(rootViewController: loginclass)
        window?.rootViewController = nav
        window?.makeKeyAndVisible()
    }
    
    func GotoDashboard(){
        let loginclass = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "tabbar_controller") as! tabbar_controller
        let nav = UINavigationController(rootViewController: loginclass)
        window?.rootViewController = nav
        window?.makeKeyAndVisible()
    }
    
    func showCustomerAlertControllerHeight(title:String,heading:String,btn1Title:String,btn1Callback:@escaping()->Void,btn2Title:String,btn2Callback:@escaping()->Void){
        guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: PCustomAlertController.self)) as? PCustomAlertController else {return}
        let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.2), center: .center))
        presenter.roundCorners = true
        presenter.cornerRadius = 10
        vc.btn1Title = btn1Title
        vc.btn1Callback = {
          btn1Callback()
        }
        vc.btn2Title = btn2Title
        vc.btn2Callback = {
          btn2Callback()
        }
        vc.titleText = title
        vc.headingText = heading
        UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
      }
    func showagreementControllerHeight(btn1Title:String,btn1Callback:@escaping()->Void,btn2Title:String,btn2Callback:@escaping()->Void){
        guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: AgreementPopController.self)) as? AgreementPopController else {return}
        let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .custom(size: 445), center: .center))
        presenter.roundCorners = true
        presenter.cornerRadius = 10
        vc.btn1Title = btn1Title
        vc.btn2Title = btn2Title
        vc.btn1Callback = {
          btn1Callback()
        }
        vc.btn2Callback = {
            btn2Callback()
        }
        UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
      }
    func CustomeproductdeleteControllerHeight(title:String,heading:String,btn1Title:String,btn1Callback:@escaping()->Void,btn2Title:String,btn2Callback:@escaping()->Void){
        guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Customproductdelete_Controller.self)) as? Customproductdelete_Controller else {return}
        let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.2), center: .center))
        presenter.roundCorners = true
        presenter.cornerRadius = 10
        vc.btn1Title = btn1Title
        vc.btn1Callback = {
          btn1Callback()
        }
        vc.btn2Title = btn2Title
        vc.btn2Callback = {
          btn2Callback()
        }
        vc.titleText = title
        vc.headingText = heading
        UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
      }
    
    func ChineseShowCustomerAlertControllerHeight(title:String,heading:String,note:String,miscid:String,btn1Title:String,btn1Callback:@escaping()->Void,btn2Title:String,btn2Callback:@escaping(_ token:String,_ id:String)->Void){
        guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: popupChineseBellViewController.self)) as? popupChineseBellViewController else {return}
        if miscid == "" {
            var h = 0.0
            if title.count < 45{
                h = 0.19
            }else {
                h = 0.22
            }
            let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: Float(h)), center: .center))
            presenter.roundCorners = true
            presenter.cornerRadius = 10
            vc.btn1Title = btn1Title
            vc.miscid = miscid
            vc.btn1Callback = {
              btn1Callback()
            }
            vc.btn2Title = btn2Title
            vc.btn2Callback = { (token, videoId) in
                btn2Callback(token, videoId)
            }
            vc.titleText = title
            vc.titleLblText = heading
            vc.noteText = note
            if miscid == "hide" {
                vc.btn1.isHidden = true
            }
            UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else {
            let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.18), center: .center))
            presenter.roundCorners = true
            presenter.cornerRadius = 10
            vc.btn1Title = btn1Title
            vc.miscid = miscid
            vc.btn1Callback = {
              btn1Callback()
            }
            vc.btn2Title = btn2Title
            vc.btn2Callback = { (token, videoId) in
                btn2Callback(token, videoId)
            }
            vc.titleText = title
            vc.titleLblText = heading
            vc.noteText = note

            UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }
     
      }
    func application(_ application: UIApplication,
                didReceiveRemoteNotification userInfo: [AnyHashable: Any]) {
        
        // If you are receiving a notification message while your app is in the background,
        // this callback will not be fired till the user taps on the notification launching the application.
        // TODO: Handle data of notification
        // With swizzling disabled you must let Messaging know about the message, for Analytics
        // Messaging.messaging().appDidReceiveMessage(userInfo)
        // Print message ID.
        if let messageID = userInfo[gcmMessageIDKey] {
         print("Message ID: \(messageID)")
        }
        // Print full message.
        print(userInfo)
       }
       // [START receive_message]
       func application(_ application: UIApplication,
                didReceiveRemoteNotification userInfo: [AnyHashable: Any]) async
        -> UIBackgroundFetchResult {
        // If you are receiving a notification message while your app is in the background,
        // this callback will not be fired till the user taps on the notification launching the application.
        // TODO: Handle data of notification
        // With swizzling disabled you must let Messaging know about the message, for Analytics
        // Messaging.messaging().appDidReceiveMessage(userInfo)
        // Print message ID.
        if let messageID = userInfo[gcmMessageIDKey] {
         print("Message ID: \(messageID)")
        }
        // Print full message.
        print(userInfo)
        return UIBackgroundFetchResult.newData
       }
       // [END receive_message]
       func application(_ application: UIApplication,
                didFailToRegisterForRemoteNotificationsWithError error: Error) {
        print("Unable to register for remote notifications: \(error.localizedDescription)")
       }
       // This function is added here only for debugging purposes, and can be removed if swizzling is enabled.
       // If swizzling is disabled then this function must be implemented so that the APNs token can be paired to
       // the FCM registration token.
      func application(application: UIApplication,
               didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Messaging.messaging().apnsToken = deviceToken
        let firebaseAuth = Auth.auth()
        firebaseAuth.setAPNSToken(deviceToken, type: AuthAPNSTokenType.prod)
        Messaging.messaging().token { (token, error) in
          if let error = error {
            print("Error fetching remote instance ID: \(error.localizedDescription)")
          } else if let token = token {
            self.fcmtoken = token
            UserDefaults.standard.set(token , forKey: "Token2")
            print("Token is firebase \(token)")
          }
        }
      }
    }


let appDelegate = UIApplication.shared.delegate as! AppDelegate
extension AppDelegate: UNUserNotificationCenterDelegate {
 // Receive displayed notifications for iOS 10 devices.
  func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
    print(notification)
    let userInfo = notification.request.content.userInfo
    print(userInfo)
    let noti_type = userInfo["aps"] as? NSDictionary
    let alert = noti_type?["alert"] as? NSDictionary
    print(alert)
    let date = Date()
    let df = DateFormatter()
    df.dateFormat = "yyyy-MM-dd h:mm a"
    let dateString = df.string(from: date)
    print(dateString)

    switch UIApplication.shared.applicationState {
    case .active:
      if #available(iOS 15.0, *) {
//        completionHandler([UNNotificationPresentationOptions.sound , UNNotificationPresentationOptions.alert , UNNotificationPresentationOptions.badge])
        completionHandler([.banner, .sound])
      } else {
        // Fallback on earlier versions
        completionHandler([.banner, .sound])
      }
    default:
      if #available(iOS 15.0, *) {
        completionHandler([.banner, .sound])
      } else {
        // Fallback on earlier versions
        completionHandler([.banner, .sound])
      }
    }
  }
 func userNotificationCenter(_ center: UNUserNotificationCenter,
               didReceive response: UNNotificationResponse) async {
  let userInfo = response.notification.request.content.userInfo
  // [START_EXCLUDE]
  // Print message ID.
  if let messageID = userInfo[gcmMessageIDKey] {
   print("Message ID: \(messageID)")
  }
  // [END_EXCLUDE]
  // With swizzling disabled you must let Messaging know about the message, for Analytics
  // Messaging.messaging().appDidReceiveMessage(userInfo)
  // Print full message.
  print(userInfo)
   let noti_type = userInfo["aps"] as? NSDictionary
   let alert = noti_type?["alert"] as? NSDictionary
   print(alert)
   let date = Date()
   let df = DateFormatter()
   df.dateFormat = "yyyy-MM-dd h:mm a"
   let dateString = df.string(from: date)
   print(dateString)
     
   
     
 }
}

extension AppDelegate: MessagingDelegate {
 // [START refresh_token]
 func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
  print("Firebase registration token: \(String(describing: fcmToken))")
   UserDefaults.standard.set(fcmToken ?? "" , forKey: "Token2")
     AppDefault.FcmToken = fcmToken ?? ""
  let dataDict: [String: String] = ["token": fcmToken ?? ""]
  NotificationCenter.default.post(
   name: Notification.Name("FCMToken"),
   object: nil,
   userInfo: dataDict
  )
  // TODO: If necessary send token to application server.
  // Note: This callback is fired at each app startup and whenever a new token is generated.
 }
 // [END refresh_token]
}

// sab
