//
//  Forgetpassword_VC.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 08/09/2023.
//

import UIKit

class Forgetpassword_VC: UIViewController {

    @IBOutlet weak var emailFeild: UITextField!
    @IBOutlet weak var forgetpasslbl: UILabel!
    @IBOutlet weak var dontworrylbl: UILabel!
    @IBOutlet weak var justenteryouemailtxt: UILabel!
    @IBOutlet weak var sendemail: UIButton!
    @IBOutlet weak var backbtn: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        emailFeild.tintColor  = .black

        // Do any additional setup after loading the view.
    }



    func LanguageRender(){
        if LanguageManager.language == "ar"{
            backbtn.setImage(UIImage(systemName: "arrow.right"), for: .normal)
           }else{
               backbtn.setImage(UIImage(systemName: "arrow.left"), for: .normal)
           }
        
       

        emailFeild.attributedPlaceholder = NSAttributedString(string:"emailaddress".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        forgetpasslbl.text = "forgetpassword".pLocalized(lang: LanguageManager.language)
        dontworrylbl.text = "dontworry".pLocalized(lang: LanguageManager.language)
        justenteryouemailtxt.text = "justenteremail".pLocalized(lang: LanguageManager.language)
        sendemail.setTitle("sendemail".pLocalized(lang: LanguageManager.language), for: .normal);
           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left


    }
    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
//        self.navigationController?.isNavigationBarHidden = true
//        let gradientLayer = CAGradientLayer()
//             gradientLayer.frame = sendemail.bounds
//             gradientLayer.colors = [UIColor.red.cgColor, UIColor.yellow.cgColor] // Set your desired colors
//             gradientLayer.locations = [0.0, 1.0] // Start and end points of the gradient
//
//             // You can customize the direction of the gradient by adjusting startPoint and endPoint
//             gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.5) // Left to right
//             gradientLayer.endPoint = CGPoint(x: 1.0, y: 0.5)
//
//             // Add the gradient layer as a background to the button
//        sendemail.layer.insertSublayer(gradientLayer, at: 0)
//             
//             // Optional: You can round the button's corners for a better appearance
        sendemail.layer.cornerRadius = sendemail.bounds.height / 2
        sendemail.clipsToBounds = true
      
    }
    @IBAction func emailSent(_ sender: Any) {
        if validation(){
            forgotPassword(email:emailFeild.text ?? "")
        }
    }
    func isValidEmail(_ email: String) -> Bool {
           let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
           let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegEx)
           return emailPredicate.evaluate(with: email)
       }
    
    func validation() -> Bool {
          if emailFeild.text == "" {
              
              self.warningToast(message: "Enter your Email")
              return false
              
          } else if !isValidEmail(emailFeild.text ?? "") {
              self.warningToast(message: "Please enter a valid email")

              return false
          }
          return true
      }
  
    
    private func forgotPassword(email:String) {
        APIServices.forgotPassword(email: email){[weak self] data in
            switch data {
            case .success(let res):
               
//                appDelegate.showCustomerAlertControllerHeight(title: "Email Succesfully Sent.", heading: "", btn1Title: "CANCEL", btn1Callback: {
//                     
//                      }, btn2Title: "OK") {
//
//                      }

                let vc = Login_VC.getVC(.main)
                vc.toast = "isCome"
              self?.navigationController?.pushViewController(vc, animated: true)
            
            case .failure(let error):
                print(error)
                self?.errorToast(message: error)
            }
        }
    }

}
extension Forgetpassword_VC {
    
    func errorToast(message: String, duration: TimeInterval = 1.5) {
        // Create the toast label with full width minus padding
        let padding: CGFloat = 20.0
        let toastLabel = UILabel(frame: CGRect(x: padding,
                                               y: self.view.frame.size.height - 100,
                                               width: self.view.frame.size.width - 2 * padding,
                                               height: 45))
        
        // Set background color using RGB values for #FE0909
        toastLabel.backgroundColor = UIColor(red: 254/255, green: 9/255, blue: 9/255, alpha: 1.0) // Custom red color
        toastLabel.textColor = UIColor.white // Set text color to white
        toastLabel.textAlignment = .center
        toastLabel.font = UIFont.systemFont(ofSize: 16.0)
        toastLabel.text = message
        toastLabel.alpha = 1.0
        toastLabel.layer.cornerRadius = 8
        toastLabel.clipsToBounds = true
        
        // Add the toast to the view
        self.view.addSubview(toastLabel)
        
        // Animate the toast
        UIView.animate(withDuration: duration, delay: 0.5, options: .curveEaseOut, animations: {
            toastLabel.alpha = 0.0
        }) { _ in
            toastLabel.removeFromSuperview()
        }
    }


    func warningToast(message: String, duration: TimeInterval = 2.0) {
        // Create the toast label with full width minus padding
        let padding: CGFloat = 20.0
        let toastLabel = UILabel(frame: CGRect(x: padding,
                                               y: self.view.frame.size.height - 100,
                                               width: self.view.frame.size.width - 2 * padding,
                                               height: 45))
        
        // Set background color using RGB values for #FEAC09
        toastLabel.backgroundColor = UIColor(red: 254/255, green: 172/255, blue: 9/255, alpha: 1.0) // Custom warning color
        toastLabel.textColor = UIColor.black // Set text color to black for contrast
        toastLabel.textAlignment = .center
        toastLabel.font = UIFont.systemFont(ofSize: 16.0)
        toastLabel.text = message
        toastLabel.alpha = 1.0
        toastLabel.layer.cornerRadius = 10
        toastLabel.clipsToBounds = true
        
        // Add the toast to the view
        self.view.addSubview(toastLabel)
        
        // Animate the toast
        UIView.animate(withDuration: duration, delay: 0.5, options: .curveEaseOut, animations: {
            toastLabel.alpha = 0.0
        }) { _ in
            toastLabel.removeFromSuperview()
        }
    }

}
