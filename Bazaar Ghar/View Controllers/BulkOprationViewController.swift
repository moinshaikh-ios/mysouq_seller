//
//  BulkOprationViewController.swift
//  Bazaar Ghar
//
//  Created by Developer on 04/01/2024.
//

import UIKit

class BulkOprationViewController: UIViewController {

    @IBOutlet weak var operatiolbl: UIButton!
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var product_collectionview: UICollectionView!
    @IBOutlet weak var operationBtn: UIButton!

    var GetProductsData: [ProductResult] = []
    
    var img: UIImage?
    var index: Int?
    var productIds = [String]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.navigationBar.isHidden = true
        product_collectionview.dataSource = self
        product_collectionview.delegate = self  
    }
    
    override func viewWillAppear(_ animated: Bool) {
        languagerender()
        GetProducts(limit: 20, page: 1, sortBy: "asc", value: "", name: "productName")
        NotificationCenter.default.addObserver(self, selector: #selector(languageDidChange), name: NSLocale.currentLocaleDidChangeNotification, object: nil)
             
             // Set initial layout direction
             updateLayoutDirection()
         }
         
         deinit {
             NotificationCenter.default.removeObserver(self)
         }
         
         @objc func languageDidChange() {
             updateLayoutDirection()
         }
         
         func updateLayoutDirection() {
             let isRightToLeft = UIApplication.shared.userInterfaceLayoutDirection == .rightToLeft
             
             if isRightToLeft {
                 product_collectionview.semanticContentAttribute = .forceRightToLeft
             } else {
                 product_collectionview.semanticContentAttribute = .forceLeftToRight
             }
             
             // Invalidate layout to apply changes
             product_collectionview.collectionViewLayout.invalidateLayout()
         }
    func languagerender(){
        livelbl.text = "live".pLocalized(lang: LanguageManager.language)

        operationBtn.setTitle("operation".pLocalized(lang: LanguageManager.language), for: .normal)
        
    }
    private func GetProducts(limit:Int,page:Int,sortBy:String,value:String,name:String){
        APIServices.GetProducts(limit: limit, page: page, sortBy: sortBy, value: value, name: name){[weak self] data in
            switch data{
            case .success(let res):
              print(res)
                self?.GetProductsData = res.results ?? []
                self?.product_collectionview.reloadData()

            case .failure(let error):
                print(error)
                self?.view.makeToast(error)
            }
        }
    }

    @IBAction func operationBtnTapped(_ sender: UIButton) {
        let data = GetProductsData[sender.tag]
        let vc = Operations_VC.getVC(.main)
        vc.productIds  = productIds
      self.navigationController?.pushViewController(vc, animated: true)
    }
    
    

    
}


extension BulkOprationViewController:UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return GetProductsData.count
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        let data = GetProductsData[indexPath.row]
     
        
        guard let cell = collectionView.cellForItem(at: indexPath)  as? product_Cell
                
             else{
               return
             }

        if cell.deletebtn.imageView?.image == UIImage(named: "circle_") {
            cell.deletebtn.imageView?.image = UIImage(named: "circle_fill")
            self.productIds.append(data.id ?? "")
        }else  {
            cell.deletebtn.imageView?.image = UIImage(named: "circle_")
            productIds = productIds.filter { $0 != data.id }
        }
        
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "product_Cell", for: indexPath) as! product_Cell
        let data = GetProductsData[indexPath.row]
        cell.productimage.pLoadImage(url: data.mainImage ?? "")
        if index == indexPath.row {
            cell.productimage.pLoadImage(url: data.mainImage ?? "")
        }
        cell.quantityQTYlbl.text = "qty".pLocalized(lang: LanguageManager.language)
        cell.productname.text = data.productName
        cell.quantityQTY.text = "\(data.quantity ?? 0)"
        cell.productPrice.text = "SAR " + ("\(data.regularPrice ?? 0)")
        cell.deletebtn.imageView?.image = UIImage(named: "circle_")
        cell.deletebtn.tag = indexPath.row
        self.operationBtn.tag = indexPath.row
        cell.deletebtn.addTarget(self, action: #selector(deleteBtnTapped(sender:)), for: .touchUpInside)
//        cell.editbtn.tag = indexPath.row
        if data.active == true {
            cell.activelbl.text = "Ative"
            cell.activeview.backgroundColor = UIColor(hex: "#7AC141")
        } else{
            cell.activelbl.text = "InActive"
            cell.activeview.backgroundColor = UIColor(hex: "#FF8319")

        }
//        cell.editbtn.addTarget(self, action: #selector(editbtn(sender:)), for: .touchUpInside)
        if data.onSale == true {
            cell.discountPrice.isHidden = false
            cell.discountPrice.text = "SAR " + ("\(data.salePrice ?? 0)")
            cell.productPriceLine.isHidden = false
            cell.productPrice.textColor = UIColor.black

        }else {
            cell.discountPrice.isHidden = true
            cell.productPriceLine.isHidden = true
            cell.productPrice.textColor = UIColor.black

         }

        return cell
    }
    
    @objc func deleteBtnTapped(sender: UIButton){
        product_collectionview.reloadData()
    }
    
    @objc func editbtn(sender: UIButton){
//        let data = GetProductsData[sender.tag]
//        
//          let vc = EditProductViewController.getVC(.main)
//        vc.isEdit = true
//        vc.productname = data.productName
//        vc.weighttxt = "\(data.weight ?? 0)"
//        vc.descriptiontext = data.description
//        vc.sku = data.sku
//        vc.pricetxt = "\(data.price ?? 0)"
//        vc.index = sender.tag
//        vc.productID = data.id
//          self.navigationController?.pushViewController(vc, animated: true)
//        deleteProduct(id: data.id ?? "")
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
       
        return CGSize(width: collectionView.frame.width/2.05, height: 255)
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
}
