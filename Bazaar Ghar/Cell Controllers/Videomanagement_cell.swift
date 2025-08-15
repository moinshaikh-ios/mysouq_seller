//
//  Videomanagement_cell.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 02/11/2023.
//

import UIKit

class Videomanagement_cell: UITableViewCell {
    @IBOutlet weak var productImage: UIImageView!
    @IBOutlet weak var  productname: UILabel!
    @IBOutlet weak var  views: UILabel!
    @IBOutlet weak var  deletebtn: UIButton!
    @IBOutlet weak var  sharebtn: UIButton!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    

}
