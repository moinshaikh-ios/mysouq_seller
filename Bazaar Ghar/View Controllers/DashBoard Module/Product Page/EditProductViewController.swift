//
//  EditProductViewController.swift
//  Bazaar Ghar
//
//  Created by Developer on 16/01/2024.
//

import UIKit
import Alamofire
import DropDown

class EditProductViewController: UIViewController,UIImagePickerControllerDelegate, UINavigationControllerDelegate,UITextViewDelegate {

        @IBOutlet weak var activebtn: UIButton!
        @IBOutlet weak var inactivebtn: UIButton!
        @IBOutlet weak var addtitle: UITextField!
    @IBOutlet weak var pricingTableView: UITableView!

    
        @IBOutlet weak var price: UITextField!
     
    @IBOutlet weak var basicproductviewheight: NSLayoutConstraint!
   
    @IBOutlet weak var textviewheight: NSLayoutConstraint!
    @IBOutlet weak var dicription: UITextView!
    //    @IBOutlet weak var description: UITextField!
        @IBOutlet weak var weight: UITextField!
        @IBOutlet weak var basicinfolbl: UILabel!
        @IBOutlet weak var weightlbl: UILabel!
        @IBOutlet weak var titlelbl: UILabel!
        @IBOutlet weak var titlenametxt: UITextField!
        @IBOutlet weak var descriptionlbl: UILabel!
        @IBOutlet weak var skulbl: UILabel!
        @IBOutlet weak var activelbl: UILabel!
        @IBOutlet weak var inactivelbl: UILabel!
        @IBOutlet weak var pricelbl: UILabel!
        @IBOutlet weak var productimagelbl: UILabel!
        @IBOutlet weak var addnewproductlbl: UILabel!
        @IBOutlet weak var mainimagelbl: UILabel!
        @IBOutlet weak var productvideolbl: UILabel!
        @IBOutlet weak var galleryimagelbl: UILabel!
        @IBOutlet weak var savebtnlbl: UIButton!
        @IBOutlet weak var basicproductinfoview: UIView!
        @IBOutlet weak var specificationview: UIView!
    @IBOutlet weak var salePriceView: UIView!

