//
//  Addproduct_VC.swift
//  JobTask
//
//  Created by Umair ALi on 01/12/2023.
//
import UIKit
import Alamofire
import Photos
import DropDown


class Addproduct_VC: UIViewController ,UIImagePickerControllerDelegate, UINavigationControllerDelegate,UITextFieldDelegate{
    @IBOutlet weak var pricingTblviewHeight: NSLayoutConstraint!
    @IBOutlet weak var pricingTableView: UITableView!
    @IBOutlet weak var galleryimglbl: UILabel!
    @IBOutlet weak var mainimglbl: UILabel!
    @IBOutlet weak var productvideolbl: UILabel!
    @IBOutlet weak var productimglbl: UILabel!
    @IBOutlet weak var continuebtnvaiartion: UIButton!
    @IBOutlet weak var variationlbl: UILabel!
    @IBOutlet weak var continuebtnspecification: UIButton!
    @IBOutlet weak var salepricelbl: UILabel!
    @IBOutlet weak var quantitylbl: UILabel!
    @IBOutlet weak var enablesalepricelbl: UILabel!
    @IBOutlet weak var productcategorylbl: UILabel!
    @IBOutlet weak var subcategorylbl: UILabel!
    @IBOutlet weak var rootcategorylbl: UILabel!
    @IBOutlet weak var specificationlbl: UILabel!
    @IBOutlet weak var weightlbl: UILabel!
    @IBOutlet weak var pricelbl: UILabel!
    @IBOutlet weak var inactivelbl: UILabel!
    @IBOutlet weak var activelbl: UILabel!
    @IBOutlet weak var skulbl: UILabel!
    @IBOutlet weak var descriptionlbl: UILabel!
    @IBOutlet weak var continuebtnbasic: UIButton!
    @IBOutlet weak var titlelbl: UILabel!
    @IBOutlet weak var basicproductnfolbl: UILabel!
    @IBOutlet weak var addnewproductlbl: UILabel!
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var backbtn: UIButton!
    @IBOutlet weak var PricingSummaryview: UIView!
    @IBOutlet weak var variantsview: UIView!
    @IBOutlet weak var descriptionView: UIView!
    @IBOutlet weak var specificationView: UIView!
    @IBOutlet weak var salePriceView: UIView!

    @IBOutlet weak var titleTF: UITextField!
    @IBOutlet weak var scrollHeight: NSLayoutConstraint!
    @IBOutlet weak var activeBtn: UIButton!
    @IBOutlet weak var inActiveBtn: UIButton!

    @IBOutlet weak var skuTF: UITextField!
    @IBOutlet weak var descriptionTV: UITextView!
    
    @IBOutlet weak var weightTF: UITextField!
    @IBOutlet weak var priceTF: UITextField!
    
    @IBOutlet weak var rootCatBtn: UIButton!
    @IBOutlet weak var subCatBtn: UIButton!
    @IBOutlet weak var productCatBtn: UIButton!
    @IBOutlet weak var rootCatLbl: UILabel!
    @IBOutlet weak var subCatLbl: UILabel!
    @IBOutlet weak var productCatLbl: UILabel!
    
    @IBOutlet weak var varientSelectBtn: UIButton!
    @IBOutlet weak var varientSelectLbl: UILabel!

    @IBOutlet weak var vareintTblV: UITableView!

    @IBOutlet weak var productimageViewHeight: NSLayoutConstraint!
    @IBOutlet weak var variantViewHeight: NSLayoutConstraint!

    @IBOutlet weak var switchbtn: UISwitch!
    @IBOutlet weak var productImageView: UIView!
    @IBOutlet weak var productTitleContinueBtn: UIButton!
    @IBOutlet weak var quantityTF: UITextField!
    @IBOutlet weak var salePriceTF: UITextField!
    @IBOutlet weak var mainImage: UIImageView!
    @IBOutlet weak var galaryImage: UIImageView!
    @IBOutlet weak var galaryImagecollectionView: UICollectionView!
    @IBOutlet weak var saveBtn: UIButton!

