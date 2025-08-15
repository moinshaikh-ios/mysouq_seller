//
//  VarientsTableViewCell.swift
//  Bazaar Ghar
//
//  Created by Developer on 07/02/2024.
//

import UIKit

class AddVarientsTableviewCell: UITableViewCell {
    @IBOutlet weak var nametxt: UILabel!
    
    @IBOutlet weak var tapbtn: UIButton!
    @IBOutlet weak var dropdownbtn: UIButton!
    @IBOutlet weak var selecttxt: UILabel!
    
    var varientSelectMenu: [UIMenuElement] = []
    var vareintSelectData = [String]() {
        didSet {
            VarientbtnMenuList()
        }
    }
    var sel: [SelectedAttribute] = []

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
       
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func VarientbtnMenuList() {
        
        let varientSelectBtnAction: (UIAction) -> Void = { [weak self] action in
            guard let self = self else { return }
            if let selectedIndex = self.varientSelectMenu.firstIndex(where: { $0.title == action.title }) {
                // Do something with the selected index, for example, print it
                print("Selected Index: \(selectedIndex)")
            
             
                    // Update the label text
                    self.selecttxt.text = action.title
                    
                NotificationCenter.default.post(name: Notification.Name("variants"), object: nil , userInfo: ["value": action.title,"namCount": tapbtn.tag])

            }
        }

        for fruit in vareintSelectData{
            varientSelectMenu.append(UIAction(title: fruit , handler: varientSelectBtnAction))
        }

        tapbtn.menu = UIMenu(options: .displayInline, children: varientSelectMenu)
    }
}
