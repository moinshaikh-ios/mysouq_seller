//
//  AddVariantsViewController.swift
//  Bazaar Ghar
//
//  Created by Developer on 07/02/2024.
//

import UIKit
import Alamofire

class AddVariantsViewController: UIViewController,UIImagePickerControllerDelegate, UINavigationControllerDelegate,UITextViewDelegate {
    @IBOutlet weak var addnewvariantlbl: UILabel!

    @IBOutlet weak var basicproductnfolbl: UILabel!
    @IBOutlet weak var titlelbl: UILabel!
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var weightlbl: UILabel!
    @IBOutlet weak var skulbl: UILabel!
    @IBOutlet weak var inactivelbl: UILabel!
    @IBOutlet weak var activelbl: UILabel!
    @IBOutlet weak var pricelbl: UILabel!
    @IBOutlet weak var specificationlbl: UILabel!

     @IBOutlet weak var enablesalepricelbl: UILabel!
    @IBOutlet weak var salepricelbl: UILabel!
    @IBOutlet weak var quantitylbl: UILabel!
    
    @IBOutlet weak var productimglbl: UILabel!
    @IBOutlet weak var mainimglbl: UILabel!
    @IBOutlet weak var productvideolbl: UILabel!
    @IBOutlet weak var galleryimglbl: UILabel!
    @IBOutlet weak var backbtn: UIButton!
    
    
  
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
    
    @IBOutlet weak var savebtn: UIButton!
    @IBOutlet weak var varientSelectLbl: UILabel!

    
    
    
    
    
    @IBOutlet weak var producttitle: UITextField!
    @IBOutlet weak var descriptionTF: UITextView!
    @IBOutlet weak var activebtn: UIButton!
    @IBOutlet weak var inactivebtn: UIButton!
    @IBOutlet weak var quantityTF: UITextField!
    @IBOutlet weak var salepriceTF: UITextField!
    @IBOutlet weak var mainimage: UIImageView!
    @IBOutlet weak var productvideoimage: UIImageView!
    @IBOutlet weak var galleryimage: UIImageView!
    @IBOutlet weak var gallerycollectionview: UICollectionView!
    @IBOutlet weak var varientstblview: UITableView!

    var singelProductVariantResponse: Variant?
    var singelProductResponse: ProductResult?
    var sel: [SelectedAttribute] = []
    var isimage = String()
    var selectedImages: [UIImage] = []
    var isImgSelected = Bool()
    var variantID = String()
    var value = String()
    var selectedImage = UIImage()
    var isActive = Bool()

