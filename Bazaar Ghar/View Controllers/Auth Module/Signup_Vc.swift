//
//  Signup_Vc.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 07/09/2023.
//
import UIKit

class Signup_Vc: UIViewController,UITextFieldDelegate {
    @IBOutlet weak var fullname: UITextField!
    @IBOutlet weak var bacButton: UIButton!
    @IBOutlet weak var donthaveAccountBtn: UIButton!
    @IBOutlet weak var registerlabel: UILabel!
    @IBOutlet weak var securebtn: UIButton!
    @IBOutlet weak var securebtn2: UIButton!

    @IBOutlet weak var confirmpassword: UITextField!
    @IBOutlet weak var password: UITextField!
    @IBOutlet weak var countrycode: UITextField!
    @IBOutlet weak var registerbtn: UIButton!
    @IBOutlet weak var phoneNo: UITextField!
    @IBOutlet weak var emai: UITextField!
    var iconClick = false
    override func viewDidLoad() {
        super.viewDidLoad()
        securebtn.isHidden = true
        securebtn2.isHidden = true
        fullname.tintColor = .white
       

       confirmpassword.tintColor = .white
      password.tintColor = .white
    
      
         phoneNo.tintColor = .white
        emai.tintColor = .white
        phoneNo.delegate = self
        password.addTarget(self, action: #selector(textFieldDidChange(_:)),
                           for: UIControl.Event.editingChanged)
        confirmpassword.addTarget(self, action: #selector(textFieldDidChange2(_:)),
                           for: UIControl.Event.editingChanged)
        password.delegate = self
        confirmpassword.delegate = self
        fullname.delegate = self

    }
//    private func textField3(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
//           // Ensure the text field is the password field
//   
//            
//        let currentText = confirmpassword.text ?? ""
//        let newLength = currentText.count + string.count - range.length
//        return newLength >= 16  // Allow changes only if new length <= 16
//   
//       }
    @objc func textFieldDidChange(_ textField: UITextField) {
        if password.text == ""{
            securebtn.isHidden = true
        }else{
            securebtn.isHidden = false
        }

    }
    @objc func textFieldDidChange2(_ textField: UITextField) {
        if confirmpassword.text == ""{
            securebtn2.isHidden = true
        }else{
            securebtn2.isHidden = false
        }

    }
 


