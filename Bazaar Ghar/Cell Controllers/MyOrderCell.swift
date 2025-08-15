//
//  MyOrderCell.swift
//  Bazaar Ghar
//
//  Created by Developer on 19/09/2023.
//

import UIKit

class MyOrderCell: UITableViewCell {
    
    @IBOutlet weak var orderId: UILabel!
    @IBOutlet weak var orderIdlbl: UILabel!

    @IBOutlet weak var orderBtn: UIButton!

    @IBOutlet weak var orderproductcell: UITableView!
    
    @IBOutlet weak var deliverychargeslbl: UILabel!
   
    @IBOutlet weak var orderTotalprice: UILabel!
    
    
    var orderItemsResponse : MyOrderResult?{
        didSet{
            orderproductcell.reloadData()
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        orderproductcell.delegate = self
        orderproductcell.dataSource = self
       
        // Initialization code
    }
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
extension MyOrderCell : UITableViewDataSource,UITableViewDelegate{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return orderItemsResponse?.orderItems?.count ?? 0
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
      let cell = tableView.dequeueReusableCell(withIdentifier: "orderproductcell", for: indexPath) as! orderproductcell
        let data = orderItemsResponse?.orderItems?[indexPath.row].product
        orderBtn.titleLabel?.text = orderItemsResponse?.orderStatus?.name
//        orderBtn.setTitle(orderItemsResponse?.orderStatus?.name, for: .normal)
        cell.productimg.pLoadImage(url: data?.mainImage ?? "")
        cell.productname.text = data?.productName
        cell.productprice.text = ("SAR \(data?.price ?? 0)")
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        var count = 150 * (orderItemsResponse?.count ?? 0)
        return 100
       
    }
  
}



