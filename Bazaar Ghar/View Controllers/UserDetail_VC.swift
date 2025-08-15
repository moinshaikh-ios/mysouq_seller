//
//  UserDetail_VC.swift
//  Bazaar Ghar
//
//  Created by Developer on 07/12/2023.
//

import UIKit
import IQKeyboardManagerSwift

class UserDetail_VC: UIViewController,UITextFieldDelegate{
    
    @IBOutlet weak var userdetaillbl: UILabel!
    @IBOutlet weak var backbtn: UIButton!
    @IBOutlet weak var fullnametxt: UITextField!
    @IBOutlet weak var emailtxt: UITextField!
    @IBOutlet weak var countrycode: UITextField!
    @IBOutlet weak var phonenumbertxt: UITextField!
    @IBOutlet weak var passwordtxt: UITextField!
    @IBOutlet weak var confirmpasswordtxt: UITextField!
    @IBOutlet weak var updatebtn: UIButton!

  
    override func viewDidLoad() {
        passwordtxt.delegate = self
        countrycode.delegate = self
        phonenumbertxt.delegate = self
        confirmpasswordtxt.delegate = self
        fullnametxt.delegate = self
        passwordtxt.enablePasswordToggle()
        confirmpasswordtxt.enablePasswordToggle()
    }
   func languagerender(){
       if LanguageManager.language == "ar"{
           backbtn.setImage(UIImage(systemName: "arrow.right"), for: .normal)
          }else{
              backbtn.setImage(UIImage(systemName: "arrow.left"), for: .normal)
          }

       userdetaillbl.text = "userdetail".pLocalized(lang: LanguageManager.language)
       fullnametxt.attributedPlaceholder = NSAttributedString(string:"enterfullname".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
       emailtxt.attributedPlaceholder = NSAttributedString(string:"emailaddress".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
       passwordtxt.attributedPlaceholder = NSAttributedString(string:"password".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
       confirmpasswordtxt.attributedPlaceholder = NSAttributedString(string:"confirmpassword".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
       updatebtn.setTitle("update".pLocalized(lang: LanguageManager.language), for: .normal);
          UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
           UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
    }
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }
    
    override func viewWillAppear(_ animated: Bool) {
        languagerender()
        self.fullnametxt.text =  AppDefault.currentUser?.fullname
        self.emailtxt.text =  AppDefault.currentUser?.email
        self.phonenumbertxt.text = AppDefault.currentUser?.phone
        self.countrycode.text =  "+966"
         
        
    }
    @IBAction func updatedetailbtn(_ sender: Any) {
        if validation(){
            if emailtxt.text == AppDefault.currentUser?.email && phonenumbertxt.text == AppDefault.currentUser?.phone {
                userdetailapi(id: AppDefault.userId  ?? "", fullname: fullnametxt.text ?? "", email:"", phone: "", password: passwordtxt.text ?? "", agreement: "")
            }else if emailtxt.text == AppDefault.currentUser?.email && phonenumbertxt.text != AppDefault.currentUser?.phone {
                userdetailapi(id: AppDefault.userId  ?? "", fullname: fullnametxt.text ?? "", email:"", phone: phonenumbertxt.text ?? "", password: passwordtxt.text ?? "", agreement: "")
            }else if emailtxt.text != AppDefault.currentUser?.email && phonenumbertxt.text == AppDefault.currentUser?.phone {
                userdetailapi(id: AppDefault.userId  ?? "", fullname: fullnametxt.text ?? "", email: emailtxt.text ?? "", phone:"", password: passwordtxt.text ?? "", agreement: "")
            }else {
                userdetailapi(id: AppDefault.userId  ?? "", fullname: fullnametxt.text ?? "", email: emailtxt.text ?? "", phone: phonenumbertxt.text ?? "", password: passwordtxt.text ?? "", agreement: "")
            }

        }
        self.view.endEditing(true)
    }
    
    func userdetailapi(id:String,fullname:String,email:String,phone:String,password:String,agreement:String){
        APIServices.updateuserdetail(id: id, fullname: fullname, email: email, phone: phone, password: password,agreement:agreement){[weak self] data in
            switch data{
            case .success(let res):
                print(res)
                self?.view.makeToast("Successfully Updated")
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    AppDefault.userLogedIn = false
                    appDelegate.GotoLoginVc()
                }
            case .failure(let error):
                self?.view.makeToast(error)
                print(error)
            }
        }
    }
    func validation() -> Bool {
        if fullnametxt.text == "" {
            view.makeToast("Enter full name")
            return false
        }else if fullnametxt.text?.count ?? 0 < 3 {
            Utility().warningToast(message: "Name must be min 3 and max 32 characters")
            return false
        }else if emailtxt.text == "" {
            Utility().warningToast(message: "Enter  Email")
            return false
        }else if countrycode.text == "" {
            Utility().warningToast(message: "Enter  your countrycode")
            return false
        }else if phonenumbertxt.text == "" {
            Utility().warningToast(message:"Enter  your phone Number")
            return false
        }else if passwordtxt.text == "" {
            Utility().warningToast(message: "Enter  your Password")
            return false
        }else if  !Utility().isValidChracters(passwordtxt?.text ?? "") {
            Utility().warningToast(message: "Password must be 8-16 characters and must be a combination of atleast 1 uppercase, 1 lowercase & 1 special character.")
            return false
        }else if confirmpasswordtxt.text == "" {
            Utility().warningToast(message: "Enter your Confirm Password")
            return false
        }else if passwordtxt.text != confirmpasswordtxt.text {
            self.errorToast(message: "Password didn't matched")
            return false
        
        }
        return true
    }
 
    

    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // Get the current text in the text field
        if textField == fullnametxt{
            let currentText = fullnametxt.text ?? ""
            // Check if the resulting text length will be greater than 9
            let newLength = currentText.count + string.count - range.length
            return newLength <= 32
        }else if textField == emailtxt {
            let currentText = emailtxt.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 32  // Allow changes only if new length <= 16
        }else if textField == countrycode {
            let currentText = countrycode.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 4  // Allow changes only if new length <= 16
        }
        else if textField == phonenumbertxt {
            let currentText = phonenumbertxt.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 13  // Allow changes only if new length <= 16
        }
        else if textField == passwordtxt {
            let currentText = passwordtxt.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 16  // Allow changes only if new length <= 16
        }
        else{
            let currentText = confirmpasswordtxt.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 16  // Allow changes only if new length <= 16
        }
        return true
    }
        
    }
    

extension UserDetail_VC {
    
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
}
