//
//  SelectProductsTableViewCell.swift
//  Bazaar Ghar
//
//  Created by Developer on 12/01/2024.
//

import UIKit

class SelectProductsTableViewCell: UITableViewCell {
    @IBOutlet weak var productimage: UIImageView!
    
    @IBOutlet weak var productname: UILabel!
    @IBOutlet weak var productDiscription: UILabel!
    @IBOutlet weak var productPrice: UILabel!

    @IBOutlet weak var checkBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
