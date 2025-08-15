//
//  videodemandtableviewcell.swift
//  Bazaar Ghar
//
//  Created by Developer on 01/01/2024.
//

import UIKit

class videodemandtableviewcell: UITableViewCell {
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
