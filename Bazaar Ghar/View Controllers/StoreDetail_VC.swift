//
//  StoreDetail_VC.swift
//  Bazaar Ghar
//
//  Created by Developer on 07/12/2023.
//


import UIKit
import DropDown
import Alamofire

class StoreDetail_VC: UIViewController , UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    @IBOutlet weak var backbtn: UIButton!
    @IBOutlet weak var livelbl: UILabel!
    
    @IBOutlet weak var citylbl: UILabel!
    @IBOutlet weak var storedetaillbl: UILabel!
    
    @IBOutlet weak var rootcatlbl: UILabel!
    @IBOutlet weak var selectimglbl: UILabel!
    
    @IBOutlet weak var enterbrandaddresslbl: UILabel!
    @IBOutlet weak var requireddimensionlbl: UILabel!
    
    
    
    @IBOutlet weak var updatestorebtn: UIButton!
    @IBOutlet weak var brandaddresstxt: UITextField!
    @IBOutlet weak var branddescriptiontxt: UITextField!
    @IBOutlet weak var beandnametxt: UITextField!
    @IBOutlet weak var mainimage: UIImageView!   
    @IBOutlet weak var logoimage: UIImageView!

    @IBOutlet weak var addimage: UIButton!
    @IBOutlet weak var cityLabel: UILabel!
    @IBOutlet weak var CityView: UIView!

    @IBOutlet weak var provinceView: UIView!
    @IBOutlet weak var AreaView: UIView!
    @IBOutlet weak var ProvincePullDownButton: UIButton!
    @IBOutlet weak var CityPullDownButton: UIButton!
    @IBOutlet weak var AreaPullDownButton: UIButton!
    @IBOutlet weak var arealbl: UILabel!
    @IBOutlet weak var rootCatDropDownBtn: UIButton!
    
    @IBOutlet weak var provincelbl: UILabel!
    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    var citiess = [String]()
    var filteredData: [String]?
    var isCreated: Bool?
    var isimageselect: String?
    var alertController: UIAlertController?
    var getcategoriesdata: GetCategoriesDataClass?
    var city: [CitiesResponse] = []

    var province:ProvinceDataModel? {
        didSet {
            let actions = province?.provinces?.enumerated().map { (index, province) in
                UIAction(title: province.province ?? "", handler: { _ in
                            print("\(province.province ?? "") selected at index \(index)")
                            self.cities = self.province?.provinces?[index].cities ?? []
                              self.provincelbl.text = province.province
                        })
                    }
                     ProvincePullDownButton.menu = UIMenu(children: actions!)
                     ProvincePullDownButton.showsMenuAsPrimaryAction = true
        }
    }
    var cities:[City]? {
        didSet {
            let actions = cities?.enumerated().map { (index, city) in
                UIAction(title: city.city ?? "", handler: { _ in
                            print("\(city.city ?? "") selected at index \(index)")
//                            self.cities = self.province?.provinces?[index].cities ?? []
                             self.areas = city.areas
                             self.cityLabel.text = city.city
                        })
                    }
                     CityPullDownButton.menu = UIMenu(children: actions!)
                     CityPullDownButton.showsMenuAsPrimaryAction = true
        }
    }
    var areas:[String]? {
        didSet {
            let actions = areas?.enumerated().map { (index, area) in
                UIAction(title: area, handler: { _ in
                            print("\(area) selected at index \(index)")
                           self.arealbl.text = area
                        })
                    }
                    AreaPullDownButton.menu = UIMenu(children: actions!)
                    AreaPullDownButton.showsMenuAsPrimaryAction = true
        }
    }
    let dropDown = DropDown()
    var rootCatArray = [String]() {
        didSet {
            setupDropDown()
        }
    }
    var catId = [String]()
    override func viewDidLoad() {
        super.viewDidLoad()
        mySwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)
        beandnametxt.delegate = self
        branddescriptiontxt.delegate = self
        brandaddresstxt.delegate = self
    }
    
    func setupDropDown() {
            dropDown.anchorView = rootCatDropDownBtn
            dropDown.dataSource =  rootCatArray
            dropDown.backgroundColor = .white
            dropDown.textColor = .black
            dropDown.textFont = UIFont.systemFont(ofSize: 16)
            dropDown.selectionAction = { [weak self] index, item in
                self?.rootcatlbl.text = item
                self?.catId.append(self?.getcategoriesdata?.results[index].id ?? "")
            }
        }
    
    @IBAction func rootCatDropDownBtnTapped(_ sender: UIButton) {
        catId.removeAll()
        dropDown.show()
    }
    
    private func getprovince(countryCode:String,language:String,checkCache:Bool){
        APIServices.getprovince(countryCode: countryCode, language: language, checkCache: checkCache, completion: {[weak self] data in
            switch data{
            case .success(let res):
                self?.province = res
             case .failure(let error):
                print(error)
                self?.view.makeToast(error)
            }
        })
    }

    @IBAction func backbtn(_ sender: Any) {
            if AppDefault.currentUser?.role == "requestedSeller"{
                let vc = tabbar_controller.getVC(.main)
                self.navigationController?.pushViewController(vc, animated: false)
            }else {
                self.navigationController?.popViewController(animated: true)
            }
    }
    
    func LanguageRender(){
        
        if LanguageManager.language == "ar"{
            backbtn.setImage(UIImage(systemName: "arrow.right"), for: .normal)
           }else{
               backbtn.setImage(UIImage(systemName: "arrow.left"), for: .normal)
           }
        
        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
        storedetaillbl.text = "storedetail".pLocalized(lang: LanguageManager.language)
        selectimglbl.text = "selectimage".pLocalized(lang: LanguageManager.language)
        requireddimensionlbl.text = "requireddimension".pLocalized(lang: LanguageManager.language)

        beandnametxt.attributedPlaceholder = NSAttributedString(string:"brandname".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        branddescriptiontxt.attributedPlaceholder = NSAttributedString(string:"branddescription".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        enterbrandaddresslbl.text = "enterbrandaddress".pLocalized(lang: LanguageManager.language)
        citylbl.text = "selectcity".pLocalized(lang: LanguageManager.language)
        brandaddresstxt.attributedPlaceholder = NSAttributedString(string:"enterbrandaddress".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        updatestorebtn.setTitle("updatestore".pLocalized(lang: LanguageManager.language), for: .normal);
           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left


    }
    
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }

    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
        getSellerDetails(sellerId:AppDefault.currentUser?.sellerDetail?.id ?? "")
        getcategory(limit: 30, platform: "bazaarGhar")
        getprovince(countryCode: "SA", language: "en", checkCache: false)

    }
   
      
    private func getcategory(limit:Int,platform:String){
        APIServices.getcategory(limit:limit, platform: platform){[weak self] data in
            switch data{
            case .success(let res):
              print(res)
                for i in res.results {
                    self?.rootCatArray.append(i.name)
                }
                self?.getcategoriesdata = res
                
            case .failure(let error):
                print(error)
            }
        }
    }

    
    @IBAction func updateStoreBtnTap(_ sender: Any) {
        if validation(){
            if isCreated == true {
                updateSellerDetails(sellerId: AppDefault.currentUser?.sellerDetail?.id ?? "" , brandName: beandnametxt.text ?? "", description: branddescriptiontxt.text ?? "", city: "Riyadh" , address: brandaddresstxt.text ?? "", cityCode: branddescriptiontxt.text ?? "")
            }else {
                createstore(brandName: beandnametxt.text ?? "", description: branddescriptiontxt.text ?? "", city: "Riyadh", address: brandaddresstxt.text ?? "", cityCode: "+966", categories: catId)
            }
        }
    }
    
    func uploadLogoAndImage(
        logoImage: UIImage?,
        mainImage: UIImage?,
        url: String,
        authorizationToken: String
    ) {
        UIApplication.startActivityIndicator()

        let headers: HTTPHeaders = [
            "Authorization": authorizationToken,
            "Content-Type": "multipart/form-data"
        ]
        
        // Create a URLRequestConvertible object
        let urlRequest = try! URLRequest(url: url, method: .post, headers: headers)
        
        Alamofire.upload(
            multipartFormData: { multipartFormData in
                // Add the logo image if available
                if let logo = logoImage,
                   let logoData = logo.jpegData(compressionQuality: 0.8) {
                    multipartFormData.append(
                        logoData,
                        withName: "sellerDetailLogo", // Change to match your API's key for logo
                        fileName: "logo.jpg",
                        mimeType: "image/jpeg"
                    )
                }
                
                // Add the main image if available
                if let main = mainImage,
                   let mainImageData = main.jpegData(compressionQuality: 0.8) {
                    multipartFormData.append(
                        mainImageData,
                        withName: "images", // Change to match your API's key for the main image
                        fileName: "main.jpg",
                        mimeType: "image/jpeg"
                    )
                }
            },
            with: urlRequest,
            encodingCompletion: { encodingResult in
                switch encodingResult {
                case .success(let uploadRequest, _, _):
                    uploadRequest.responseJSON { response in
                        if let error = response.error {
                            print("Error: \(error.localizedDescription)")
                        } else if let data = response.data, let responseString = String(data: data, encoding: .utf8) {
                            print("Response: \(responseString)")
                            UIApplication.stopActivityIndicator()
                            if self.isCreated == false {
                                self.view.makeToast("Store update Successfully")
                            }else {
                                self.view.makeToast("Store Create Successfully")
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                                self.navigationController?.popViewController(animated: true)
                            }
                        } else {
                            print("Unexpected response format.")
                        }
                    }
                case .failure(let error):
                    print("Encoding Error: \(error.localizedDescription)")
                }
            }
        )
    }

    
    @IBAction func mainImageBtnTapped(_ sender: UIButton) {
       isimageselect = "mainimage"
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.sourceType = .photoLibrary
            imagePicker.allowsEditing = false // Set to true if you want to allow image editing

            present(imagePicker, animated: true, completion: nil)
        }
    
    @IBAction func SelectlogoBtnTapped(_ sender: UIButton) {
        isimageselect = "logoimage"
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.sourceType = .photoLibrary
            imagePicker.allowsEditing = false // Set to true if you want to allow image editing

            present(imagePicker, animated: true, completion: nil)
        }
    
    private func createstore(brandName:String,description:String,city:String,address:String,cityCode:String,categories:[String]){
        APIServices.createstore(brandName: brandName, description: description, city: city, address: address, cityCode: cityCode, categories: categories){[weak self] data in
            switch data{
            case .success(let res):
                self?.uploadLogoAndImage(logoImage: self?.logoimage.image, mainImage: self?.mainimage.image, url: AppConstants.API.baseURL.absoluteString + "sellerDetail/\(res.id ?? "")", authorizationToken: "Bearer \(AppDefault.accessToken)")
                AppDefault.currentUser?.sellerDetail = res
               case .failure(let error):
                self?.view.makeToast(error)
            }
        }
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let pickedImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
                
                if isimageselect == "mainimage"{
                    mainimage.image = pickedImage
                }else{
                    logoimage.image = pickedImage
                }
                // Handle the picked image as needed
                // For example, display it in an image view:
                // imageView.image = pickedImage
            }

            picker.dismiss(animated: true, completion: nil)
        }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            picker.dismiss(animated: true, completion: nil)
        }
    
   
}

