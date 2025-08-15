//
//  VareintTableViewCell.swift
//  Bazaar Ghar
//
//  Created by Developer on 15/01/2024.
//

import UIKit

class VareintTableViewCell: UITableViewCell {
    
    @IBOutlet weak var lbl: UILabel!
    @IBOutlet weak var TF: UITextField!
    @IBOutlet weak var btn: UIButton!
    @IBOutlet weak var varientsCollectionView: UICollectionView!

    
     var values = [String]()

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

extension VareintTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return values.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "productVarientsCollectionViewCell", for: indexPath) as! productVarientsCollectionViewCell
        cell.subcollectionlabel.text = values[indexPath.row]
        cell.crossBtn.tag = indexPath.row
        cell.crossBtn.addTarget(self, action: #selector(crossBtn(_:)), for: .touchUpInside)

        return cell
    }

    @objc func crossBtn(_ sender: UIButton){
        values.remove(at: sender.tag)
        varientsCollectionView.reloadData()
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let label = UILabel(frame: CGRect.zero)
              if indexPath.row <= values.count - 1 {
                  label.text =  values[indexPath.row]
              }
              
              label.sizeToFit()
        return CGSize(width: label.frame.width + 15, height: collectionView.frame.height/2)
    }
    
}