    @IBOutlet weak var onSaleSwitch: UISwitch!{
        didSet{
            onSaleSwitch.onTintColor = UIColor(named: "primaryColor")
            onSaleSwitch.tintColor = .systemBackground
            onSaleSwitch.subviews[0].subviews[0].backgroundColor = .systemBackground
        }
    }
    @IBOutlet weak var Selectorigin_btn: UIButton!
    @IBOutlet weak var productorigin_lbl: UILabel!
    @IBOutlet weak var Selectsalesregion_btn: UIButton!
    @IBOutlet weak var salesregion_lbl: UILabel!
    @IBOutlet weak var salesprice_total: UILabel!
    @IBOutlet weak var salesgrandtotal_lbl: UILabel!
    @IBOutlet weak var price_total: UILabel!
    @IBOutlet weak var pricegrandtotal_lbl: UILabel!
    
     let dropDown = DropDown() // DropDown instance
     let dropDown2 = DropDown() // DropDown instance

    
    var rootCatdata = [String]()
    var subCatdata = [String]()
    var productCatdata = [String]()
    var vareintSelectData = ["color", "size","storage", "ram"]

    var rootCatmenu: [UIMenuElement] = []
    var subCatmenu: [UIMenuElement] = []
    var productCatmenu: [UIMenuElement] = []
    var varientSelectMenu: [UIMenuElement] = []
    
    var selectedVareintData = [String]()

    var rootIndex = Int()
    var subIndex = Int()
    var productIndex = Int()
    var category: [Resultsss]?
    var pricingData: [PricingResponse]?

    var productID = String()
    var isActive = String()
    var onSale = String()
    var categoryId = String()
    var attributes : [Attribute] = []
    var isimage = String()
    var grandtotal = String()
    var selectedImages: [UIImage] = []
    var values = [String]()
    private let origin = ["Pak", "KSA", "China"]
    private let region = ["Pak", "KSA", "China","All"]
    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    
    

