//
//  order_detail_cell.swift
//  Bazaar Ghar
//
//  Created by Zany on 01/11/2023.
//

import UIKit


class order_detail_cell: UITableViewCell {

    @IBOutlet weak var productImage: UIImageView!
    @IBOutlet weak var  title: UILabel!
    @IBOutlet weak var  price: UILabel!
    

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
