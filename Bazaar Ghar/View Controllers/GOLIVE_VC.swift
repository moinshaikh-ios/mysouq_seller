//
//  GOLIVE_VC.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 19/09/2023.
//

import UIKit
import Alamofire

class GOLIVE_VC: UIViewController, UINavigationControllerDelegate {
    @IBOutlet weak var productshowlbl: UILabel!
    
    @IBOutlet weak var titlelbl: UILabel!
    
    
    @IBOutlet weak var entervideotitletxt: UITextField!
    
    @IBOutlet weak var descriptiontxt: UILabel!
    
    @IBOutlet weak var entervideodescriptiontxt: UITextField!
    
    @IBOutlet weak var pindescriptiontxt: UILabel!
    
    @IBOutlet weak var selectvideothumbnaillbl: UILabel!
    
    @IBOutlet weak var streamatlbl: UILabel!
    @IBOutlet weak var connectfacbooklbl: UILabel!
    @IBOutlet weak var connectyoutubelbl: UILabel!
    @IBOutlet weak var nextbtn: UIButton!
    @IBOutlet weak var selectproductsbtn: UIButton!
    @IBOutlet weak var checkBtn: UIButton!
    @IBOutlet weak var videoThumnailImage: UIImageView!
    @IBOutlet weak var selectProductTblV: UITableView!

    @IBOutlet weak var scrollHeight: NSLayoutConstraint!
    var GetProductsData: [ProductResult] = []

    var selectedImageView: UIImageView?
    
    var productsIds = [String]()
    var pin = Bool()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        checkBtn.setImage(UIImage(systemName: "square"), for: .normal)
        videoThumnailImage.image = UIImage(named: "ic_placeholder")
        NotificationCenter.default.addObserver(self, selector: #selector(self.methodOfReceivedNotification(notification:)), name: Notification.Name("Productdata"), object: nil)
       
    }
    
    @objc func methodOfReceivedNotification(notification: Notification) {
        let productName = notification.userInfo?["data"] as? [ProductResult]
        //        let onSale = notification.userInfo?["onSale"] as? Bool
//        let active = notification.userInfo?["active"] as? Bool
//        print(productName)
        GetProductsData = productName ?? []
        
        var hh = 110 * GetProductsData.count - 1
        
        scrollHeight.constant = CGFloat(800 + hh)
        
        for i in GetProductsData {
            productsIds.append(i.id ?? "")
        }
        
        selectProductTblV.reloadData()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
    }
    
