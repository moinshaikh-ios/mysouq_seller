//
//  Register_VC.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 08/09/2023.
//

import UIKit

class Register_VC: UIViewController {

    @IBOutlet weak var comfortLabel: UILabel!
    @IBOutlet weak var shoplabel: UILabel!
    @IBOutlet weak var homelabel: UILabel!
    @IBOutlet weak var enhoyexperiencelable: UILabel!
    @IBOutlet weak var experience: UILabel!
  
    @IBOutlet weak var registerBtn: UIButton!
    @IBOutlet weak var loginBtn: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
      
     
              
                // Optional: You can round the button's corners for a better appearance
            
              
        // Do any additional setup after loading the view.
    }
    func LanguageRender(){
     
        comfortLabel.text = "comfort".pLocalized(lang: LanguageManager.language)
        shoplabel.text = "shop".pLocalized(lang: LanguageManager.language)
        homelabel.text = "home".pLocalized(lang: LanguageManager.language)
        enhoyexperiencelable.text = "enjoy_our_redefined".pLocalized(lang: LanguageManager.language)
        experience.text = "experience".pLocalized(lang: LanguageManager.language)
        loginBtn.setTitle("login".pLocalized(lang: LanguageManager.language), for: .normal); registerBtn.setTitle("register".pLocalized(lang: LanguageManager.language), for: .normal)
     

           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
    }
    override func viewWillAppear(_ animated: Bool) {
        navigationController?.navigationBar.isHidden = true
       
        self.LanguageRender()
        
      
             // Optional: You can round the button's corners for a better appearance
             loginBtn.layer.cornerRadius = loginBtn.bounds.height / 2
             loginBtn.clipsToBounds = true

       
             
             // Optional: You can round the button's corners for a better appearance
        registerBtn.layer.cornerRadius = registerBtn.bounds.height / 2
        registerBtn.clipsToBounds = true
    
    }
    
    @IBAction func loginbtn(_ sender: Any) {
        let vc = Login_VC.getVC(.main)
       
        self.navigationController?.pushViewController(vc, animated: true)
       
        
    }
    @IBAction func registerbtn(_ sender: Any) {
      
        let vc = Signup_Vc.getVC(.main)
       
        self.navigationController?.pushViewController(vc, animated: true)
        
        
    }

}
