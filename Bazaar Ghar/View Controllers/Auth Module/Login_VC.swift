//
//  Login_VC.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 07/09/2023.
//

import UIKit
import Presentr


class Login_VC: UIViewController,UITextFieldDelegate {

    @IBOutlet weak var welcomeBackLable: UILabel!
    @IBOutlet weak var forgetLabel: UIButton!
    @IBOutlet weak var orLabel: UILabel!
    @IBOutlet weak var donthaveAccountLabel: UIButton!
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var securebtn: UIButton!

    
    @IBOutlet weak var emailtxt: UITextField!
    
    @IBOutlet weak var loginBtn: UIButton!
    @IBOutlet weak var password: UITextField!
    var iconClick = false
    var toast = String()
    override func viewDidLoad() {
        super.viewDidLoad()
        if(toast == "isCome"){
            self.view.makeToast("Please Check your email")
        }
        emailtxt.text = "mk@gmail.com"
        emailtxt.tintColor = .white
        password.text = "Test@1234"
        password.tintColor = .white
        password.delegate = self
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
           // Ensure the text field is the password field
           if textField == password {
               // Get the current text, and calculate the new length
               let currentText = textField.text ?? ""
               let newLength = currentText.count + string.count - range.length
               return newLength <= 16  // Allow changes only if new length <= 16
           }
           return true
       }
    override func viewWillDisappear(_ animated: Bool) {
        self.toast = ""
        
    }
    