    private func liveStreamAPI(productsId:[String],title:String,token:String,userId:String,image:String,description:String,categories:[String],pin:Bool){
        APIServices.liveStreamAPI(productsId: productsId, title: title, token: token, userId: userId, image: image, description: description, categories: categories, pin: pin){[weak self] data in
            switch data{
            case .success(let res):
                print(res)
                self?.UPLOD_PickSignature(images: self?.videoThumnailImage.image ?? UIImage(), endpoint: "schedule", type: "photo", typeimg: "photo.jpeg", productId: res.streaming?.productsID ?? [] , name:  "photo")
                let vc = LiveViewController.getVC(.main)
//                vc.rtmpURL = res.slot?.rtmpURL ?? ""
                self?.navigationController?.pushViewController(vc, animated: true)
                
               case .failure(let error):
                print(error)
            }
        }
    }
    
    
    func validation() -> Bool {
        
        if entervideotitletxt.text == "" {
            view.makeToast("Please enter video title")
            return false
        }else if entervideodescriptiontxt.text == ""{
            view.makeToast("Please enter video discribtion")

            return false
        }else if videoThumnailImage.image == UIImage(named: "ic_placeholder") {
            view.makeToast("Please select thumbnail image")

            return false
        }
        return true
    }
    
    
    func UPLOD_PickSignature(images: UIImage,endpoint: String, type: String, typeimg: String, productId: [String], name: String) {
          UIApplication.startActivityIndicator()
            var parameters = [String:String]()

         let headers = [
          "Authorization":"Bearer " + AppDefault.accessToken,
          "Content-type":"multipart/form-data",
         "Content-Type":"application/json","Accept":"application/json",
         "Content-Disposition" :"form-data"
           ]

        var imgData = Data()
        let url =  AppConstants.API.videoManagement.absoluteString + endpoint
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
    
    
    
    
    func LanguageRender(){
        if LanguageManager.language == "ar"{
            
            productshowlbl.text = "productshow".pLocalized(lang: LanguageManager.language)
            titlelbl.text = "title".pLocalized(lang: LanguageManager.language)
            entervideotitletxt.attributedPlaceholder = NSAttributedString(string:"entervideotitle".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
            descriptiontxt.text = "description".pLocalized(lang: LanguageManager.language)
            entervideotitletxt.attributedPlaceholder = NSAttributedString(string:"entervideodescription".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
            
            
            
            pindescriptiontxt.text = "pindescription".pLocalized(lang: LanguageManager.language)
            selectvideothumbnaillbl.text = "selectthumbnail".pLocalized(lang: LanguageManager.language)
            streamatlbl.text = "streamat".pLocalized(lang: LanguageManager.language)
            connectfacbooklbl.text = "connectfacebook".pLocalized(lang: LanguageManager.language)
            connectyoutubelbl.text = "connectyoutube".pLocalized(lang: LanguageManager.language)
            selectproductsbtn.setTitle("selectproduct".pLocalized(lang: LanguageManager.language), for: .normal);
            nextbtn.setTitle("next".pLocalized(lang: LanguageManager.language), for: .normal)
            
            
            UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
        }
    }
    
    @IBAction func rootCheckBtnTapped(_ sender: Any) {
        if checkBtn.imageView?.image == UIImage(systemName: "square") {
            checkBtn.setImage(UIImage(systemName: "checkmark.square.fill"), for: .normal)
            pin = true
        }else  {
            checkBtn.setImage(UIImage(systemName: "square"), for: .normal)
            pin = false
        }
    }
    
    
    @IBAction func openGallery(_ sender: UIButton) {
        let imagePicker = UIImagePickerController()
        imagePicker.delegate = self
        imagePicker.sourceType = .photoLibrary
        present(imagePicker, animated: true, completion: nil)
    }
    
    @IBAction func nextBtnTapped(_ sender: UIButton) {
        if validation(){
            liveStreamAPI(productsId: productsIds, title: entervideotitletxt.text ?? "", token: AppDefault.accessToken, userId: AppDefault.userId ?? "", image: "", description: entervideodescriptiontxt.text ?? "", categories: ["",""], pin: pin)        }
       
    }
    
    @IBAction func selectProductBtnTapped(_ sender: UIButton) {
        let vc = SelectProductViewController.getVC(.main)
       
      self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
    
}

extension GOLIVE_VC : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return GetProductsData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SelectProductsTableViewCell", for: indexPath) as! SelectProductsTableViewCell
        let data = GetProductsData[indexPath.row]
        cell.productimage.pLoadImage(url: data.mainImage ?? "")
        cell.productname.text = data.productName
        cell.productDiscription.text = data.description
        cell.checkBtn.setImage(UIImage(systemName: "checkmark.square"), for: .normal)
        if data.onSale == true {
            cell.productPrice.text =  "SAR \(data.salePrice ?? 0)"
            cell.productPrice.textColor = .red
        }else {
            cell.productPrice.text =  "SAR \(data.regularPrice ?? 0)"
            cell.productPrice.textColor = .black
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let data = GetProductsData[indexPath.row]
        guard let cell = tableView.cellForRow(at: indexPath) as? SelectProductsTableViewCell
             else{
               return
             }
        if let indexToRemove = GetProductsData.firstIndex(where: { $0.productName == data.productName }) {
            // Pick the product at the specified index
            let selectedProduct = GetProductsData[indexToRemove]

            // Remove the product from the array
            GetProductsData.remove(at: indexToRemove)

            // Print or use the selected product as needed
            print("Selected Product: \(selectedProduct)")

            // Print or use the updated array without the selected product
            print("Updated Product Array: \(GetProductsData)")
        } else {
            print("Product with name '\(data.productName)' not found")
        }
        var hh = 110 * GetProductsData.count - 1
        
        scrollHeight.constant = CGFloat(800 + hh)
        
        selectProductTblV.reloadData()
        
   }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 110
    }
    
}



extension GOLIVE_VC : UIImagePickerControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
           if let pickedImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
               
               videoThumnailImage.image = pickedImage
               // Do something with the picked image
               // For example, you can display it in an UIImageView
               // imageView.image = pickedImage
           }
       
           picker.dismiss(animated: true, completion: nil)
       }

       func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
           picker.dismiss(animated: true, completion: nil)
       }
}
