//
//  HomeTableViewCell.swift
//  Bazaar Ghar
//
//  Created by Developer on 21/08/2023.
//

import UIKit

class HomeTableViewCell: UITableViewCell {
    @IBOutlet weak var Homecollectionview: UICollectionView!
    @IBOutlet weak var img: UIImageView!


    var imageArr = [
        UIImage(named: "1"),
        UIImage(named: "2"),
        UIImage(named: "3"),
        UIImage(named: "4"),
        UIImage(named: "5"),
        UIImage(named: "6"),
        UIImage(named: "7"),
        UIImage(named: "8"),
        UIImage(named: "9"),
        UIImage(named: "10"),
//        UIImage(named: "11"),
//        UIImage(named: "12"),
//        UIImage(named: "13"),
//        UIImage(named: "14"),
//        UIImage(named: "15"),
//        UIImage(named: "16"),
//        UIImage(named: "18"),
//        UIImage(named: "19"),
//        UIImage(named: "20"),
//        UIImage(named: "21"),
//        UIImage(named: "22"),
//        UIImage(named: "23"),
//        UIImage(named: "24")
    ]
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        Homecollectionview.delegate = self
        Homecollectionview.dataSource = self
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

extension HomeTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        imageArr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HOMECollectionViewCell", for: indexPath) as! HOMECollectionViewCell
        cell.productimage.image = imageArr[indexPath.row]
        
        return cell
    }
    
    
}
