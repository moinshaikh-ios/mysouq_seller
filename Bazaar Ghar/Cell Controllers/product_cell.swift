//
//  product_Cell.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 18/10/2023.
//

import UIKit

class product_Cell: UICollectionViewCell {
    @IBOutlet weak var orderId: UILabel!

    @IBOutlet weak var inactivelbl: UILabel!
    @IBOutlet weak var activelbl: UILabel!
    @IBOutlet weak var qtylbl: UILabel!

    @IBOutlet weak var activeview: UIView!
    @IBOutlet weak var productimage: UIImageView!
    
    @IBOutlet weak var productname: UILabel!
    @IBOutlet weak var quantityQTYlbl: UILabel!

    @IBOutlet weak var quantityQTY: UILabel!
    @IBOutlet weak var deletebtn: UIButton!
    @IBOutlet weak var editbtn: UIButton!

    @IBOutlet weak var discountPrice: UILabel!
    @IBOutlet weak var productPrice: UILabel!
    @IBOutlet weak var productPriceLine: UIView!
    
}
