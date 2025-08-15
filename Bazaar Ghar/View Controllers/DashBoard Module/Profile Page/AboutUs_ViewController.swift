//
//  AboutUs_ViewController.swift
//  Bazaar Ghar
//
//  Created by Umair Ali on 08/11/2024.
//

import UIKit

class AboutUs_ViewController: UIViewController {
    @IBOutlet weak var privacypolicylbl: UIButton!
    @IBOutlet weak var termsconditionlbl: UIButton!
    @IBOutlet weak var faqslbl: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        faqslbl.setTitle("faqs".pLocalized(lang: LanguageManager.language), for: .normal)

        privacypolicylbl.setTitle("privacypolicy".pLocalized(lang: LanguageManager.language), for: .normal)
        termsconditionlbl.setTitle("termsandconditions".pLocalized(lang: LanguageManager.language), for: .normal)
        // Do any additional setup after loading the view.
    }
    
    @IBAction func termsconditionbtn(_ sender: Any) {
        let vc = Web_ViewController.getVC(.main)
        vc.url = "\(AppConstantsURls.APIURL.baseURL)terms/"
      self.navigationController?.pushViewController(vc, animated: false)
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
 

}