extension StoreDetail_VC {
    
    
    private func getSellerDetails(sellerId:String){
        APIServices.sellerDetails(sellerId:sellerId){[weak self] data in
            switch data{
            case .success(let res):
                if(res.brandName == nil) {
                    self?.isCreated = false
                    self?.updatestorebtn.setTitle("createstore".pLocalized(lang: LanguageManager.language), for: .normal);
                }else {
                    self?.isCreated = true
                    self?.beandnametxt.text = res.brandName ?? ""
                    self?.branddescriptiontxt.text = res.description ?? ""
                    self?.brandaddresstxt.text = res.address ?? ""
                    self?.mainimage.pLoadImage(url: res.images?.last ?? "")
                    self?.logoimage.pLoadImage(url: res.logo ?? "")
                    self?.rootcatlbl.text = res.categories?.first?.name
                    self?.updatestorebtn.setTitle("updatestore".pLocalized(lang: LanguageManager.language), for: .normal);
                }

               case .failure(let error):
                print(error)
            }
        }
    }
    private func updateSellerDetails(sellerId:String,brandName:String,description:String,city:String,address:String,cityCode:String){
        APIServices.updateSellerDetails(sellerId: sellerId, brandName: brandName, description: description, city: city, address: address, cityCode: cityCode){[weak self] data in
            switch data{
            case .success(let res):
               print(res)
                self?.uploadLogoAndImage(logoImage: self?.logoimage.image, mainImage: self?.mainimage.image, url: AppConstants.API.baseURL.absoluteString + "sellerDetail/\(res.id ?? "")", authorizationToken: "Bearer \(AppDefault.accessToken)")
                AppDefault.currentUser?.sellerDetail = res
               case .failure(let error):
                print(error)
            }
        }
    }
    
