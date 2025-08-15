//
//  AgreementPopController.swift
//  Bazaar Ghar
//
//  Created by Umair Ali on 28/11/2024.
//

import UIKit

class AgreementPopController: UIViewController {

    @IBOutlet weak var checkbox_btn: UIButton!
    @IBOutlet weak var btn1: UIButton!
    @IBOutlet weak var btn2: UIButton!
    @IBOutlet weak var textView: UITextView!

    var titleText:String? = nil
    var headingText:String? = nil
    var isOneButton = false

    var btn1Title = "Agree"
    var btn2Title = "Cancel"

    var btn1Callback:(()->Void)?
    var btn2Callback:(()->Void)?
    
    let termsText = "By signing up for MySouq, you consent to the collection, storage, and processing of your personal and transactional data in accordance with the applicable laws of the Kingdom of Saudi Arabia (KSA). Your data will be used solely for improving platform services, facilitating transactions, and ensuring compliance with KSA regulations.\n \nMySouq implements stringent security measures to protect your information and will not share your data with unauthorized third parties. For more details, refer to our Privacy Policy."

    override func viewDidLoad() {
        super.viewDidLoad()
        DispatchQueue.main.async {

            self.btn1.setTitle(self.btn1Title, for: .normal)
            self.btn1.layer.cornerRadius = 5
            self.btn2.setTitle(self.btn2Title, for: .normal)
            self.btn2.layer.cornerRadius = 5
            
            if self.isOneButton == true {
                self.btn1.isHidden = true
            }
        }
        let attributedString = NSMutableAttributedString(string: termsText)

        let privacyPolicyText = "Privacy Policy"
        if let range = termsText.range(of: privacyPolicyText) {
            let nsRange = NSRange(range, in: termsText)
            attributedString.addAttribute(.link, value: "https://stage.mysouq.com/privacy/", range: nsRange)
        }

        textView.attributedText = attributedString
        textView.isEditable = false
        textView.isSelectable = true
        textView.isScrollEnabled = true
        textView.dataDetectorTypes = .link
        textView.textAlignment = .left
        textView.font = UIFont.systemFont(ofSize: 16)
        textView.translatesAutoresizingMaskIntoConstraints = false
    }
    
    @IBAction func AgreeButton(_ sender: UIButton) {
        if let callback = self.btn1Callback{
            self.dismiss(animated: true) {
                callback()
            }
        }

    }
    @IBAction func cancelbtn(_ sender: Any) {
        if let callback = self.btn2Callback{
            self.dismiss(animated: true) {
                callback()
            }
        }
    }
    @IBAction func check_btn(_ sender: Any) {
        if checkbox_btn.isSelected == true{
            btn1.isEnabled = false
        }else{
            self.btn1
                .isEnabled = true
        }
        checkbox_btn.isSelected.toggle()
    }
    

}