    func LanguageRender(){
        if LanguageManager.language == "ar"{
            bacButton.setImage(UIImage(systemName: "arrow.right"), for: .normal)
           }else{
               bacButton.setImage(UIImage(systemName: "arrow.left"), for: .normal)
           }
        registerlabel.text = "register".pLocalized(lang: LanguageManager.language)
        fullname.attributedPlaceholder = NSAttributedString(string:"enter_full_name".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        password.attributedPlaceholder = NSAttributedString(string:"password".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        emai.attributedPlaceholder = NSAttributedString(string:"email_address".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        confirmpassword.attributedPlaceholder = NSAttributedString(string:"confirm_password".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        
    
    
        donthaveAccountBtn.setTitle("have_an_account".pLocalized(lang: LanguageManager.language), for: .normal)
        registerbtn.setTitle("register".pLocalized(lang: LanguageManager.language), for: .normal)
        
           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
    }
    
    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
        self.navigationController?.isNavigationBarHidden = true
//        let gradientLayer = CAGradientLayer()
//             gradientLayer.frame = registerbtn.bounds
//             gradientLayer.colors = [UIColor.red.cgColor, UIColor.yellow.cgColor]
//             gradientLayer.locations = [0.0, 1.0]
//             gradientLayer.startPoint = CGPoint(x: 0.0, y: 0.5)
//             gradientLayer.endPoint = CGPoint(x: 1.0, y: 0.5)
//        registerbtn.layer.insertSublayer(gradientLayer, at: 0)
        registerbtn.layer.cornerRadius = registerbtn.bounds.height / 2
        registerbtn.clipsToBounds = true
        
        
        
       
        self.navigationController?.isNavigationBarHidden = true
//        countrycode.attributedPlaceholder = NSAttributedString(string:"+92", attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        self.navigationController?.isNavigationBarHidden = true
        phoneNo.attributedPlaceholder = NSAttributedString(string:"Enter phone number", attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
    
        
    }
//
//func textField2(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
//       // Ensure the text field is the password field
//
//           // Get the current text, and calculate the new length
//           let currentText = password.text ?? ""
//           let newLength = currentText.count + string.count - range.length
//           return newLength <= 16  // Allow changes only if new length <= 16
//       }
//   
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // Get the current text in the text field
        if textField == phoneNo{
            let currentText = phoneNo.text ?? ""
            // Check if the resulting text length will be greater than 9
            let newLength = currentText.count + string.count - range.length
            return newLength <= 9
        }else if textField == password {
            let currentText = password.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 16  // Allow changes only if new length <= 16
        }else if textField == fullname {
            let currentText = fullname.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 24  // Allow changes only if new length <= 16
        }
        else{
            let currentText = confirmpassword.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 16  // Allow changes only if new length <= 16
        }
        return true
    }
    @IBAction func registerbtn(_ sender: Any) {
        
        fullname.resignFirstResponder()
        emai.resignFirstResponder()
        phoneNo.resignFirstResponder()
        password.resignFirstResponder()
        confirmpassword.resignFirstResponder()
        if validation(){
            signup(email:emai.text ?? "",fullname: fullname.text ?? "", phone: "+966\(phoneNo.text ?? "")" ,password: password.text ?? "")
        }

    }
    
    
    func validation() -> Bool {
        if fullname.text == "" {
            self.warningToast(message: "Enter full name")
            return false
        }
        else if fullname.text?.count ?? 0 < 3 {
            self.warningToast(message: "Name must be Min 3 & Max 24 characters and contain only alphabets.")
            return false
        }
        else if emai.text == "" {
            self.warningToast(message: "Enter  Email")

            return false
        }else if phoneNo.text == "" {
            self.warningToast(message: "Enter your Phone Number")
            return false
        }else if phoneNo.text?.count ?? 0 < 9 {
            self.warningToast(message: "Enter Valid Phone Number")
            return false
        }else if password.text == "" {
            self.warningToast(message: "Enter  your Password")
            return false
        }else if  !isValidChracters(password?.text ?? "") {
            self.warningToast(message: "Password must be 8-16 characters and must be a combination of atleast 1 uppercase, 1 lowercase & 1 special character.")
            return false
        }else if confirmpassword.text == "" {
            self.warningToast(message: "Enter your Confirm Password")
            return false
        }else if password.text != confirmpassword.text {
            self.errorToast(message: "Password didn't matched")
            return false
        }
        
        
        return true
    }
  

    
    func isValidPhoneNumber(_ phoneNumber: String) -> Bool {
        let phoneRegex = "^[0-9]{9}$"  // Exactly 9 digits
        let phoneTest = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return phoneTest.evaluate(with: phoneNumber)
    }

    func isValidChracters(_ password: String) -> Bool {
        let passwordRegex = "^(?=.*[a-z])(?=.*[A-Z])(?=.*[!@#$%^&*(),.?\":{}|<>]).{8,16}$"
        let passwordTest = NSPredicate(format: "SELF MATCHES %@", passwordRegex)
        return passwordTest.evaluate(with: password)
    }
    func isValidName(_ name: String) -> Bool {
        let nameRegex = "^[A-Za-z]{3,24}$"
        let nameTest = NSPredicate(format: "SELF MATCHES %@", nameRegex)
        return nameTest.evaluate(with: name)
    }
    
    @IBAction func haveaccountloginbtn(_ sender: Any) {
        print("Button Tapped")
        let vc = Login_VC.getVC(.main)
       
        self.navigationController?.pushViewController(vc, animated: false)
    }
    @IBAction func countrycodebtn(_ sender: Any) {
    }
    @IBAction func securepassword(_ sender: Any) {
        if iconClick {
            securebtn.setImage(UIImage(systemName: "eye"), for: .normal)
            password.isSecureTextEntry = false
        } else {
            securebtn.setImage(UIImage(systemName:"eye.slash"), for: .normal)
            password.isSecureTextEntry = true
        }
        iconClick = !iconClick
    }
    @IBAction func securepassword2(_ sender: Any) {
        if iconClick {
            securebtn2.setImage(UIImage(systemName: "eye"), for: .normal)
            confirmpassword.isSecureTextEntry = false
        } else {
            securebtn2.setImage(UIImage(systemName:"eye.slash"), for: .normal)
            confirmpassword.isSecureTextEntry = true
        }
        iconClick = !iconClick
        
    }
    
    
    @objc func callback() {
        print("done")
        password.isSecureTextEntry = true
        
    }
    @objc func callback3() {
        print("done")
        confirmpassword.isSecureTextEntry = true
        
    }
    private func signup(email:String,fullname:String,phone:String,password:String){
        APIServices.signup(email: email, fullname: fullname, phone: phone, password: password, completion:{[weak self] data in
            switch data{
            case .success(let res):
                print(res)
                self?.view.makeToast("Register Email Succesfully")
                Timer.scheduledTimer(timeInterval: 0.2, target: self!, selector: #selector(self?.callback2), userInfo: nil, repeats: false)
                
            case .failure(let error):
                self?.errorToast(message: error)

            }
        }
                    
        
        
    )}
    @objc func callback2() {
        print("done")
        let vc = Login_VC.getVC(.main)

        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}


extension Signup_Vc {
    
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
extension String {
    func height(withConstrainedWidth width: CGFloat, font: UIFont) -> CGFloat {
        let constraintRect = CGSize(width: width, height: .greatestFiniteMagnitude)
        let boundingBox = self.boundingRect(with: constraintRect, options: .usesLineFragmentOrigin, attributes: [.font: font], context: nil)
        return ceil(boundingBox.height)
    }
}