    override func viewDidLoad() {
        super.viewDidLoad()
        saveBtn.isHidden = true
        mySwitch.addTarget(self, action: #selector(switchChangedlive(_:)), for: .valueChanged)
        onSaleSwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)
        titleTF.delegate = self
        priceTF.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        salePriceTF.addTarget(self, action: #selector(textFieldDidChange1(_:)), for: .editingChanged)
        Selectorigin_btn.addTarget(self, action: #selector(selectorigin), for: .touchUpInside)
        Selectsalesregion_btn.addTarget(self, action: #selector(selectregion), for: .touchUpInside)
        
        setupDropDown()
        setupDropDown2()
        
    }
    @objc func textFieldDidChange(_ textField: UITextField) {
        if let text = textField.text {
            print("Text changed to: \(text)")
          var gp = getGrandTotal(price: text)
            self.price_total.text = "\(gp)"
            // Handle the change as needed
        }
    }
    @objc func textFieldDidChange1(_ textField: UITextField) {
        if let text = textField.text {
            print("Text changed to: \(text)")
          var gp = getGrandTotal(price: text)
            self.salesprice_total.text = "\(gp)"
            
            // Handle the change as needed
        }
    }
    func getPercentage(of value: Double, from total: Double) -> String {
        guard total != 0 else { return "Total cannot be zero" }
        let percentage = (value / total) * 100
        return String(format: "%.2f%%", percentage)
    }

    @objc func selectorigin() {
        dropDown2.show() // Show the dropdown

      }
    @objc func selectregion() {
        dropDown.show() // Show the dropdown
     }
    func getGrandTotal(price: String) -> Double {
        // Ensure the input price is valid
        guard !price.isEmpty, let mPrice = Double(price) else {
            return 0.0
        }
        
        var currentPrice = mPrice
        
        // Iterate over pricingData to calculate the total
        for tax in pricingData ?? [] {
            if tax.key.lowercased().contains("vat") {
                // Calculate premium
                let premiumPercentage = pricingData?.first { $0.key.lowercased().contains("premium") }?.getTaxValue() ?? 0.0
                let premium = mPrice * (premiumPercentage / 100)
                
                // Calculate VAT
                let vatValue = tax.getTaxValue() ?? 0.0
                let vatAmount = (mPrice + premium) * vatValue / (100 - vatValue)
                
                // Add VAT to the current price
                currentPrice += vatAmount
            } else if tax.unit.lowercased() == "percentage" {
                // Calculate percentage-based tax
                let percentageValue = tax.getTaxValue() ?? 0.0
                let percentageAmount = mPrice * (percentageValue / 100)
                
                // Add percentage-based tax to the current price
                currentPrice += percentageAmount
            } else {
                // Add fixed amount tax
                currentPrice += tax.getTaxValue() ?? 0.0
            }
        }
        
        // Round to two decimal places
        return round(currentPrice * 100) / 100.0
    }

    private func setupDropDown() {
        dropDown.anchorView = Selectsalesregion_btn // Attach DropDown to button
        dropDown.dataSource = ["KSA","PAK","CHINA"] // Dropdown options
        
        dropDown.selectionAction = { [weak self] (index: Int, item: String) in
            self?.salesregion_lbl.text = item
        }
      }
    private func setupDropDown2() {
        dropDown2.anchorView = Selectorigin_btn // Attach DropDown to button
        dropDown2.dataSource = ["KSA","PAK","CHINA"] // Dropdown options
        
        dropDown2.selectionAction = { [weak self] (index: Int, item: String) in
            // api call
            self?.productorigin_lbl.text = item
            self?.pricingApiCall(origin: item.lowercased(),sellerId: AppDefault.currentUser?.sellerDetail?.id ?? "")
            
        }
      }
      
   

    func LanguageRender(){
//        if LanguageManager.language == "ar"{
//            backbtn.setImage(UIImage(systemName: "arrow.right"), for: .normal)
//           }else{
//               backbtn.setImage(UIImage(systemName: "arrow.left"), for: .normal)
//           }
        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
        basicproductnfolbl.text = "basicproductinformation".pLocalized(lang: LanguageManager.language)
        titlelbl.text = "ptitle".pLocalized(lang: LanguageManager.language)

        addnewproductlbl.text = "addnewproduct".pLocalized(lang: LanguageManager.language)
        titleTF.attributedPlaceholder = NSAttributedString(string:"addproducttitle".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        continuebtnbasic.setTitle("continue".pLocalized(lang: LanguageManager.language), for: .normal);
        descriptionlbl.text = "description".pLocalized(lang: LanguageManager.language)
//                descriptionTV.text = "insertproductdescription".pLocalized(lang: LanguageManager.language)
        skulbl.text = "sku".pLocalized(lang: LanguageManager.language)
        skuTF.attributedPlaceholder = NSAttributedString(string:"providesku".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        activelbl.text = "active".pLocalized(lang: LanguageManager.language)
        inactivelbl.text = "inactive".pLocalized(lang: LanguageManager.language)
        pricelbl.text = "price".pLocalized(lang: LanguageManager.language)
        weightlbl.text = "pWeight".pLocalized(lang: LanguageManager.language)
        specificationlbl.text = "specification".pLocalized(lang: LanguageManager.language)
        rootcategorylbl.text = "rootcategory".pLocalized(lang: LanguageManager.language)
        subcategorylbl.text = "subcategory".pLocalized(lang: LanguageManager.language)
        productcategorylbl.text = "productcategory".pLocalized(lang: LanguageManager.language)
        enablesalepricelbl.text = "enableprice".pLocalized(lang: LanguageManager.language)
        quantitylbl.text = "quantity".pLocalized(lang: LanguageManager.language)
        salepricelbl.text = "saleprice".pLocalized(lang: LanguageManager.language)

        continuebtnspecification.setTitle("continue".pLocalized(lang: LanguageManager.language), for: .normal);
        variationlbl.text = "variations".pLocalized(lang: LanguageManager.language)

        continuebtnvaiartion.setTitle("continue".pLocalized(lang: LanguageManager.language), for: .normal);
        productimglbl.text = "productimage".pLocalized(lang: LanguageManager.language)
//        productvideolbl.text = "productimage".pLocalized(lang: LanguageManager.language)

        mainimglbl.text = "mainimage".pLocalized(lang: LanguageManager.language)
        galleryimglbl.text = "galleryimage".pLocalized(lang: LanguageManager.language)
        saveBtn.setTitle("save".pLocalized(lang: LanguageManager.language), for: .normal);

   
    
           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left


    }
    
    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
        salePriceView.isHidden = true
        onSaleSwitch.isOn = false
        isActive = "true"
        scrollHeight.constant = 320
//        productTitleContinueBtn.isHidden = false
        descriptionView.isHidden = true
        PricingSummaryview.isHidden = true

        specificationView.isHidden = true
        variantsview.isHidden = true
        productImageView.isHidden = true
        
        activeBtn.setImage(UIImage(named: "circle_"), for: .normal)
        inActiveBtn.setImage(UIImage(named: "circle_"), for: .normal)
        categoriesApi(isbackground: false)
        VarientbtnMenuList()
updateSwitchAppearance()
        
        // Add target to handle value change event
    }
    func updateSwitchAppearance() {
          if mySwitch.isOn {
              // When the switch is on, set the background color to blue
              mySwitch.onTintColor = UIColor.blue
          } else {
              // When the switch is off, set the background color to white
              mySwitch.onTintColor = UIColor.white
          }
      }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            let currentText = titleTF.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 60  // Allow changes only if new length <= 16
        }
    
    @IBAction func switchChangedlive(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }
    
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               onSale = "true"
               salePriceView.isHidden = false
               mySwitch.onTintColor = UIColor.blue
               salesprice_total.isHidden = false
               salesgrandtotal_lbl.isHidden = false

           }else {
               onSale = "false"
               salePriceView.isHidden = true
               mySwitch.onTintColor = UIColor.white
               salesprice_total.isHidden = true
               salesgrandtotal_lbl.isHidden = true
               
           }
       }
    
    
    private func categoriesApi(isbackground:Bool) {
        APIServices.getAllCategories(isbackground:isbackground,completion: {[weak self] data in
            switch data{
            case .success(let res):
                self?.rootCatdata.removeAll()
                self?.rootCatmenu.removeAll()

                self?.category = res
                for i in self?.category ?? [] {
                    self?.rootCatdata.append(i.name ?? "")
                }
                
                self?.btnMenuList1()
                
            case .failure(let error):
                print(error)
                self?.view.makeToast(error)
            }
        })
    }
    private func pricingApiCall(origin:String,sellerId:String) {
        APIServices.pricingApi(origin: origin,sellerId: sellerId,completion: {[weak self] data in
            switch data{
            case .success(let res):
                print(res)
                
                self?.pricingData = res
                self?.pricingTableView.reloadData()
                self?.pricingTblviewHeight.constant = CGFloat(res.count * 50)
            case .failure(let error):
                print(error)
                self?.view.makeToast(error)
            }
        })
    }
    
    func VarientbtnMenuList() {
        
        let varientSelectBtnAction: (UIAction) -> Void = { [weak self] action in
            guard let self = self else { return }
            self.vareintSelectData.removeAll()
            if let selectedIndex = self.varientSelectMenu.firstIndex(where: { $0.title == action.title }) {
                // Do something with the selected index, for example, print it
                print("Selected Index: \(selectedIndex)")
                for i in selectedVareintData {
                    if i == action.title {
                        self.view.makeToast("Already Added \(action.title)")
                        return
                    }
                }
             
                    selectedVareintData.append(action.title)
                    // Update the label text
                    self.varientSelectLbl.text = action.title
                    
                    vareintTblV.isHidden = false
                variantViewHeight.constant = 150 + CGFloat(selectedVareintData.count * 150) // 120
                    scrollHeight.constant = scrollHeight.constant + variantViewHeight.constant   // 1400
                    vareintTblV.reloadData()

            }
        }

        for fruit in vareintSelectData{
            varientSelectMenu.append(UIAction(title: fruit , handler: varientSelectBtnAction))
        }

        varientSelectBtn.menu = UIMenu(options: .displayInline, children: varientSelectMenu)
    }
    
    
    func btnMenuList1 () {
        
        let rootCatBtnAction: (UIAction) -> Void = { [weak self] action in
            guard let self = self else { return }
            self.subCatdata.removeAll()
            self.subCatmenu.removeAll()
            if let selectedIndex = self.rootCatmenu.firstIndex(where: { $0.title == action.title }) {
                // Do something with the selected index, for example, print it
                print("Selected Index: \(selectedIndex)")
                rootIndex = selectedIndex
//                self.subCatLbl.text = self.category?[self.rootIndex].subCategories?.first?.name
                self.subCatLbl.text = "Select Sub Category"
                for i in self.category?[self.rootIndex].subCategories ?? []{
                    self.subCatdata.append(i.name ?? "")
                }
                // Update the label text
                self.rootCatLbl.text = action.title
            }

            self.btnMenuList2()
        }

        for fruit in rootCatdata{
            rootCatmenu.append(UIAction(title: fruit , handler: rootCatBtnAction))
        }

        rootCatBtn.menu = UIMenu(options: .displayInline, children: rootCatmenu)
        
        
    }
    
    
    func btnMenuList2 () {
        
        //////////////////////////
        let subCatBtnAction: (UIAction) -> Void = { [weak self] action in
            guard let self = self else { return }
            self.productCatmenu.removeAll()
            self.productCatdata.removeAll()
            if let selectedIndex = self.subCatmenu.firstIndex(where: { $0.title == action.title }) {
                // Do something with the selected index, for example, print it
                print("Selected Index: \(selectedIndex)")
                subIndex = selectedIndex
//                self.productCatLbl.text = self.category?[self.rootIndex].subCategories?[subIndex].subCategories?.first?.name
                self.productCatLbl.text = "Select Product Category"

                for i in self.category?[self.rootIndex].subCategories?[subIndex].subCategories ?? []{
                    self.productCatdata.append(i.name ?? "")
                }
                // Update the label text
                self.subCatLbl.text = action.title
            }
            self.btnMenuList3()

        }
        for fruit in subCatdata {
            subCatmenu.append(UIAction(title: fruit, handler: subCatBtnAction))
        }

        subCatBtn.menu = UIMenu(options: .displayInline, children: subCatmenu)
        
    }
    
    func btnMenuList3 () {
        ///////////////
         let productCatBtnAction: (UIAction) -> Void = { [weak self] action in
             guard let self = self else { return }
             
             if let selectedIndex = self.productCatmenu.firstIndex(where: { $0.title == action.title }) {
                 // Do something with the selected index, for example, print it
                 print("Selected Index: \(selectedIndex)")
                 
                 // Update the label text
                 productIndex = selectedIndex
                 self.productCatLbl.text = action.title
                 categoryId = self.category?[self.rootIndex].subCategories?[subIndex].subCategories?[productIndex].id ?? ""
             }
         }

         for fruit in productCatdata {
             productCatmenu.append(UIAction(title: fruit, handler: productCatBtnAction))
         }

         productCatBtn.menu = UIMenu(options: .displayInline, children: productCatmenu)
    }
    
    
    
    @IBAction func titleViewContinueBtn(_ sender: UIButton) {
        self.titleTF.resignFirstResponder()
        if validationOfBasicProductSection() {
            if titleTF.text?.count ?? 0 >= 10 {
                addProduct(productName: titleTF.text ?? "")
            }else {
                view.makeToast("Please Enter Product Title must be equal or greater than 10 characters")
            }
        }
    }
    
    
    private func addProduct(productName:String){
        APIServices.addproduct(productName: productName){[weak self] data in
            switch data{
            case .success(let res):
              print(res)
                self?.productID = res.id ?? ""
                self?.scrollHeight.constant = 1600
                self?.descriptionView.isHidden = false
                self?.PricingSummaryview.isHidden = false

                self?.specificationView.isHidden = false
                self?.continuebtnbasic.isEnabled = false
//                self?.productTitleContinueBtn.isHidden = true
                
               case .failure(let error):
                print(error)
            }
        }
    }
    
    
  @IBAction func activebtnTapped(_ sender: Any) {
        activeBtn.setImage(UIImage(named: "circle_fill"), for: .normal)
        inActiveBtn.setImage(UIImage(named: "circle_"), for: .normal)
      isActive = "true"
    }
    
  @IBAction func InactivebtnTapped(_ sender: Any) {
     activeBtn.setImage(UIImage(named: "circle_"), for: .normal)
     inActiveBtn.setImage(UIImage(named: "circle_fill"), for: .normal)
      isActive = "false"
   }
    
    
    @IBAction func specificationContinueBtn(_ sender: Any) {
        if descriptionValidation() {
            scrollHeight.constant = 1500 + productimageViewHeight.constant
            productImageView.isHidden = false
        }
    }

    @IBAction func productimageContinueBtnClick(_ sender: Any) {
        variantsview.isHidden = false
        scrollHeight.constant = 1700 + productimageViewHeight.constant
        saveBtn.isHidden = false

    }
    
    
    @IBAction func mainImageBtnTapped(_ sender: Any) {
        isimage = "single"
        openGallery()
        
    }
    
    @IBAction func gallaryImagesBtnTapped(_ sender: Any) {
        isimage = "multiple"
        if selectedImages.count == 6 {
            view.makeToast("not allowed more images")
        }else {
            openGallery()
            
        }
        
    }

    
    func uploadimage(){
        self.UPLOD_PickSignature(images: self.mainImage.image!, endpoint: "products", type: "mainImage", typeimg: "mainImage.jpeg", productId: self.productID, name:  "mainImage")
    }
    
    func uploadMultipleImages(images: [UIImage], endpoint: String, type: String, typeimg: String, productId: String, name: String) {
        UIApplication.startActivityIndicator()
        
        var parameters = [String: String]()

        let headers = [
            "Authorization": "Bearer " + AppDefault.accessToken,
            "Content-type": "multipart/form-data",
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Content-Disposition": "form-data"
        ]

        let url = AppConstants.API.baseURL.absoluteString + endpoint + "/" + productId

        Alamofire.upload(
            multipartFormData: { multipartFormData in
                for (index, image) in images.enumerated() {
                    let imgData = image.jpegData(compressionQuality: 0.7)!
                    let fileName = "\(typeimg)_\(index).jpg"
                    multipartFormData.append(imgData, withName: name, fileName: fileName, mimeType: "image/jpeg")
                }

                for (key, value) in parameters {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            },
            usingThreshold: UInt64.init(),
            to: url,
            method: .post,
            headers: headers,
            encodingCompletion: { result in
                switch result {
                case .success(let upload, _, _):
                    upload
                        .validate(statusCode: 200 ..< 500)
                        .response { response in
                            if let error = response.error {
                                UIApplication.stopActivityIndicator()
                                self.view.makeToast(error.localizedDescription)
                            } else {
                                UIApplication.stopActivityIndicator()
                                self.navigationController?.popViewController(animated: false)
                            }
                        }
                case .failure(let encodingError):
                    UIApplication.stopActivityIndicator()
                    print("Error: \(encodingError.localizedDescription)")
                }
            }
        )
    }
    

    func UPLOD_PickSignature(images: UIImage,endpoint: String, type: String, typeimg: String, productId: String, name: String) {
          UIApplication.startActivityIndicator()
            var parameters = [String:String]()

         let headers = [
          "Authorization":"Bearer " + AppDefault.accessToken,
          "Content-type":"multipart/form-data",
         "Content-Type":"application/json","Accept":"application/json",
         "Content-Disposition" :"form-data"
           ]

        var imgData = Data()
        let url =  AppConstants.API.baseURL.absoluteString + endpoint + "/" + productId
        imgData = images.jpegData(compressionQuality: 0.7)!
        Alamofire.upload(multipartFormData: { multipartFormData in
       //Parameter for Upload files
       multipartFormData.append(imgData, withName: name,fileName: typeimg , mimeType: "image/jpeg")
       for (key, value) in parameters
       {
       multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
        }
        }, usingThreshold:UInt64.init(),
      to: url, //URL Here
      method: .post,
       headers: headers, //pass header dictionary here
      encodingCompletion: { (result) in
      switch result {
       case .success(let upload, _, _):
           upload
            .validate(statusCode: 200 ..< 500)
            .response { response in
                if let error = response.error {
                    UIApplication.stopActivityIndicator()
                    self.view.makeToast(error.localizedDescription)
                } else {
                        UIApplication.stopActivityIndicator()
                    self.uploadMultipleImages(images: self.selectedImages, endpoint:  "products", type: "gallery", typeimg: "gallery.jpeg", productId: self.productID, name: "gallery")
//                        self.uploadimage()

                             
                }
        }
      break
      case .failure(let encodingError):
        UIApplication.stopActivityIndicator()

     print("the error is  : \(encodingError.localizedDescription)")
       break
      }
     })
   }
    
    
    @IBAction func productVideoBtnTapped(_ sender: Any) {
    }
    
 
    
    
    @IBAction func saveBtnTapped(_ sender: Any) {
        if  validation(){
            do {
            let jsonData = try JSONEncoder().encode(attributes)
                let decodedAttributes = try JSONDecoder().decode([Attribute].self, from: jsonData)

                updateproductapi(productid: productID, onSale: onSale, productName: titleTF.text ?? "", description: descriptionTV.text ?? "", quantity: Int(quantityTF.text ?? "") ?? 0, active: isActive, weight: Int(weightTF.text ?? "") ?? 0, sku: skuTF.text ?? "", price: priceTF.text ?? "", regularPrice: priceTF.text ?? "", salePrice: salePriceTF.text ?? "", attributes: attributes, category: categoryId, origin: productorigin_lbl.text?.lowercased() ?? "",region: [salesregion_lbl.text?.lowercased() ?? ""])
                
            } catch {
                print("Error converting to JSON: \(error.localizedDescription)")
            }

        }
    }
    
    func validationOfBasicProductSection() -> Bool {
        if let title = titleTF.text, !isValidName(title) {
            self.warningToast(message: "Product Title must be 10  to  60 characters")
            return false
        } else if productorigin_lbl.text == "Select Product Origin" {
            self.warningToast(message: "Please Select Origin")
            return false
        }else if salesregion_lbl.text == "Select Sales Region" {
            self.warningToast(message: "Please Select Region")
            return false
        }
        return true
    }

   
    
        func validation() -> Bool {
            if let title = titleTF.text, !isValidName(title) {
                self.warningToast(message: "Product Title must be 10  to  60 characters")
                return false
            }
            else if priceTF.text == "" {
                view.makeToast("Enter  Price")
                return false
            }
            else if weightTF.text == "" {
                view.makeToast("Enter  weight")
                return false
            }
            else if descriptionTV.text == "" {
                view.makeToast("Enter  description")
                return false
            }else if skuTF.text == "" {
                view.makeToast("Enter  sku")
                return false
            }
            if let salePriceText = salePriceTF.text, !salePriceText.isEmpty,
                 let salePrice = Double(salePriceText),
                 let originalPriceText = priceTF.text,
                 let originalPrice = Double(originalPriceText) {
                  if salePrice > originalPrice {
                      view.makeToast("Sale price must be less than the original price")
                      return false
                  }
              }

            return true
        }
    
    func isValidName(_ name: String) -> Bool {
        return name.count >= 10
    }
    func warningToast(message: String, duration: TimeInterval = 2.0) {
        let padding: CGFloat = 20.0
        let toastLabel = UILabel()
        
        // Set the message, background color, and text properties
        toastLabel.text = message
        toastLabel.backgroundColor = UIColor(red: 254/255, green: 172/255, blue: 9/255, alpha: 1.0) // Custom warning color
        toastLabel.textColor = UIColor.black
        toastLabel.textAlignment = .center
        toastLabel.font = UIFont.systemFont(ofSize: 16.0)
        toastLabel.numberOfLines = 0  // Allows for multiple lines
        toastLabel.layer.cornerRadius = 10
        toastLabel.clipsToBounds = true
        
        // Calculate dynamic height for multi-line message
        let labelWidth = self.view.frame.size.width - 2 * padding
        let labelHeight = message.height(withConstrainedWidth: labelWidth, font: toastLabel.font) + 20
        
        // Set frame with adjusted height
        toastLabel.frame = CGRect(x: padding, y: self.view.frame.size.height - 100, width: labelWidth, height: labelHeight)
        
        // Add the toast to the view
        self.view.addSubview(toastLabel)
        
        // Animate the toast
        UIView.animate(withDuration: duration, delay: 0.5, options: .curveEaseOut, animations: {
            toastLabel.alpha = 0.0
        }) { _ in
            toastLabel.removeFromSuperview()
        }
    }

    private func updateproductapi(productid:String,onSale: String,productName:String,description:String,quantity:Int,active:String,weight:Int,sku:String,price:String,regularPrice:String,salePrice:String, attributes:[Attribute], category:String,origin:String,region:[String]){
        APIServices.updateproduct(productid: productid, onSale: onSale, productName: productName, description: description, quantity: quantity, active: active, weight: weight, sku: sku, price: price, regularPrice: regularPrice, salePrice: salePrice,attributes:attributes,category: category,origin:origin,region: region){[weak self] data in
                switch data{
                case .success(let res):
                          print(res)
                    self?.uploadimage()
//                    let vc = Product_VC.getVC(.main)
//    
//                    vc.img = self?.uploadimage.image
//                    vc.index = self?.index
//    
    
                case .failure(let error):
                    self?.view.makeToast(error)
                }
            }
        }
    
  func descriptionValidation() -> Bool {
      if descriptionTV.text == "" {
          view.makeToast("Please Enter Product Description")
          return false
      }else if skuTF.text == "" {
          view.makeToast("Please Enter Product SKU")
          return false
      } else if priceTF.text == "" {
          view.makeToast("Please Enter Product Price")
          return false
      }else if weightTF.text == "" {
          view.makeToast("Please Enter Product Weight")
          return false
      }else {
          return true
      }
      
      
    }
    
    
        func openGallery() {
              let imagePicker = UIImagePickerController()
              imagePicker.sourceType = .photoLibrary
              imagePicker.delegate = self
              present(imagePicker, animated: true, completion: nil)
          }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let selectedImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            // Do something with the selected image
            // For example, you can set it to an ImageView
            if isimage == "single" {
                mainImage.image = selectedImage

            }else {
                self.selectedImages.append(selectedImage)
                scrollHeight.constant =  1400 + CGFloat(productimageViewHeight.constant + 250)
                galaryImagecollectionView.reloadData()

            }
        }
                
        picker.dismiss(animated: true, completion: nil)
        
    }

}


