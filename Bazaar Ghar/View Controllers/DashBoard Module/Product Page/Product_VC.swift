//
//  Product_VC.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 18/10/2023.
//

import UIKit
import Presentr

class Product_VC: UIViewController {
//    @IBOutlet weak var productlbl: UITabBarItem!
    @IBOutlet weak var bulkoperationlbl: UIButton!
    @IBOutlet weak var addnewproductlbl: UIButton!
    @IBOutlet weak var allproductslbl: UILabel!
    @IBOutlet weak var noproductslbl: UILabel!

    @IBOutlet weak var hiddenpopview: UIView!
    @IBOutlet weak var filter_btn: UIButton!
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var product_collectionview: UICollectionView!
    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    
    private var currentPage = 1
    private var isLoading = false
    private var totalPages = 0
    private var products: [ProductResult] = []
    var GetProductsData: [ProductResult] = []
    var iscomehome = Bool()
    var pricingData: [PricingResponse]?

    var img: UIImage?
    var index: Int?
    var selectedId = String()
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.navigationBar.isHidden = true
        product_collectionview.dataSource = self
        product_collectionview.delegate = self
        mySwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)
        NotificationCenter.default.addObserver(self, selector: #selector(languageDidChange), name: NSLocale.currentLocaleDidChangeNotification, object: nil)
//            hiddenpopview.isHidden = true
             // Set initial layout direction
             updateLayoutDirection()
      
        // Do any additional setup after loading the view.
    }
    
    
    override func viewDidAppear(_ animated: Bool) {
    }
 
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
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
     
     
  
    func LanguageRender(){
        searchTF.attributedPlaceholder = NSAttributedString(string:"searchproduct".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
        allproductslbl.text = "allproduct".pLocalized(lang: LanguageManager.language)
//        addnewproductlbl.setTitle("+addnewproduct".pLocalized(lang: LanguageManager.language), for: .normal);
        bulkoperationlbl.setTitle("bulkoperation".pLocalized(lang: LanguageManager.language), for: .normal);
           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left


    }
    
    override func viewDidDisappear(_ animated: Bool) {
        products = []
    }
    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
        mySwitch.isOn = false
        currentPage = 1
        GetProducts(limit: 20, page: currentPage, sortBy: "-createdAt", value: searchTF.text ?? "", name: "productName")
        NotificationCenter.default.addObserver(self, selector: #selector(self.methodOfReceivedNotification(notification:)), name: Notification.Name("Productid"), object: nil)
        if(AppDefault.currentUser?.role == "requestedSeller"){
         
            let vc = Nonactive_Popup.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: Nonactive_Popup.self)) as? Nonactive_Popup else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.3), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                 vc.isComeFrom = "home"
                 vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
        }else {
            if AppDefault.currentUser?.sellerDetail == nil {
                let vc = createStore_popupViewController.getVC(.main)
                guard let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: String(describing: createStore_popupViewController.self)) as? createStore_popupViewController else {return}
                let presenter = Presentr(presentationType: .custom(width: .fluid(percentage: 0.9), height: .fluid(percentage: 0.23), center: .center))
                presenter.roundCorners = true
                presenter.cornerRadius = 10
                vc.isComeFrom = "home"
                vc.nav = navigationController
                UIApplication.pTopViewController().customPresentViewController(presenter, viewController: vc, animated: true)
            }
        }
    }
    
    @objc func methodOfReceivedNotification(notification: Notification) {
       let productName = notification.userInfo?["productName"] as? String
//        let onSale = notification.userInfo?["onSale"] as? Bool
//        let active = notification.userInfo?["active"] as? Bool
//        print(productName ?? "")
      filteredproductapi(sortBy: "-createdAt", productName: productName ?? "", onSale: true, active: false, limit: 20, page: 1)
    }
    
    @IBAction func logoBtnTapped(_ sender: Any) {
        tabBarController?.selectedIndex = 0
    }
    
    @IBAction func productFilteredBtnTapped(_ sender: Any) {
        print("dasdasd")
        let vc = ProductFilterViewController()
        vc.modalPresentationStyle = .overFullScreen
        self.present(vc, animated: true, completion: nil)
        self.present(vc, animated: true, completion: nil)
    }

    
    @IBAction func bulkoperationsbtn(_ sender: Any) {
        let vc = BulkOprationViewController.getVC(.main)
      self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func addnewproduct(_ sender: Any) {
        let vc = Addproduct_VC.getVC(.main)
//        vc.isEdit = false
      self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func GetProducts(limit: Int, page: Int, sortBy: String, value: String, name: String) {
        guard !isLoading else { return } // Prevent duplicate API calls
        isLoading = true

        APIServices.GetProducts(limit: limit, page: page, sortBy: sortBy, value: value, name: name) { [weak self] data in
            guard let self = self else { return }
            self.isLoading = false

            switch data {
            case .success(let res):
                
                self.totalPages = res.totalPages ?? 1 // Update total pages if your API provides this
                let newProducts = res.results ?? []

                if newProducts.isEmpty && self.products.isEmpty {
                    self.noproductslbl.isHidden = false
                    self.filter_btn.isHidden = true
                } else {
                    self.noproductslbl.isHidden = true
                    self.filter_btn.isHidden = true
                }

                self.products.append(contentsOf: newProducts)
                self.product_collectionview.reloadData()

            case .failure(let error):
                print(error)
//                self.view.makeToast(error)
            }
        }
    }
    
    private func filteredproductapi(sortBy: String, productName: String, onSale: Bool, active: Bool, limit: Int, page: Int){
        APIServices.filteredproduct(sortBy: sortBy, productName: productName, onSale: onSale, active: active, limit: limit, page: page){[weak self] data in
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
    
    private func deleteProduct(id:String){
        APIServices.deleteProduct(id: id){[weak self] data in
            switch data{
            case .success(let res):
              print(res)
                self?.products = []
                self?.GetProducts(limit: 20, page: 1, sortBy: "-createdAt", value: self?.searchTF.text ?? "", name: "productName")
//                self?.product_collectionview.reloadData()
//                self?.hiddenpopview.isHidden = true

            case .failure(let error):
                self?.view.makeToast(error)
                print(error)
            }
        }
    }
  
}
extension Product_VC:UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return products.count
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let data = products[indexPath.row]
        let vc = Singleproduct_VC.getVC(.main)
        vc.productId = data.id
        self.navigationController?.pushViewController(vc, animated: true)
    }
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        let frameHeight = scrollView.frame.size.height

        if offsetY > contentHeight - frameHeight - 100 { // Adjust the threshold as needed
            if currentPage < totalPages && !isLoading {
                currentPage += 1
                
                GetProducts(limit: 10, page: currentPage, sortBy: "-createdAt", value: searchTF.text ?? "", name: "productName")
            }
        }
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "product_Cell", for: indexPath) as! product_Cell
        let data = products[indexPath.row]
        cell.productimage.pLoadImage(url: data.mainImage ?? "")
        if index == indexPath.row {
            cell.productimage.pLoadImage(url: data.mainImage ?? "")
        }
        cell.qtylbl.text = "qty".pLocalized(lang: LanguageManager.language)

        cell.productname.text = data.productName
        cell.quantityQTYlbl  .text = "qty".pLocalized(lang: LanguageManager.language)
        cell.quantityQTY.text = "\(data.quantity ?? 0)"
        cell.productPrice.text = "SAR " + "\(data.regularPrice ?? 0)"
        cell.deletebtn.tag = indexPath.row
        cell.deletebtn.addTarget(self, action: #selector(deleteBtnTapped(sender:)), for: .touchUpInside)
//        cell.editbtn.tag = indexPath.row
        if data.active == true {
            cell.activelbl.text = "Active"
            cell.activeview.backgroundColor = UIColor(hex: "#7AC141")
        } else{
            cell.activelbl.text = "Inactive"
            cell.activeview.backgroundColor = UIColor(hex: "#FF8319")
        }
//        cell.editbtn.addTarget(self, action: #selector(editbtn(sender:)), for: .touchUpInside)
        if data.onSale == true {
            cell.discountPrice.isHidden = false
            cell.discountPrice.text = "SAR " +  ("\(data.salePrice ?? 0)")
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
        
        
        appDelegate.ChineseShowCustomerAlertControllerHeight(title: "Are you sure you want to delete this Product?", heading: "Delete Product", note: "", miscid: "self.miscid", btn1Title: "Delete", btn1Callback: {
            let data = self.products[sender.tag]
          self.deleteProduct(id: data.id ?? "")
            
        }, btn2Title: "Cancel") { token, id in
        }
         
//        let data = GetProductsData[sender.tag]
//        selectedId = data.id ?? ""
//        hiddenpopview.isHidden = false
//        deleteProduct(id: data.id ?? "")
        
    }
    @objc func editbtn(sender: UIButton){
//        let data = GetProductsData[sender.tag]
//        
//          let vc = EditProductViewController.getVC(.main)
//           vc.isEdit = true
//           vc.productname = data.productName
//           vc.weighttxt = "\(data.weight ?? 0)"
//           vc.descriptiontext = data.description
//           vc.sku = data.sku
//           vc.pricetxt = "\(data.price ?? 0)"
//           vc.index = sender.tag
//           vc.productID = data.id
//          self.navigationController?.pushViewController(vc, animated: true)
//        deleteProduct(id: data.id ?? "")
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
       
        return CGSize(width: collectionView.frame.width/2.05, height: 255)
    }
 
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 5
    }
}
extension UIColor {
    convenience init(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0

        Scanner(string: hexSanitized).scanHexInt64(&rgb)

        let red = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        let green = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        let blue = CGFloat(rgb & 0x0000FF) / 255.0

        self.init(red: red, green: green, blue: blue, alpha: 1.0)
    }
}







extension Product_VC: UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        // User finished typing (hit return): hide the keyboard.
        textField.resignFirstResponder()
        GetProducts(limit: 20, page: 1, sortBy: "-createdAt", value: searchTF.text ?? "", name: "productName")

        return true
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        textField.resignFirstResponder()
        GetProducts(limit: 20, page: 1, sortBy: "-createdAt", value: searchTF.text ?? "", name: "productName")
       }
}


