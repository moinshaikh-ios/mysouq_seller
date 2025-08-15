import UIKit
class CustomerMessageTableViewCell: UITableViewCell {

    @IBOutlet weak var lbl : UILabel!
    @IBOutlet weak var mainimg : UIImageView!
    @IBOutlet weak var msg : UILabel!

    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)


    }
    
}
