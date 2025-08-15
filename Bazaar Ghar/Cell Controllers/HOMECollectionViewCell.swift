//
//  HOMECollectionViewCell.swift
//  Bazaar Ghar
//
//  Created by Developer on 21/08/2023.
//

import UIKit

class HOMECollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var discountPrice: UILabel!
    @IBOutlet weak var productimage: UIImageView!
    @IBOutlet weak var productname: UILabel!
    @IBOutlet weak var productPrice: UILabel!
}



class Inbox_TableViewCell: UITableViewCell {
    @IBOutlet weak var inbox_img: UIImageView!
    
    @IBOutlet weak var lblcount: UILabel!
    @IBOutlet weak var namelbl: UILabel!
    @IBOutlet weak var inbox_date: UILabel!
    @IBOutlet weak var inbox_lbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}



class NotificationTblCell: UITableViewCell {
    @IBOutlet weak var inbox_img: UIImageView!
    @IBOutlet weak var cancelBtn: UIButton!
    @IBOutlet weak var acceptBtn: UIButton!
    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var namelbl: UILabel!
    @IBOutlet weak var userDescriptioLbl: UILabel!
    @IBOutlet weak var inbox_lbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