    func validation() -> Bool {
          if emailtxt.text == "" {
              self.warningToast(message: "Enter your Email")

              return false
          } else if !isValidEmail(emailtxt.text ?? "") {
              self.warningToast(message: "Please enter a valid email")

              return false
          } else if password.text == "" {
              
              self.warningToast(message: "Enter your Password")

              return false
          }else if  !isValidChracters(password?.text ?? "") {
              self.warningToast(message: "Invalid Username or Password ")
              return false
          }
          return true
      }
    func isValidEmail(_ email: String) -> Bool {
           let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
           let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegEx)
           return emailPredicate.evaluate(with: email)
       }
    func isValidChracters(_ password: String) -> Bool {
        let passwordRegex = "^(?=.*[a-z])(?=.*[A-Z])(?=.*[!@#$%^&*(),.?\":{}|<>]).{8,16}$"
        let passwordTest = NSPredicate(format: "SELF MATCHES %@", passwordRegex)
        return passwordTest.evaluate(with: password)
    }

    
    func LanguageRender(){
        if LanguageManager.language == "ar"{
            backBtn.setBackgroundImage(UIImage(systemName: "arrow.forward.circle"), for: .normal)
           }else{
            backBtn.setBackgroundImage(UIImage(systemName: "arrow.backward.circle"), for: .normal)
           }
        welcomeBackLable.text = "welcom_back".pLocalized(lang: LanguageManager.language)
        emailtxt.attributedPlaceholder = NSAttributedString(string:"email_address".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        password.attributedPlaceholder = NSAttributedString(string:"password".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        
    
        forgetLabel.setTitle("forget_password".pLocalized(lang: LanguageManager.language), for: .normal);
        orLabel.text = "or".pLocalized(lang: LanguageManager.language)
        
        loginBtn.setTitle("login".pLocalized(lang: LanguageManager.language), for: .normal);
        donthaveAccountLabel.setTitle("don't_have_account".pLocalized(lang: LanguageManager.language), for: .normal);
        
        
           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
    }
  
    override func viewWillAppear(_ animated: Bool) {
//        emailtxt.text = "ss@example.com"
//        password.text = "Password@1"
        LanguageRender()
        if password.text == ""{
            securebtn.isHidden = true
        }else{
            securebtn.isHidden = false
        }

        self.navigationController?.isNavigationBarHidden = true
        loginBtn.clipsToBounds = true
        password.addTarget(self, action: #selector(textFieldDidChange(_:)),
                           for: UIControl.Event.editingChanged)
      
    }
    @objc func textFieldDidChange(_ textField: UITextField) {
        if password.text == ""{
            securebtn.isHidden = true
        }else{
            securebtn.isHidden = false
        }
    }
    
    private func pushnotificationapi(){
        APIServices.pushnotificationapi{[weak self] data in
            switch data{
            case .success(let res):
              print(res)
            case .failure(let error):
                print(error)
            }
        }
    }
  
    @objc func callback() {
        print("done")
        password.isSecureTextEntry = true
    }
    
    @IBAction func backbtn(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func securepasswordbtn(_ sender: Any) {
        if iconClick {
            securebtn.setImage(UIImage(systemName: "eye"), for: .normal)
            password.isSecureTextEntry = false
        } else {
            securebtn.setImage(UIImage(systemName:"eye.slash"), for: .normal)
            password.isSecureTextEntry = true
        }
        iconClick = !iconClick
    }
    
    @IBAction func loginbtn(_ sender: Any) {
      
        emailtxt.resignFirstResponder()
        password.resignFirstResponder()

        if validation(){
            loginWithEmail(email: emailtxt.text ?? "",password: password.text ?? "")
        }
        self.view.endEditing(true)

    }
    
    @IBAction func forgetpassword(_ sender: Any) {
        let vc = Forgetpassword_VC.getVC(.main)
       self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
    @IBAction func createaccountbtn(_ sender: Any) {
        let vc = Signup_Vc.getVC(.main)
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    private func loginWithEmail(email:String,password:String){
        APIServices.login(email: email, password: password){[weak self] data in
            switch data{
            case .success(let res):
               // if(res.user?.status == "active"){
                    if res.user?.role == "requestedSeller" {
//                        let alert = UIAlertController(title: "Alert", message: "Your account is currently under review. Please check back later to see if the review process is complete. Thank you for using our service.", preferredStyle: .alert)
//                        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
//                        }))
//                        self?.present(alert, animated: true, completion: nil)
                        AppDefault.userName = res.user?.fullname
                        AppDefault.userId = res.user?.id ?? ""
                        AppDefault.userLogedIn = true
                        AppDefault.currentUser = res.user
                        AppDefault.accessToken =  res.tokens?.access?.token ?? ""
                        self?.successToast(message: "Login Succesfully")
                        self?.pushnotificationapi()
                        appDelegate.GotoDashboard()
                    }else {
                        AppDefault.userName = res.user?.fullname
                        AppDefault.userId = res.user?.id ?? ""
                        AppDefault.userLogedIn = true
                        AppDefault.currentUser = res.user
                        AppDefault.accessToken =  res.tokens?.access?.token ?? ""
                        self?.successToast(message: "Login Succesfully")
                        self?.pushnotificationapi()
                        appDelegate.GotoDashboard()
                    }
//                }else{
//                    let alert = UIAlertController(title: "Alert", message: "Please contact us on our support.\r\nCall us 24/7 +966 xx xxx - xxxx.\r\nEmail: hello@mysouq.com", preferredStyle: .alert)
//                    alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { action in
//                    
//                    }))
//                    self?.present(alert, animated: true, completion: nil)
//                }

            case .failure(let error):
                
            
                self?.errorToast(message: error)
               
                print(error)
            }
        }
    }
    
    @objc func callback2() {
        print("done")
        let vc = tabbar_controller.getVC(.main)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}


extension Login_VC {
    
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

    
   

    func successToast(message: String, duration: TimeInterval = 1.5) {
        // Create the toast label with full width minus padding
        let padding: CGFloat = 20.0
        let toastLabel = UILabel(frame: CGRect(x: padding,
                                               y: self.view.frame.size.height - 100,
                                               width: self.view.frame.size.width - 2 * padding,
                                               height: 45))
        
        // Set background color using RGB values for #00CE00
        toastLabel.backgroundColor = UIColor(red: 0/255, green: 206/255, blue: 0/255, alpha: 1.0) // Custom green color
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
        let padding: CGFloat = 20.0
        let toastLabel = UILabel()
        
        // Set the message, background color, and text properties
        toastLabel.text = message
        toastLabel.backgroundColor = UIColor(red: 254/255, green: 172/255, blue: 9/255, alpha: 1.0) // Custom warning color
        toastLabel.textColor = UIColor.black
        toastLabel.textAlignment = .center
        toastLabel.font = UIFont.systemFont(ofSize: 16.0)
        toastLabel.numberOfLines = 0  // Allows for multiple lines
        toastLabel.layer.cornerRadius = 10
        toastLabel.clipsToBounds = true
        
        // Calculate dynamic height for multi-line message
        let labelWidth = self.view.frame.size.width - 2 * padding
        let labelHeight = message.height(withConstrainedWidth: labelWidth, font: toastLabel.font) + 20
        
        // Set frame with adjusted height
        toastLabel.frame = CGRect(x: padding, y: self.view.frame.size.height - 100, width: labelWidth, height: labelHeight)
        
        // Add the toast to the view
        self.view.addSubview(toastLabel)
        
        // Animate the toast
        UIView.animate(withDuration: duration, delay: 0.5, options: .curveEaseOut, animations: {
            toastLabel.alpha = 0.0
        }) { _ in
            toastLabel.removeFromSuperview()
        }
    }
   
    // Helper to calculate height based on text and font
  

}