    func validation() -> Bool {
        
        if let currentImage = mainimage.image,
           let placeholderImage = UIImage(named: "placeholder_add_product"),
           currentImage.pngData() == placeholderImage.pngData() {
            view.makeToast("Please select an image")
            return false
        }
        
        if let currentImage = logoimage.image,
           let placeholderImage = UIImage(named: "placeholder_add_product"),
           currentImage.pngData() == placeholderImage.pngData() {
            view.makeToast("Please select an logo image")
            return false
        }

        if isCreated == false {
            if catId.count < 1 {
                view.makeToast("Please select root category")
                return false
            }
        }

        if let brandName = beandnametxt.text, brandName.isEmpty || brandName.count < 3 {
            view.makeToast("Please enter a valid brand name (at least 3 characters)")
            return false
        }
        
        if let branddecs = branddescriptiontxt.text, branddecs.isEmpty || branddecs.count < 3 {
            view.makeToast("Please enter a valid description (at least 3 characters)")
            return false
        }
        
        if let brandaddress = brandaddresstxt.text, brandaddress.isEmpty || brandaddress.count < 3 {
            view.makeToast("Please enter a valid brand address (at least 3 characters)")
            return false
        }


        return true
    }

}


extension StoreDetail_VC : UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        if textField == beandnametxt{
            let currentText = beandnametxt.text ?? ""
            // Check if the resulting text length will be greater than 9
            let newLength = currentText.count + string.count - range.length
            return newLength <= 50
        }else if textField == branddescriptiontxt {
            let currentText = branddescriptiontxt.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 200  // Allow changes only if new length <= 16
        }else{
            let currentText = brandaddresstxt.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 300  // Allow changes only if new length <= 16
        }
        return true
    }

}
