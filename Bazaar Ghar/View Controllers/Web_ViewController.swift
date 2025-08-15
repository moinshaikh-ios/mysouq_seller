//
//  Web_ViewController.swift
//  Bazaar Ghar
//
//  Created by Developer on 14/12/2023.
//

import UIKit
import WebKit

class Web_ViewController: UIViewController {


    @IBOutlet weak var webView: WKWebView!
    var url = String()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
       
        self.view.addSubview(webView)
        
         if let url = URL (string:url) {
            let requestObj = URLRequest(url: url)
            self.webView.load(requestObj)
        }
    }

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
