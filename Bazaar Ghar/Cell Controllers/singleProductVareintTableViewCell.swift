//
//  singleProductVareintTableViewCell.swift
//  Bazaar Ghar
//
//  Created by Developer on 07/02/2024.
//

import UIKit

class singleProductVareintTableViewCell: UITableViewCell {
    @IBOutlet weak var productname: UILabel!
    @IBOutlet weak var salePriceLbl: UILabel!
    @IBOutlet weak var productpricetxt: UILabel!
    @IBOutlet weak var productimg: UIImageView!
    @IBOutlet weak var deleteBtn: UIButton!
    @IBOutlet weak var varientscollectionview: UICollectionView!
    @IBOutlet weak var quantitylbl: UILabel!
    @IBOutlet weak var qtylbl: UILabel!

    var singelProductResponse: Variant?
    var varientCount: Int? {
        didSet{
            varientscollectionview.reloadData()
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        varientscollectionview.delegate = self
        varientscollectionview.dataSource = self
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
extension singleProductVareintTableViewCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return singelProductResponse?.selectedAttributes?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "singlevarientsCollectionViewCell", for: indexPath) as! singlevarientsCollectionViewCell
        let data = singelProductResponse?.selectedAttributes
        cell.namelbl.text = data?[indexPath.row].name
        cell.valueslbl.text = data?[indexPath.row].value
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width/3.2, height: 100)
    }
    
}