        @IBOutlet weak var variationview: UIView!
        @IBOutlet weak var productimageview: UIView!
        @IBOutlet weak var mainview: UIView!
        @IBOutlet weak var mainviewheight: NSLayoutConstraint!
       @IBOutlet weak var rootCatBtn: UIButton!
       @IBOutlet weak var subCatBtn: UIButton!
       @IBOutlet weak var productCatBtn: UIButton!
       @IBOutlet weak var rootCatLbl: UILabel!
       @IBOutlet weak var subCatLbl: UILabel!
       @IBOutlet weak var productCatLbl: UILabel!
    @IBOutlet weak var varientSelectBtn: UIButton!
    @IBOutlet weak var varientSelectLbl: UILabel!
    @IBOutlet weak var vareintTblV: UITableView!
    @IBOutlet weak var vareintsViewHeight: NSLayoutConstraint!
    @IBOutlet weak var mainImage: UIImageView!
    @IBOutlet weak var galaryImage: UIImageView!
    @IBOutlet weak var galaryImagecollectionView: UICollectionView!
    @IBOutlet weak var quantityTF: UITextField!
    @IBOutlet weak var skuTF: UITextField!
    @IBOutlet weak var salePriceTF: UITextField!
    @IBOutlet weak var onsaleswitch: UISwitch!{
        didSet{
            onsaleswitch.onTintColor = .white
            onsaleswitch.tintColor = .white
            onsaleswitch.subviews[0].subviews[0].backgroundColor = .white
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
    let dropDown2 = DropDown() // DropDown instance==

    var regiondata :String?
    var textfeildPrice  = false
    
    var productname : String?
    var weighttxt : String?
    var descriptiontext : String?
    var sku : String?
    var pricetxt : String?

var rootCatdata = [String]()
var subCatdata = [String]()
var productCatdata = [String]()
var vareintSelectData = ["select", "color", "size","storage", "ram"]

var rootCatmenu: [UIMenuElement] = []
var subCatmenu: [UIMenuElement] = []
var productCatmenu: [UIMenuElement] = []
var varientSelectMenu: [UIMenuElement] = []

var selectedVareintData = [String]()

var rootIndex = Int()
var subIndex = Int()
var productIndex = Int()
var category: [Resultsss]?
var singelProductResponse: ProductResult?
    var pricingData: [PricingResponse]?


    var productID = String()
    var onSale : String?
        var isEdit: Bool?
    var isactive: String? {
        didSet {
            if isactive == "true" {
                activebtn.setImage(UIImage(named: "circle_fill"), for: .normal)
                inactivebtn.setImage(UIImage(named: "circle_"), for: .normal)
            }else {
                activebtn.setImage(UIImage(named: "circle_"), for: .normal)
                inactivebtn.setImage(UIImage(named: "circle_fill"), for: .normal)
            }
        }
    }
        var index : Int?
        var cities = [String]()
        var filteredData: [String]?
    var categoryId = String()

    var attributes : [Attribute] = []
    var values = [String]()

    var lineCount: Int = 0 {
        didSet {
            basicproductviewheight.constant = basicproductviewheight.constant + 5
        }
    }
    var isimage = String()

    var selectedImages: [UIImage] = []
   var imageCount = Int()
    
    
        override func viewDidLoad() {
            super.viewDidLoad()
//            addtitle.text = productname
//            weight.text = weighttxt
//            dicription.text = descriptiontext
//            skuTF.text = sku
//            price.text = pricetxt
            
            cities = ["Karachi", "Lahore", "Islamabad", "Rawalpindi", "Faisalabad", "Multan", "Peshawar", "Quetta", "Sialkot", "Gujranwala", "Abbottabad", "Bahawalpur", "Sargodha", "Sukkur", "Larkana", "Sheikhupura", "Jhang", "Rahim Yar Khan", "Mardan", "Kasur"]
            categoriesApi(isbackground: false)
            dicription.delegate = self
            rootCatLbl.text = singelProductResponse?.categories?.lvl0
            Selectorigin_btn.addTarget(self, action: #selector(selectorigin), for: .touchUpInside)
            Selectsalesregion_btn.addTarget(self, action: #selector(selectregion), for: .touchUpInside)
//            salesregion_lbl.text = singelProductResponse?.region?.first
//            productorigin_lbl.text = singelProductResponse?.origin
            pricingTableView.delegate = self
            pricingTableView.dataSource = self
            price.addTarget(self, action: #selector(textFieldDidChange1(_:)), for: .editingChanged)
//            pricingApiCall(origin: singelProductResponse?.origin ?? "",sellerId: AppDefault.currentUser?.sellerDetail?.id ?? "")
//            pricegrandtotal_lbl.text = "\(singelProductResponse?.grandtotal ?? 0.0)"
           
            setupDropDown()
            setupDropDown2()

            
        }
    
    @objc func textFieldDidChange1(_ textField: UITextField) {
        if let text = textField.text {
            print("Text changed to: \(text)")
            if(text != ""){
                self.textfeildPrice = true
            }
          var gp = getGrandTotal(price: text)
            self.pricegrandtotal_lbl.text = "\(gp)"
            // Handle the change as needed
        }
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
        @objc func selectorigin() {
            dropDown2.show() // Show the dropdown

          }
        @objc func selectregion() {
            dropDown.show() // Show the dropdown
         }
        
        private func setupDropDown() {
            dropDown.anchorView = Selectsalesregion_btn // Attach DropDown to button
            dropDown.dataSource = ["KSA"] // Dropdown options
            
            dropDown.selectionAction = { [weak self] (index: Int, item: String) in
                self?.salesregion_lbl.text = item
            }
          }
        private func setupDropDown2() {
            dropDown2.anchorView = Selectorigin_btn // Attach DropDown to button
            dropDown2.dataSource = ["PAK", "KSA", "CHINA"] // Dropdown options
            
            dropDown2.selectionAction = { [weak self] (index: Int, item: String) in
                // api call
                self?.productorigin_lbl.text = item
                self?.pricingApiCall(origin: item.lowercased(),sellerId: AppDefault.currentUser?.sellerDetail?.id ?? "")
                
            }
          }
          
    
    override func viewWillAppear(_ animated: Bool) {
     setData()
        editproductdetail(productid: singelProductResponse?.id ?? "")
        onsaleswitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)

    }
    
    private func pricingApiCall(origin:String,sellerId:String) {
       APIServices.pricingApi(origin: origin,sellerId: sellerId,completion: {[weak self] data in
           switch data{
           case .success(let res):
               print(res)
               self?.pricingData = res
               if(self?.pricingData?.count != 0){
                   if(self?.textfeildPrice != true){
                       let gp = self?.getGrandTotal(price: "\(self?.singelProductResponse?.regularPrice ?? 0.0)")
                       let gsp = self?.getGrandTotal(price: "\(self?.singelProductResponse?.salePrice ?? 0.0)")
                   
                       self?.pricegrandtotal_lbl.text = "\(gp ?? 0)"
                       self?.salesprice_total.text = "\(gsp ?? 0)"
                   }else if (self?.price.text != ""){
                       let gp = self?.getGrandTotal(price: self?.price.text ?? "")
                       let gsp = self?.getGrandTotal(price: self?.salePriceTF.text ?? "")
                   
                       self?.pricegrandtotal_lbl.text = "\(gp ?? 0)"
                       self?.salesprice_total.text = "\(gsp ?? 0)"
                   }
                 
               self?.pricingTableView.reloadData()
               }
              
//               self?.pricingTblviewHeight.constant = CGFloat(res.count * 50)
           case .failure(let error):
               print(error)
               self?.view.makeToast(error)
           }
       })
   }
    private func editproductdetail(productid:String){
        APIServices.editproductdetail(productid: productid){[weak self] data in
            switch data{
            case .success(let res):
              print(res)
                self?.salesregion_lbl.text = res.region?.first
                self?.productorigin_lbl.text = res.origin
                self?.price.text =  "\(res.regularPrice ?? 0)"  //Utility().convertAmountInComma("\(data?.price ?? 0)")
                self?.rootCatLbl.text = res.categories?.lvl0

                self?.pricingApiCall(origin: res.origin ?? "",sellerId: AppDefault.currentUser?.sellerDetail?.id ?? "")
                if res.onSale == true {
                    self?.salePriceView.isHidden = false
                    self?.salesprice_total.isHidden = false
                    self?.salesgrandtotal_lbl.isHidden = false

                    self?.salePriceTF.text =  "\(res.salePrice ?? 0)"  //Utility().convertAmountInComma("\(data?.price ?? 0)")
                }else {
                    self?.salePriceTF.text =  "0" //Utility().convertAmountInComma("\(data?.price ?? 0)")

                }
            case .failure(let error):
                self?.view.makeToast(error)

                print(error)
            }
        }
    }
    @IBAction func switchChanged(_ sender: UISwitch) {
               if sender.isOn {
                   onSale = "true"
                   salePriceView.isHidden = false
                   salesprice_total.isHidden = false
                   salesgrandtotal_lbl.isHidden = false

               }else {
                   onSale = "false"
                   salePriceView.isHidden = true
                   salesprice_total.isHidden = true
                   salesgrandtotal_lbl.isHidden = true
                   
               }
           }
    
    func setData() {
//        basicproductinfoview.isHidden = false
//        specificationview.isHidden = false
//        variationview.isHidden = false
//        productimageview.isHidden = false
//        mainviewheight.constant = 1950
        addtitle.text = singelProductResponse?.productName
        dicription.text = singelProductResponse?.description?.htmlToString().withoutHtml ?? ""
        skuTF.text = singelProductResponse?.sku
        price.text = "\(singelProductResponse?.regularPrice ?? 0)"
        salePriceTF.text = "\(singelProductResponse?.salePrice ?? 0)"
        categoryId = singelProductResponse?.category?.id ?? ""
        quantityTF.text = "\(Int(singelProductResponse?.quantity ?? 0))"
        isactive = "\(singelProductResponse?.active ?? false)"
        onSale = "\(singelProductResponse?.onSale ?? false)"
        weight.text = "\(Int(singelProductResponse?.weight ?? 0))"
        let inputString = singelProductResponse?.category?.tree
        // Split the string using the ">" delimiter and trim whitespace
        let components = inputString?.components(separatedBy: ">").map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
        if components?.count == 3 {
            rootCatLbl.text = components?[0]
            subCatLbl.text = components?[1]
            productCatLbl.text = components?[2]
        } else {
            print("Input string does not have exactly 3 components.")
        }
//        if let lastIndexx = singelProductResponse?.categories?.lvl1?.lastIndex(of: ">") {
//            let extractedString = singelProductResponse?.categories?.lvl1?.suffix(from: (singelProductResponse?.categories?.lvl1?.index(after: lastIndexx))!).trimmingCharacters(in: .whitespaces)
//            subCatLbl.text = extractedString
//        } else {
//            print("Invalid input string format")
//        }        if let lastIndexx = singelProductResponse?.categories?.lvl1?.lastIndex(of: ">") {
//            let extractedString = singelProductResponse?.categories?.lvl1?.suffix(from: (singelProductResponse?.categories?.lvl1?.index(after: lastIndexx))!).trimmingCharacters(in: .whitespaces)
//            subCatLbl.text = extractedString
//        } else {
//            print("Invalid input string format")
//        }
//        if let lastIndex = singelProductResponse?.categories?.lvl2?.lastIndex(of: ">") {
//            let extractedString = singelProductResponse?.categories?.lvl2?.suffix(from: (singelProductResponse?.categories?.lvl2?.index(after: lastIndex))!).trimmingCharacters(in: .whitespaces)
//            productCatLbl.text = extractedString
//        } else {
//            print("Invalid input string format")
//        }
        if singelProductResponse?.onSale == true {
                onsaleswitch.isOn = true
            
            }else {
                onsaleswitch.isOn = false
            }
            if singelProductResponse?.active == true{
                activebtn.setImage(UIImage(named: "circle_fill"), for: .normal)
                inactivebtn.setImage(UIImage(named: "circle_"), for: .normal)
            }else{
                activebtn.setImage(UIImage(named: "circle_"), for: .normal)
                inactivebtn.setImage(UIImage(named: "circle_fill"), for: .normal)
            }
        VarientbtnMenuList()
        
        attributes = singelProductResponse?.attributes ?? []
        vareintsViewHeight.constant = 150 + CGFloat(attributes.count * 150) // 120
        mainviewheight.constant = 1950 + vareintsViewHeight.constant   // 1000
        vareintTblV.reloadData()
        
        self.mainImage.pLoadImage(url: singelProductResponse?.mainImage ?? "")
 
 
    }
    
//        func LanguageRender(){
//    //        addnewproductlbl.text = "addnewproduct".pLocalized(lang: LanguageManager.language)
//    
//                 basicinfolbl.text = "basicproductinformation".pLocalized(lang: LanguageManager.language)
//                titlelbl.text = "title".pLocalized(lang: LanguageManager.language)
//    
//                titlenametxt .attributedPlaceholder = NSAttributedString(string:"addproducttitle".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
//                weightlbl.text = "Weight".pLocalized(lang: LanguageManager.language)
//                descriptionlbl.text = "description".pLocalized(lang: LanguageManager.language)
//    //            des.text = "insertproductdescription".pLocalized(lang: LanguageManager.language)
//                skulbl.text = "sku".pLocalized(lang: LanguageManager.language)
//                provideskutxt .attributedPlaceholder = NSAttributedString(string:"providesku".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
//                activelbl.text = "active".pLocalized(lang: LanguageManager.language)
//                inactivelbl.text = "inactive".pLocalized(lang: LanguageManager.language)
//                pricelbl.text = "price".pLocalized(lang: LanguageManager.language)
//                specificationlbl.text = "specification".pLocalized(lang: LanguageManager.language)
//                rootcatoegorylbl.text = "rootcategory".pLocalized(lang: LanguageManager.language)
//            healthbeautylbl.text = "homelifestyle".pLocalized(lang: LanguageManager.language)
//                subcategorylbl.text = "subcategory".pLocalized(lang: LanguageManager.language)
//                giftsetlbl.text = "giftset".pLocalized(lang: LanguageManager.language)
//                productcategorylbl.text = "productcategory".pLocalized(lang: LanguageManager.language)
//                selectproductcategorylbl.text = "selectproductcategory".pLocalized(lang: LanguageManager.language)
//                enablepricelbl.text = "enableprice".pLocalized(lang: LanguageManager.language)
//                quantitylbl.text = "quantity".pLocalized(lang: LanguageManager.language)
//                variationslbl.text = "variations".pLocalized(lang: LanguageManager.language)
//    
//                ramlbl.text = "ram".pLocalized(lang: LanguageManager.language)
//                addvalueramlbl.attributedPlaceholder = NSAttributedString(string:"addvalue".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
//            addramlbl.setTitle("add".pLocalized(lang: LanguageManager.language), for: .normal)
//               storagelbl.text = "storage".pLocalized(lang: LanguageManager.language)
//            addvaluestoragelbl.attributedPlaceholder = NSAttributedString(string:"addvalue".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
//            addstoragelbl.setTitle("add".pLocalized(lang: LanguageManager.language), for: .normal)
//            sizelbl.text = "size".pLocalized(lang: LanguageManager.language)
//            addvaluesizelbl.attributedPlaceholder = NSAttributedString(string:"addvalue".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
//            addsizelbl.setTitle("add".pLocalized(lang: LanguageManager.language), for: .normal)
//            colorlbl.text = "color".pLocalized(lang: LanguageManager.language)
//            addvaluecolorlbl.attributedPlaceholder = NSAttributedString(string:"addvalue".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
//            addcolorlbl.setTitle("add".pLocalized(lang: LanguageManager.language), for: .normal)
//            productimagelbl.text = "Productimage".pLocalized(lang: LanguageManager.language)
//        mainimagelbl.text = "mainimage".pLocalized(lang: LanguageManager.language)
//            productvideolbl.text = "products".pLocalized(lang: LanguageManager.language)
//            galleryimagelbl.text = "galleryimage".pLocalized(lang: LanguageManager.language)
//            savebtnlbl.setTitle("Save".pLocalized(lang: LanguageManager.language), for: .normal)
//    
//    
//    //            UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
//    //            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
//    
//        }
    
    
        func validation() -> Bool {
            if addtitle.text == "" {
                view.makeToast("Enter Product Title")
                return false
            }else if price.text == "" {
                view.makeToast("Enter  Price")
                return false
            }
            else if weight.text == "" {
                view.makeToast("Enter  weight")
                return false
            }
            else if dicription.text == "" {
                view.makeToast("Enter  description")
                return false
            }else if skuTF.text == "" {
                view.makeToast("Enter  sku")
                return false
    
            }
            if let salePriceText = salePriceTF
                .text, !salePriceText.isEmpty,
                 let salePrice = Double(salePriceText),
                 let originalPriceText = price.text,
                 let originalPrice = Double(originalPriceText) {
                  if salePrice > originalPrice {
                      view.makeToast("Sale price must be less than the original price")
                      return false
                  }
              }
    
            return true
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
    
    func VarientbtnMenuList() {
        let varientSelectBtnAction: (UIAction) -> Void = { [weak self] action in
            guard let self = self else { return }
            self.vareintSelectData.removeAll()
            if let selectedIndex = self.varientSelectMenu.firstIndex(where: { $0.title == action.title }) {
                // Do something with the selected index, for example, print it
                print("Selected Index: \(selectedIndex)")
                for i in attributes {
                    if i.name == action.title {
                        self.view.makeToast("Already Added \(action.title)")
                        return
                    }
                }
                let attri = Attribute(name: action.title , values: [])
                attributes.append(attri)
                    // Update the label text
                    self.varientSelectLbl.text = action.title
                    vareintsViewHeight.constant = 150 + CGFloat(attributes.count * 150) // 120
                mainviewheight.constant = 1950 + vareintsViewHeight.constant   // 1000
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
                   // Do something with the selected index, for example, print  it
                   print("Selected Index: \(selectedIndex)")
                   rootIndex = selectedIndex
                   self.subCatLbl.text = self.category?[self.rootIndex].subCategories?.first?.name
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
           let subCatBtnAction: (UIAction) -> Void = { [weak self] action in
               guard let self = self else { return }
               self.productCatmenu.removeAll()
               self.productCatdata.removeAll()
               if let selectedIndex = self.subCatmenu.firstIndex(where: { $0.title == action.title }) {
                   // Do something with the selected index, for example, print it
                   print("Selected Index: \(selectedIndex)")
                   subIndex = selectedIndex
                   self.productCatLbl.text = self.category?[self.rootIndex].subCategories?[subIndex].subCategories?.first?.name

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
    
        @IBAction func productcontinue(_ sender: Any) {
    
        }
    
    
        @IBAction func specificationcontinue(_ sender: Any) {
//            basicproductinfoview.isHidden = false
//            specificationview.isHidden = false
//            variationview.isHidden = false
//            productimageview.isHidden = true
       
//            mainviewheight.constant = 1950
    
        }
        @IBAction func variationcontinue(_ sender: Any) {
//            basicproductinfoview.isHidden = false
//            specificationview.isHidden = false
//            variationview.isHidden = false
//            productimageview.isHidden = false
//       
//            mainviewheight.constant = 2130
    
        }
        @IBAction func activebtnn(_ sender: Any) {
            activebtn.setImage(UIImage(named: "circle_fill"), for: .normal)
            inactivebtn.setImage(UIImage(named: "circle_"), for: .normal)
            isactive = "true"
        }
        @IBAction func inactivebtnn(_ sender: Any) {
            activebtn.setImage(UIImage(named: "circle_"), for: .normal)
            inactivebtn.setImage(UIImage(named: "circle_fill"), for: .normal)
            isactive = "false"
        }
        @IBAction func continuebtn(_ sender: Any) {
            addtitle.resignFirstResponder()
            price.resignFirstResponder()
            skuTF.resignFirstResponder()
            weight.resignFirstResponder()
            dicription.resignFirstResponder()
    
            if isEdit == true {
                
            }
        }
    
        @IBAction func savebtn(_ sender: Any) {
                if  validation(){
                    updateproductapi(productid: productID , onSale: onSale ?? "", productName: titlenametxt.text ?? "", description: dicription.text ?? "", quantity: Int(quantityTF.text ?? "") ?? 0, active: isactive ?? "" , weight: Int(weight.text ?? "") ?? 0, sku: skuTF.text ?? "", price: price.text ?? "", regularPrice: price.text ?? "", salePrice: salePriceTF.text ?? "", attributes: attributes, category: categoryId,origin: productorigin_lbl.text?.lowercased() ?? "",region: [salesregion_lbl.text?.lowercased() ?? ""])
                }
    }

        
        
    
      
        @IBAction func uploadbtn(_ sender: Any) {
        }
//        func openGallery() {
//              let imagePicker = UIImagePickerController()
//              imagePicker.sourceType = .photoLibrary
//              imagePicker.delegate = self
//              present(imagePicker, animated: true, completion: nil)
//          }
//        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
//                if let selectedImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
//                    // Do something with the selected image
//                    // For example, you can set it to an ImageView
//                    uploadimage.image = selectedImage
//                }
//    
//                picker.dismiss(animated: true, completion: nil)
//            }
//    
//            // Delegate method to handle when the user cancels the image picker
//            func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
//                picker.dismiss(animated: true, completion: nil)
//            }

    
    
    private func updateproductapi(productid:String,onSale: String,productName:String,description:String,quantity:Int,active:String,weight:Int,sku:String,price:String,regularPrice:String,salePrice:String, attributes:[Attribute], category:String,origin:String,region:[String]){
        APIServices.updateproduct(productid: productid, onSale: onSale, productName: productName, description: description, quantity: quantity, active: active, weight: weight, sku: sku, price: price, regularPrice: regularPrice, salePrice: salePrice,attributes:attributes,category: category,origin: origin,region: region){[weak self] data in
                switch data{
                case .success(let res):
                    self?.uploadimage()
                      
                case .failure(let error):
                    self?.view.makeToast(error)
                }
            }
        }
    
    
    @IBAction func mainImageBtnTapped(_ sender: Any) {
        isimage = "single"
        openGallery()
    }
    @IBAction func gallaryImagesBtnTapped(_ sender: Any) {
        isimage = "multiple"
        if singelProductResponse?.gallery?.count == 6 {
            view.makeToast("not allowed more images")
        }else {
            openGallery()
        }
        
    }
    
    func openGallery() {
          let imagePicker = UIImagePickerController()
          imagePicker.sourceType = .photoLibrary
          imagePicker.delegate = self
          present(imagePicker, animated: true, completion: nil)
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
                        .validate(statusCode: 200 ..< 300)
                        .response { response in
                            if let error = response.error {
                                UIApplication.stopActivityIndicator()
                                self.view.makeToast(error.localizedDescription)
                            } else {
                                UIApplication.stopActivityIndicator()
                                let alert = UIAlertController(title: "Updated Successfully", message: "", preferredStyle: UIAlertController.Style.alert)
                                      // add the actions (buttons)
                                alert.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: {_ in
                                    self.navigationController?.popViewController(animated: true)

                                      }))
                              
                                self.present(alert, animated: true, completion: nil)
                                self.selectedImages.removeAll()
                            }
                        }
                case .failure(let encodingError):
                    UIApplication.stopActivityIndicator()
                    print("Error: \(encodingError.localizedDescription)")
                }
            }
        )
    }
    
    func performRemoveImagesRequest(removeImages: [[String: Any]], url: String, accessToken: String) {
        let boundary = "Boundary-\(UUID().uuidString)"
        var body = Data()

        for param in removeImages {
            if let disabled = param["disabled"] as? Bool, disabled {
                continue
            }

            guard let paramName = param["key"] as? String else { continue }
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"\(paramName)\"".data(using: .utf8)!)

            if let contentType = param["contentType"] as? String {
                body.append("\r\nContent-Type: \(contentType)".data(using: .utf8)!)
            }

            let paramType = param["type"] as? String ?? ""
            if paramType == "text", let paramValue = param["value"] as? String {
                body.append("\r\n\r\n\(paramValue)\r\n".data(using: .utf8)!)
            } else if paramType == "file", let paramSrc = param["src"] as? String {
                if let fileData = try? Data(contentsOf: URL(string: paramSrc)!) {
                    body.append("; filename=\"\(paramSrc)\"\r\n".data(using: .utf8)!)
                    body.append("Content-Type: \"content-type header\"\r\n\r\n".data(using: .utf8)!)
                    body.append(fileData)
                    body.append("\r\n".data(using: .utf8)!)
                }
            }
        }

        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        var request = URLRequest(url: URL(string: url)!, timeoutInterval: Double.infinity)
        request.addValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        request.addValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        request.httpBody = body

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data else {
                print(String(describing: error))
                return
            }
            print(String(data: data, encoding: .utf8)!)
        }
        task.resume()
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
                    self.uploadMultipleImages(images: self.selectedImages, endpoint:  "products", type: "gallery", typeimg: "gallery.jpeg", productId: self.productID, name: "gallery")
                        UIApplication.stopActivityIndicator()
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
    
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        if let selectedImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            // Do something with the selected image
            // For example, you can set it to an ImageView
            if isimage == "single" {
                mainImage.image = selectedImage
//                self.UPLOD_PickSignature(images: self.mainImage.image!, endpoint: "products", type: "mainImage", typeimg: "mainImage.jpeg", productId: self.productID ?? "", name:  "mainImage")
            }else {
                self.selectedImages.append(selectedImage)
//                selectedGalaryImages.append(selectedImage)
                mainviewheight.constant = mainviewheight.constant //1400 + CGFloat(vareintsViewHeight.constant + 250)
//                self.uploadMultipleImages(images: self.selectedImages, endpoint:  "products", type: "gallery", typeimg: "gallery.jpeg", productId: self.productID ?? "", name: "gallery")
                let imageURL = selectedImage.saveToTemporaryFile()
                singelProductResponse?.gallery?.append(imageURL?.absoluteString ?? "")
                galaryImagecollectionView.reloadData()
            }
//            saveBtn.isHidden = false
        }
        
        picker.dismiss(animated: true, completion: nil)
        
    }
    
    
}
   
extension EditProductViewController : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if(tableView == pricingTableView ){
            return pricingData?.count ?? 0
        }else{
            return attributes.count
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
            let data = attributes[indexPath.row]
            cell.lbl.text = data.name
            cell.btn.tag = indexPath.row
            cell.values = data.values ?? []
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
         let data = attributes[indexPath.row]

        if cell.TF.text != "" {
            cell.values.append(cell.TF.text ?? "")
            cell.TF.text = ""
            cell.TF.resignFirstResponder()
//            let attri = Attribute(name: data , values: cell.values)
            if let existingIndex = attributes.firstIndex(where: { $0.name == data.name }) {
                // Update the values if the name already exists
                attributes[existingIndex].values = cell.values // Replace ["new value"] with the actual values you want to set
            } else {
                // Insert a new element if the name does not exist
                let attri = Attribute(name: data.name , values: cell.values)
                attributes.append(attri)
            }
            cell.varientsCollectionView.reloadData()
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

extension EditProductViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.singelProductResponse?.gallery?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "gallaryImagesCollectionViewCell", for: indexPath) as! gallaryImagesCollectionViewCell
        let data = singelProductResponse?.gallery?[indexPath.row]
        cell.image.pLoadImage(url: data ?? "")
        cell.crossBtn.tag = indexPath.row
        cell.crossBtn.addTarget(self, action: #selector(crossBtnTap(_:)), for: .touchUpInside)

        return cell
    }
    
    @objc func crossBtnTap(_ sender: UIButton){
        let removeImages = [
            [
                "key": "removeImages[0]",
                "value": singelProductResponse?.gallery?[sender.tag] ?? "",
                "type": "text"
            ]
         ]
        performRemoveImagesRequest(removeImages: removeImages, url: AppConstants.API.baseURL.absoluteString + "products" + "/" + (productID ?? ""), accessToken: AppDefault.accessToken)
        singelProductResponse?.gallery?.remove(at: sender.tag)
        galaryImagecollectionView.reloadData()
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width/3.5, height: collectionView.frame.height/2.5)
    }
    
}


extension UIImage {
    func saveToTemporaryFile() -> URL? {
        guard let imageData = self.jpegData(compressionQuality: 1.0) else {
            return nil
        }
        let fileName = "\(UUID().uuidString).jpg"
        let temporaryURL = URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent(fileName)
        do {
            try imageData.write(to: temporaryURL, options: .atomic)
            return temporaryURL
        } catch {
            print("Error saving image to temporary file: \(error)")
            return nil
        }
    }
}
