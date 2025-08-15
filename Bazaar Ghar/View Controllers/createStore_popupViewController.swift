//
//  createStore_popupViewController.swift
//  Bazaar Ghar
//
//  Created by Moin on 09/12/2024.
//

import UIKit

class createStore_popupViewController: UIViewController {

    var isComeFrom = String()
    @IBOutlet weak var cancelStoreBtn: UIButton!
    @IBOutlet weak var createStoreBtn: UIButton!
    var nav : UINavigationController?
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func createstore_btn(_ sender: Any) {
        let vc = StoreDetail_VC.getVC(.main)
        self.nav?.pushViewController(viewController: vc, animated: false) {
            self.dismiss(animated: true)
        }
    }
    
    @IBAction func cancelBtnTap(_ sender: Any) {
        if(isComeFrom == "orderPage"){
            print("__________orderPage_________________")
            appDelegate.GotoDashboard()
        }else if(isComeFrom == "inboxPage"){
            print("__________inboxPage_________________")
            appDelegate.GotoDashboard()
        }else if(isComeFrom == "home"){
            self.dismiss(animated: true)
        }else {
            self.dismiss(animated: true)
        }
    }
    

}