extension Addproduct_VC : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if(tableView == pricingTableView ){
            return pricingData?.count ?? 0
        }else{
            return selectedVareintData.count
        }
       
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if(tableView == pricingTableView ){
            let cell = tableView.dequeueReusableCell(withIdentifier: "pricingTableViewCell", for: indexPath) as! pricingTableViewCell
            let data = pricingData?[indexPath.row]
            cell.nameLabel.text = data?.label.capitalized
            
           
            if(data?.unit == "amount"){
                cell.valueLabel.text =   "SAR " +  ("\(data?.keyValue ?? "" )")
            }else{
                cell.valueLabel.text =   ("\(data?.keyValue ?? "" )%")
            }
           
        return cell
        }else{
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "VareintTableViewCell", for: indexPath) as! VareintTableViewCell
            let data = selectedVareintData[indexPath.row]
            cell.lbl.text = data
            cell.btn.tag = indexPath.row
            //        cell.btn.addTarget(self, action: #selector(addBtn(_:)), for: .touchUpInside)
            cell.btn.mk_addTapHandler { (btn) in
                print("You can use here also directly : \(indexPath.row)")
                self.addBtnTapped(btn: btn, indexPath: indexPath)
            }
            
            return cell
        }
    }
    func setvalue(value: String) -> String {
        if let underscoreIndex = value.firstIndex(of: "_") {
            // Extract the substring after the underscore
            let valueAfterUnderscore = String(value[value.index(after: underscoreIndex)...])
            print("Value after underscore: \(valueAfterUnderscore)")
            return valueAfterUnderscore
        } else {
            print("No underscore found in the string")
            return value // Return the original string if no underscore is found
        }
    }
    func addBtnTapped(btn:UIButton, indexPath:IndexPath) {
        guard let cell = vareintTblV.cellForRow(at: indexPath) as? VareintTableViewCell
             else{
               return
             }
         let data = selectedVareintData[indexPath.row]

        if cell.TF.text != "" {
            cell.values.append(cell.TF.text ?? "")
            cell.TF.text = ""
            cell.TF.resignFirstResponder()
//            let attri = Attribute(name: data , values: cell.values)
            if let existingIndex = attributes.firstIndex(where: { $0.name == data }) {
                // Update the values if the name already exists
                attributes[existingIndex].values = cell.values // Replace ["new value"] with the actual values you want to set
            } else {
                // Insert a new element if the name does not exist
                let attri = Attribute(name: data , values: cell.values)
                attributes.append(attri)
            }
            cell.varientsCollectionView.reloadData()
            vareintTblV.reloadData()
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if(tableView == pricingTableView ){
            return 50
        }else{
            return 150
        }
    }
    
    
}


extension Addproduct_VC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.selectedImages.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "gallaryImagesCollectionViewCell", for: indexPath) as! gallaryImagesCollectionViewCell
        let data = selectedImages[indexPath.row]
        cell.image.image = data
        cell.crossBtn.tag = indexPath.row
        cell.crossBtn.addTarget(self, action: #selector(crossBtnTap(_:)), for: .touchUpInside)

        return cell
    }
    @objc func crossBtnTap(_ sender: UIButton){
        selectedImages.remove(at: sender.tag)
        galaryImagecollectionView.reloadData()
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width/3.5, height: collectionView.frame.height/2.5)
    }
    
    
}
//
//extension Addproduct_VC: UITextFieldDelegate {
//    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
//        return (textField.text?.count ?? 0) + string.count - range.length <= 10
//    }
//}
