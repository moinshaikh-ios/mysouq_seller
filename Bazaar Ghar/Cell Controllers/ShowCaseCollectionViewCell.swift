//
//  ShowCaseCollectionViewCell.swift
//  Bazaar Ghar
//
//  Created by Developer on 12/02/2025.
//

import UIKit

class ShowCaseCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var price: UILabel!
    @IBOutlet weak var image: UIImageView!
    
    @IBOutlet weak var quantity: UILabel!
    @IBOutlet weak var saleprice: UILabel!
    @IBOutlet weak var productName: UILabel!
    @IBOutlet weak var showhideButton: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
