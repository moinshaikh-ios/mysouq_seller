//
//  inviteFriends_Vc.swift
//  Bazaar Ghar
//
//  Created by Developer on 08/12/2023.
//

import UIKit

class inviteFriends_Vc: UIViewController {
    @IBOutlet weak var invitefriendlbl: UILabel!
    @IBOutlet weak var backbtn: UIButton!
    @IBOutlet weak var referalcodetxt: UILabel!

    @IBOutlet weak var invitefriendbtn: UIButton!
    @IBOutlet weak var copybtn: UIButton!
    @IBOutlet weak var pleasesharetxt: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        self.referalcodetxt.text = AppDefault.currentUser?.refCode

    }
    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
    }
    func LanguageRender(){
     
//        if LanguageManager.language == "ar"{
//            backbtn.setImage(UIImage(systemName: "arrow.right"), for: .normal)
//           }else{
//               backbtn.setImage(UIImage(systemName: "arrow.left"), for: .normal)
//           }
        
        invitefriendlbl.text = "invitefriend".pLocalized(lang: LanguageManager.language)
        pleasesharetxt.text = "pleaseshare".pLocalized(lang: LanguageManager.language)
        invitefriendbtn.setTitle("invitefriend".pLocalized(lang: LanguageManager.language), for: .normal);
        copybtn.setTitle("copy".pLocalized(lang: LanguageManager.language), for: .normal);
           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left


    }
    
    @IBAction func copyReferralCode(_ sender: Any) {
    
           guard let referralCode = referalcodetxt.text else {
               return
           }
           
          
           UIPasteboard.general.string = referralCode
           
        self.view.makeToast("Copied Successfull")
        
         
       }
   
    @IBAction func inviteFriend(_ sender: Any) {
        guard let referralCode = referalcodetxt.text else {
            return
        }
     
        let inviteLink = "\(AppConstantsURls.APIURL.baseURL)invite?code=\(referralCode)"
     
        let activityViewController = UIActivityViewController(activityItems: [inviteLink], applicationActivities: nil)

        activityViewController.excludedActivityTypes = [UIActivity.ActivityType.airDrop]

        present(activityViewController, animated: true, completion: nil)
    }


}