    override func viewDidLoad() {
        super.viewDidLoad()
        varientstblview.dataSource = self
        varientstblview.delegate = self

        
        if variantID == "" {
            
        }else {
            producttitle.text = singelProductVariantResponse?.productName
            weightTF.text = "\(Int(singelProductVariantResponse?.weight ?? 0))"
            skuTF.text = singelProductVariantResponse?.sku
            priceTF.text = "\(Int(singelProductVariantResponse?.regularPrice ?? 0))"
            mainimage.pLoadImage(url: singelProductVariantResponse?.mainImage ?? "")
            salepriceTF.text = "\(Int(singelProductVariantResponse?.salePrice ?? 0))"
            quantityTF.text = "\(Int(singelProductVariantResponse?.quantity ?? 0))"
            sel = singelProductVariantResponse?.selectedAttributes ?? []
    
            if let videoURL = URL(string: singelProductResponse?.videoURL ?? "") {
                Utility().generateThumbnail(for: videoURL) { thumbnailImage in
                    if let thumbnailImage = thumbnailImage {
                        // Use the thumbnail image
                        self.productvideoimage.image = thumbnailImage
                    } else {
                        print("Failed to obtain thumbnail image")
                    }
                }
            }
        }
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
        NotificationCenter.default.addObserver(self, selector: #selector(self.methodOfReceivedNotification(notification:)), name: Notification.Name("variants"), object: nil)
    }
    func LanguageRender(){
        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
        titlelbl.text = "title".pLocalized(lang: LanguageManager.language)

        basicproductnfolbl.text = "addnewproduct".pLocalized(lang: LanguageManager.language)
        producttitle.attributedPlaceholder = NSAttributedString(string:"addproducttitle".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
//        descriptionlbl.text = "description".pLocalized(lang: LanguageManager.language)
//                descriptionTV.text = "insertproductdescription".pLocalized(lang: LanguageManager.language)
        skulbl.text = "sku".pLocalized(lang: LanguageManager.language)
        skuTF.attributedPlaceholder = NSAttributedString(string:"providesku".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        activelbl.text = "active".pLocalized(lang: LanguageManager.language)
        inactivelbl.text = "inactive".pLocalized(lang: LanguageManager.language)
        pricelbl.text = "price".pLocalized(lang: LanguageManager.language)
        weightlbl.text = "Weight".pLocalized(lang: LanguageManager.language)
        specificationlbl.text = "specification".pLocalized(lang: LanguageManager.language)
      
        enablesalepricelbl.text = "enableprice".pLocalized(lang: LanguageManager.language)
        quantitylbl.text = "quantity".pLocalized(lang: LanguageManager.language)
        salepricelbl.text = "saleprice".pLocalized(lang: LanguageManager.language)

      
        productimglbl.text = "productimage".pLocalized(lang: LanguageManager.language)
//        productvideolbl.text = "Productvideo".pLocalized(lang: LanguageManager.language)

        mainimglbl.text = "mainimage".pLocalized(lang: LanguageManager.language)
        galleryimglbl.text = "galleryimage".pLocalized(lang: LanguageManager.language)
        savebtn.setTitle("save".pLocalized(lang: LanguageManager.language), for: .normal);

   
    
           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left


    }
    @objc func methodOfReceivedNotification(notification: Notification) {
        let value = notification.userInfo?["value"] as? String
        let nameCount = notification.userInfo?["namCount"] as? Int

        //        let onSale = notification.userInfo?["onSale"] as? Bool
//        let active = notification.userInfo?["active"] as? Bool
//        print(productName)
//        if let existingIndex = sel.firstIndex(where: { $0.name == singelProductResponse?.attributes?[nameCount ?? 0].name }) {
//            // Update the values if the name already exists
//            sel[existingIndex].value = value // Replace ["new value"] with the actual values you want to set
//        } else {
            // Insert a new element if the name does not exist
        
        if let existingIndex = sel.firstIndex(where: { $0.name == singelProductResponse?.attributes?[nameCount ?? 0].name }) {
            // Update the values if the name already exists
            sel[existingIndex].value = value // Replace ["new value"] with the actual values you want to set
        } else {
            // Insert a new element if the name does not exist
            let selattri = SelectedAttribute(name: singelProductResponse?.attributes?[nameCount ?? 0].name , value: value)
            sel.append(selattri)
        }
        
        
            
//        }
      
    }
    
    private func addProductVarients(productName:String,mainProduct:String){
        APIServices.addProductVarients(productName: productName, mainProduct: mainProduct){[weak self] data in
            switch data{
            case .success(let res):
                self?.variantID = res.id ?? ""
    //                scrollHeight.constant =  1400 + CGFloat(vareintsViewHeight.constant + 250)
                self?.updateProductVarients(productid: res.id ?? "", onSale: false, mainProduct: self?.singelProductResponse?.id ?? "", selectedAttributes: self?.sel ?? [], isVariable: false, productType: "variant", productName: self?.producttitle.text ?? "", sku: self?.skuTF.text ?? "", salePrice: Int(self?.salepriceTF.text ?? "") ?? 0, quantity: Int(self?.quantityTF.text ?? "") ?? 0, weight: Int(self?.weightTF.text ?? "") ?? 0, regularPrice:Int(self?.priceTF.text ?? "") ?? 0)
          print(res)
               case .failure(let error):
                print(error)
                self?.view.makeToast(error)
            }
        }
    }
    private func updateProductVarients(productid:String,onSale:Bool,mainProduct:String,selectedAttributes:[SelectedAttribute],isVariable:Bool,productType:String,productName:String,sku:String,salePrice:Int,quantity:Int,weight:Int,regularPrice:Int){
        APIServices.updateproductvarients(productid: productid, onSale: onSale, mainProduct: mainProduct, selectedAttributes: selectedAttributes, isVariable: isVariable, productType: productType, productName: productName, sku: sku, salePrice: salePrice, quantity: quantity, weight: weight, regularPrice: regularPrice){[weak self] data in
            switch data{
            case .success(let res):
                if (self?.isImgSelected == true) {
                    // The optional has a value, so it's safe to use it
                    self?.UPLOD_PickSignature(images:self!.selectedImage , endpoint: "products", type: "mainImage", typeimg: "mainImage.jpeg", productId:  res.id ?? "", name:  "mainImage")
                }else {
                    let vc = Product_VC.getVC(.main)
                    self?.navigationController?.pushViewController(vc, animated: false)
                }
                
               case .failure(let error):
                print(error)
                self?.view.makeToast(error)
            }
        }
    }
    
    @IBAction func mainimagetapped(_ sender: Any) {
        isimage = "single"
        
        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = .photoLibrary
        imagePicker.delegate = self
        present(imagePicker, animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let selectedImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            // Do something with the selected image
            // For example, you can set it to an ImageView
            self.isImgSelected = true
            if isimage == "single" {
                self.selectedImage = selectedImage
                mainimage.image = selectedImage
            }else {
                self.selectedImages.append(selectedImage)
                let imageURL = self.selectedImage.saveToTemporaryFile()
                self.singelProductVariantResponse?.gallery?.append(imageURL?.absoluteString ?? "")
                gallerycollectionview.reloadData()
                
            }
        }
        picker.dismiss(animated: true, completion: nil)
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
            .validate(statusCode: 200 ..< 300)
            .response { response in
                if let error = response.error {
                    UIApplication.stopActivityIndicator()
                    self.view.makeToast(error.localizedDescription)
                } else {
                               
                    UIApplication.stopActivityIndicator()
                    let vc = Product_VC.getVC(.main)
                    self.navigationController?.pushViewController(vc, animated: false)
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
    
    
    
    @IBAction func productimagetapped(_ sender: Any) {
        
    }
    
    @IBAction func galleryimagetapped(_ sender: Any) {
        isimage = "multiple"
        if singelProductVariantResponse?.gallery?.count ?? 0 >= 6 {
            view.makeToast("not allowed more images")
        }else {
            let imagePicker = UIImagePickerController()
            imagePicker.sourceType = .photoLibrary
            imagePicker.delegate = self
            present(imagePicker, animated: true, completion: nil)
        }
       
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
                                // Handle successful upload
//                                 self.uploadImage()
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
    
    @IBAction func activebtnTapped(_ sender: Any) {
          activebtn.setImage(UIImage(named: "circle_fill"), for: .normal)
          inactivebtn.setImage(UIImage(named: "circle_"), for: .normal)
        isActive = true
      }
      
    @IBAction func InactivebtnTapped(_ sender: Any) {
        activebtn.setImage(UIImage(named: "circle_"), for: .normal)
        inactivebtn.setImage(UIImage(named: "circle_fill"), for: .normal)
        isActive = false
     }
     
    @IBAction func savebtntapped(_ sender: Any) {
        if variantID == "" {
            addProductVarients(productName: producttitle.text ?? "", mainProduct: singelProductResponse?.id ?? "")
        }else {
            self.updateProductVarients(productid: variantID, onSale: true, mainProduct: self.singelProductResponse?.id ?? "", selectedAttributes: self.sel , isVariable: false, productType: "variant", productName: self.producttitle.text ?? "", sku: self.skuTF.text ?? "", salePrice: Int(self.salepriceTF.text ?? "") ?? 0, quantity: Int(self.quantityTF.text ?? "") ?? 0, weight: Int(self.weightTF.text ?? "") ?? 0, regularPrice:Int(self.priceTF.text ?? "") ?? 0)
        }
    }

}

extension AddVariantsViewController:UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return singelProductResponse?.attributes?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "AddVarientsTableviewCell", for: indexPath) as! AddVarientsTableviewCell
        let data = singelProductResponse?.attributes?[indexPath.row]
        cell.nametxt.text = data?.name
        cell.selecttxt.text = data?.values?.first
        cell.vareintSelectData = data?.values ?? []
        cell.tapbtn.tag = indexPath.row
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let cell = tableView.cellForRow(at: indexPath) as? AddVarientsTableviewCell
             else{
               return
             }
    }
    
}

extension AddVariantsViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.singelProductVariantResponse?.gallery?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "gallaryImagesCollectionViewCell", for: indexPath) as! gallaryImagesCollectionViewCell
        let data = singelProductVariantResponse?.gallery?[indexPath.row]
        cell.image.pLoadImage(url: data ?? "")
        cell.crossBtn.tag = indexPath.row
        cell.crossBtn.addTarget(self, action: #selector(crossBtnTap(_:)), for: .touchUpInside)

        return cell
    }
    
    @objc func crossBtnTap(_ sender: UIButton){
        let removeImages = [
            [
                "key": "removeImages[0]",
                "value": singelProductVariantResponse?.gallery?[sender.tag] ?? "",
                "type": "text"
            ]
         ]
        performRemoveImagesRequest(removeImages: removeImages, url: AppConstants.API.baseURL.absoluteString + "products" + "/" + (variantID ), accessToken: AppDefault.accessToken)
        singelProductVariantResponse?.gallery?.remove(at: sender.tag)
        gallerycollectionview.reloadData()
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width/3.5, height: collectionView.frame.height/2.5)
    }
    
}
