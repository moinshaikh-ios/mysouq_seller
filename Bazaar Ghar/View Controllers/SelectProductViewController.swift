//
//  SelectProductViewController.swift
//  Bazaar Ghar
//
//  Created by Developer on 12/01/2024.
//

import UIKit

class SelectProductViewController: UIViewController {

    @IBOutlet weak var selectproductlbl: UILabel!
    
    @IBOutlet weak var showcaselbl: UILabel!
    @IBOutlet weak var backbtn: UIButton!
    @IBOutlet weak var selectProductTblV: UITableView!
    @IBOutlet weak var searchTF: UITextField!
    @IBOutlet weak var nextBtn: UIButton!
    @IBOutlet weak var noProductFoundLbl: UILabel!


    var GetProductsData: [ProductResult] = []
    var selectedProductsData: [ProductResult] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        if #available(iOS 10.0, *) {
               selectProductTblV.semanticContentAttribute = .forceLeftToRight
           } else {
               // For earlier iOS versions
               for view in selectProductTblV.subviews {
                   view.semanticContentAttribute = .forceLeftToRight
               }
           }
        searchTF.returnKeyType = .search  // Change return button to "Search"
        searchTF.clearButtonMode = . whileEditing
        searchTF.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)

    }
    @objc func textFieldDidChange(_ textField: UITextField) {
        GetProducts(limit: 20, page: 1, sortBy: "-createdAt", value: textField.text ?? "", name: "productName")
    }
  
    func languagerender(){
        
//        if LanguageManager.language == "ar"{
//            backbtn.setImage(UIImage(systemName: "arrow.right"), for: .normal)
//           }else{
//               backbtn.setImage(UIImage(systemName: "arrow.left"), for: .normal)
//           }
        searchTF.attributedPlaceholder = NSAttributedString(string:"searchproduct".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        selectproductlbl.text = "selectproducts".pLocalized(lang: LanguageManager.language)
        showcaselbl.text = "showcase".pLocalized(lang: LanguageManager.language)
        nextBtn.setTitle("next".pLocalized(lang: LanguageManager.language), for: .normal);
//        UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
//         UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left

    }

    override func viewWillAppear(_ animated: Bool) {
        languagerender()
        selectedProductsData = AppDefault.SelectedProductResultData ?? []
        GetProducts(limit: 20, page: 1, sortBy: "-createdAt", value: searchTF.text ?? "", name: "productName")
    }
    
    private func GetProducts(limit:Int,page:Int,sortBy:String,value:String,name:String){
        APIServices.GetProducts(limit: limit, page: page, sortBy: sortBy, value: value, name: name){[weak self] data in
            switch data{
            case .success(let res):
              print(res)
                self?.GetProductsData = []
                
                for i in res.results ?? [] {
                    if i.active == true {
                        self?.GetProductsData.append(i)
                    }
                }
                
                if res.results?.count ?? 0 > 0 {
                    self?.noProductFoundLbl.isHidden = true
                }else {
                    self?.noProductFoundLbl.isHidden = false
                }
                self?.selectProductTblV.reloadData()

            case .failure(let error):
                print(error)
                self?.view.makeToast(error)
            }
        }
    }
    
    
    
    @IBAction func nextBtnTapped(_ sender: UIButton) {
        if AppDefault.SelectedProductResultData?.count ?? 0 > 0 {
            NotificationCenter.default.post(name: Notification.Name("Productdata"), object: nil, userInfo: ["data" : AppDefault.SelectedProductResultData ?? [] ])
            navigationController?.popViewController(animated: false)
        }else {
            Utility().warningToast(message:"Please Select Product")
        }

    }
    
    @IBAction func searchBtn(_ sender: Any) {
        GetProducts(limit: 20, page: 1, sortBy: "-createdAt", value: searchTF.text ?? "", name: "productName")
    }
    
    @IBAction func backBtnTapped(_ sender: UIButton) {
//        AppDefault.SelectedProductResultData = []
        self.popViewController(sender)
    }
    

}


extension SelectProductViewController : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return GetProductsData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SelectProductsTableViewCell", for: indexPath) as! SelectProductsTableViewCell
        let data = GetProductsData[indexPath.row]
        cell.productimage.pLoadImage(url: data.mainImage ?? "")
        cell.productname.text = data.productName
        cell.productDiscription.text = data.description
//        cell.checkBtn.setImage(UIImage(systemName: "square"), for: .normal)
        if data.onSale == true {
            cell.productPrice.text = "SAR \(data.salePrice ?? 0)" // Utility().convertAmountInComma("\(data.salePrice ?? 0)")
            cell.productPrice.textColor = .red
        }else {
            cell.productPrice.text = "SAR \(data.price ?? 0)"  //Utility().convertAmountInComma("\(data.price ?? 0)")
            cell.productPrice.textColor = .black
        }
        cell.checkBtn.mk_addTapHandler { (btn) in
             print("You can use here also directly : \(indexPath.row)")
             self.addBtnTapped(btn: btn, indexPath: indexPath)
        }
        if let selectedProduct = AppDefault.SelectedProductResultData?.first(where: { $0.id == data.id }) {
              cell.checkBtn.setImage(UIImage(systemName: "checkmark.square.fill"), for: .normal)
          } else {
              cell.checkBtn.setImage(UIImage(systemName: "square"), for: .normal)
          }
        return cell
    }
    
    func addBtnTapped(btn:UIButton, indexPath:IndexPath) {
        let data = GetProductsData[indexPath.row]
     

        guard let cell = selectProductTblV.cellForRow(at: indexPath) as? SelectProductsTableViewCell
             else{
               return
             }
        if cell.checkBtn.imageView?.image == UIImage(systemName: "square") {
            cell.checkBtn.setImage(UIImage(systemName: "checkmark.square.fill"), for: .normal)
            selectedProductsData.append(data)
            AppDefault.SelectedProductResultData = selectedProductsData
        }else  {
            cell.checkBtn.setImage(UIImage(systemName: "square"), for: .normal)
            if let indexToRemove = selectedProductsData.firstIndex(where: { $0.productName == data.productName }) {
                // Pick the product at the specified index
                let selectedProduct = selectedProductsData[indexToRemove]

                // Remove the product from the array
                selectedProductsData.remove(at: indexToRemove)
                AppDefault.SelectedProductResultData = selectedProductsData
            } else {
                print("Product with name '\(data.productName)' not found")
            }
        }
        
    }
    
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let data = GetProductsData[indexPath.row]
     

        guard let cell = selectProductTblV.cellForRow(at: indexPath) as? SelectProductsTableViewCell
             else{
               return
             }
        if cell.checkBtn.imageView?.image == UIImage(systemName: "square") {
            cell.checkBtn.setImage(UIImage(systemName: "checkmark.square.fill"), for: .normal)
            selectedProductsData.append(data)
            AppDefault.SelectedProductResultData = selectedProductsData
        }else  {
            cell.checkBtn.setImage(UIImage(systemName: "square"), for: .normal)
            if let indexToRemove = selectedProductsData.firstIndex(where: { $0.productName == data.productName }) {
                // Pick the product at the specified index
                let selectedProduct = selectedProductsData[indexToRemove]

                // Remove the product from the array
                selectedProductsData.remove(at: indexToRemove)
                AppDefault.SelectedProductResultData = selectedProductsData
            } else {
                print("Product with name '\(data.productName)' not found")
            }
        }
   }

    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 110 
    }
    
}


extension SelectProductViewController: UITextFieldDelegate {
    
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
