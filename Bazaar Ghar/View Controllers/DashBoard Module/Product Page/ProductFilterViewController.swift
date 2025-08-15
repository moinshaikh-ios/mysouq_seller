//
//  ProductFilterViewController.swift
//  Bazaar Ghar
//
//  Created by Developer on 03/01/2024.
//

import UIKit

class ProductFilterViewController: UIViewController {
    @IBOutlet weak var productnamelbl: UILabel!
    @IBOutlet weak var productfilterlbl: UILabel!
    
    @IBOutlet weak var selectactiveoptlbl: UILabel!
    @IBOutlet weak var selectsalelbl: UILabel!
    @IBOutlet weak var myView: UIView!
    
    @IBOutlet weak var inactivelbl: UILabel!
    @IBOutlet weak var activelbl: UILabel!
    @IBOutlet weak var onsalelbl: UILabel!
    @IBOutlet weak var saleOption: UIImageView!
    @IBOutlet weak var onregularpricelbl: UILabel!
    @IBOutlet weak var saleOption1: UIImageView!
        @IBOutlet weak var activeOption: UIImageView!
        @IBOutlet weak var activeOption1: UIImageView!
    @IBOutlet weak var productNameTF: UITextField!
    @IBOutlet weak var searchBtn: UIButton!

    var onsale = Bool()
    var active = Bool()

        override func viewDidLoad() {
            super.viewDidLoad()
            
            saleOption.layer.cornerRadius = 10
            saleOption1.layer.cornerRadius = 10
            activeOption.layer.cornerRadius = 10
            activeOption1.layer.cornerRadius = 10
            searchBtn.layer.cornerRadius = 25

            let tap = UITapGestureRecognizer(target: self, action: #selector(self.handleTap(_:)))
            myView.addGestureRecognizer(tap)
        }
    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
    }
 
   func LanguageRender(){
       productnamelbl.text = "productname".pLocalized(lang: LanguageManager.language)
       productfilterlbl.text = "productfilteroption".pLocalized(lang: LanguageManager.language)
       productNameTF.attributedPlaceholder = NSAttributedString(string:"enterproducttitle".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])

       selectsalelbl.text = "selectsaleoption".pLocalized(lang: LanguageManager.language)
       onregularpricelbl.text = "onregularprice".pLocalized(lang: LanguageManager.language)
       onsalelbl.text = "onsaleprice".pLocalized(lang: LanguageManager.language)
       
       selectactiveoptlbl.text = "selectactiveoption".pLocalized(lang: LanguageManager.language)
       activelbl.text = "active".pLocalized(lang: LanguageManager.language)
       inactivelbl.text = "inactive".pLocalized(lang: LanguageManager.language)
       searchBtn.setTitle("search".pLocalized(lang: LanguageManager.language), for: .normal);
          UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
           UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left


   }
    //
        @objc func handleTap(_ sender: UITapGestureRecognizer? = nil) {
            self.dismiss(animated: false)
        }
    
    
    
        @IBAction func saleOptionBtnTapped(_ sender: Any) {
            saleOption.image = UIImage(named: "inboximg")
            saleOption1.image = UIImage(named: "circle_")
            onsale = false
        }
    
    
        @IBAction func saleOption1BtnTapped(_ sender: Any) {
            saleOption1.image = UIImage(named: "inboximg")
            saleOption.image = UIImage(named: "circle_")
            onsale = true
        }
    
    @IBAction func crossbtn(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
        @IBAction func ActiveOptionBtnTapped(_ sender: Any) {
            activeOption.image = UIImage(named: "inboximg")
            activeOption1.image = UIImage(named: "circle_")
            active = true

        }
    
    
        @IBAction func ActiveOption1BtnTapped(_ sender: Any) {
            activeOption1.image = UIImage(named: "inboximg")
            activeOption.image = UIImage(named: "circle_")
            active = false

        }
    
    @IBAction func searchBtnTapped(_ sender: Any) {
        self.dismiss(animated: false)
        NotificationCenter.default.post(name: Notification.Name("Productid"), object: nil, userInfo: ["productName":productNameTF.text ?? "", "onSale": onsale,"active":active])
    }


    
    }
