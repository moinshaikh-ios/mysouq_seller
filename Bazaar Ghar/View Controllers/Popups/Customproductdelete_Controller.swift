//
//  Customproductdelete_Controller.swift
//  Bazaar Ghar
//
//  Created by Umair Ali on 21/11/2024.
//

import UIKit

class Customproductdelete_Controller: UIViewController {
    @IBOutlet weak var alertTitle: UILabel!
    @IBOutlet weak var alertHeading: UILabel!

    @IBOutlet weak var btn1: UIButton!
    @IBOutlet weak var btn2: UIButton!
    var titleText:String? = nil
    var headingText:String? = nil

    var btn1Title = "No".pLocalized()
    var btn2Title = "Yes".pLocalized()
  
    
    var btn1Callback:(()->Void)?
    var btn2Callback:(()->Void)?
    var isOneButton = false
    override func viewDidLoad() {
        super.viewDidLoad()
        DispatchQueue.main.async {
            self.alertTitle.text = self.titleText?.pLocalized()
              self.alertTitle.numberOfLines = 0  // Allow unlimited lines (will break on word wrap)
              self.alertTitle.lineBreakMode = .byWordWrapping // Ensure text wraps correctly
              
              // Optional: Set a fixed width for the alert title if it needs to be wrapped at a specific width
              // You can set this programmatically or via Interface Builder (IB)
              let maxWidth: CGFloat = self.view.frame.width - 40 // Adjust the width to fit your design
              self.alertTitle.preferredMaxLayoutWidth = maxWidth
              
              // Set the alert heading (no changes here)
              self.alertHeading.text = self.headingText?.pLocalized()

              // Set button titles
              self.btn1.setTitle(self.btn1Title.pLocalized(), for: .normal)
              self.btn2.setTitle(self.btn2Title.pLocalized(), for: .normal)

              // Set button corner radius for rounded corners
              self.btn1.layer.cornerRadius = 5
              self.btn2.layer.cornerRadius = 5

              // Set background image for btn1 (you can change this to btn2 if needed)
              if let buttonImage = UIImage(named: "inboximg") {
                  self.btn1.setBackgroundImage(buttonImage, for: .normal)
              }

              // Alternatively, you can set a background color to see the button better while testing
              self.btn1.backgroundColor = .clear // Make sure the background color is clear, so the image shows
              self.btn2.backgroundColor = .clear // Sa
           
            if self.isOneButton == true {
                self.btn1.isHidden = true
            }
        }
        // Do any additional setup after loading the view.
    }
    @IBAction func didTapLeftButton(_ sender: UIButton) {
        if let callback = self.btn1Callback{
            self.dismiss(animated: true) {
                callback()
            }
        }
    }
    @IBAction func didTapRightButton(_ sender: UIButton) {
        if let callback = self.btn2Callback{
            self.dismiss(animated: true) {
                callback()
            }
        }
    }
    
}
