//
//  BankDetail_VC.swift
//  Bazaar Ghar
//
//  Created by Developer on 07/12/2023.
//

import UIKit
import Alamofire
import Foundation

class BankDetail_VC: UIViewController {
    @IBOutlet weak var uploadimgbtn: UIButton!
    @IBOutlet weak var backlbl: UILabel!
    @IBOutlet weak var frontlbl: UILabel!
    @IBOutlet weak var uploadCNIClbl: UILabel!
    @IBOutlet weak var bankdetaillbl: UILabel!
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var backbtn: UIButton!
    @IBOutlet weak var bankname: UITextField!
    @IBOutlet weak var accounttitle: UITextField!
    @IBOutlet weak var accountnumber: UITextField!
    @IBOutlet weak var cnicnumber: UITextField!

    @IBOutlet weak var editbtn: UIButton!
    @IBOutlet weak var updatebutton: UIButton!
    @IBOutlet weak var frontImage: UIImageView!
    @IBOutlet weak var backImage: UIImageView!

    @IBOutlet weak var updatebtnheight: NSLayoutConstraint!
    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    
    var isImage = String()
    var isFontImage = Bool()
    var isbackImage = Bool()
    var iisFontuploaded = Bool()
    var bankId = ""
    var isCreatedBank = false
    var sellerConfidentialDetailID:String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bankname.delegate = self
        accounttitle.delegate = self
        accountnumber.delegate = self
        cnicnumber.delegate = self
        mySwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
        getBankDetails()
    }
  
      func LanguageRender(){
          if LanguageManager.language == "ar"{
              backbtn.setImage(UIImage(systemName: "arrow.right"), for: .normal)
             }else{
                 backbtn.setImage(UIImage(systemName: "arrow.left"), for: .normal)
             }
          livelbl.text = "live".pLocalized(lang: LanguageManager.language)
          bankdetaillbl.text = "bankdetail".pLocalized(lang: LanguageManager.language)

          accounttitle.attributedPlaceholder = NSAttributedString(string:"accounttitle".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
          
          accountnumber.attributedPlaceholder = NSAttributedString(string:"accountnumber".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
          
          cnicnumber.attributedPlaceholder = NSAttributedString(string:"cnicnumber".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
          uploadCNIClbl.text = "uploadyourcnic".pLocalized(lang: LanguageManager.language)
          frontlbl.text = "front".pLocalized(lang: LanguageManager.language)
          backlbl.text = "back".pLocalized(lang: LanguageManager.language)
//          updatebutton.setTitle("update".pLocalized(lang: LanguageManager.language), for: .normal);

          uploadimgbtn.setTitle("uploadimage".pLocalized(lang: LanguageManager.language), for: .normal);
             UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
              UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left


      }
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }
    
    @IBAction func uploadImages(_ sender: Any) {
        if isCreatedBank == true {
            uploadBothImages()
        }else {
            if validationss() {
                createbankdetailapi(bankAccountNumber: accountnumber.text ?? "", bankAccountTitle: accounttitle.text ?? "", bankName: bankname.text ?? "", cnic_no: cnicnumber.text ?? "", seller: AppDefault.currentUser?.id ?? "")
            }
        }
    }
    
    func validationss() -> Bool {
        
        if let bankname = bankname.text, bankname.isEmpty || bankname.count < 3 {
            view.makeToast("Please enter a valid Bank Name (at least 3 characters)")
            return false
        }
        
        if let accounttilte = accounttitle.text, accounttilte.isEmpty || accounttilte.count < 3 {
            view.makeToast("Please enter a valid Account Title (at least 3 characters)")
            return false
        }
        
        if let accountNumber = accountnumber.text, accountNumber.isEmpty || accountNumber.count < 3 {
            view.makeToast("Please enter a valid accountNumber (at least 3 characters)")
            return false
        }
        if let cnicNumber = cnicnumber.text, cnicNumber.isEmpty || cnicNumber.count < 20 {
            view.makeToast("Please enter a valid cnicNumber (at least 20 characters)")
            return false
        }
        
        if frontImage.image == nil {
            view.makeToast("Please select an Front image")
            return false
        }
        if backImage.image == nil {
            view.makeToast("Please select an Back image")
            return false
        }
        
        return true
    }

    
    @IBAction func addbackbtn(_ sender: Any) {
        isImage = "back"
        self.isbackImage = true
                let imagePicker = UIImagePickerController()
                imagePicker.delegate = self
                imagePicker.sourceType = .photoLibrary
                imagePicker.allowsEditing = false
                present(imagePicker, animated: true, completion: nil)
    }
    
    @IBAction func addfrontbtn(_ sender: Any) {
        isImage = "front"
        self.isFontImage = true
                let imagePicker = UIImagePickerController()
                imagePicker.delegate = self
                imagePicker.sourceType = .photoLibrary
                imagePicker.allowsEditing = false
        present(imagePicker, animated: true, completion: nil)
    }
    
    @IBAction func editdetailbtn(_ sender: Any) {
        updatebutton.isHidden = false
        updatebtnheight.constant = 45
        self.bankname.isEnabled = true
        self.accounttitle.isEnabled = true
        self.accountnumber.isEnabled = true
        self.cnicnumber.isEnabled = true
    }
    
    @IBAction func updatebtn(_ sender: Any) {
        if isCreatedBank == true {
            updatebankdetailapi(id: sellerConfidentialDetailID ?? "", bankName:bankname.text ?? "",cnic_no:cnicnumber.text ?? "",bankAccountTitle:accounttitle.text ?? "",bankAccountNumber:accountnumber.text ?? "")
        }else {
            createbankdetailapi(bankAccountNumber: accountnumber.text ?? "", bankAccountTitle: accounttitle.text ?? "", bankName: bankname.text ?? "", cnic_no: cnicnumber.text ?? "", seller: AppDefault.currentUser?.sellerDetail?.seller ?? "")
        }
        self.view.endEditing(true)

    }
}

// MARK: - UIImagePickerControllerDelegates
extension BankDetail_VC: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let pickedImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            if isImage == "front"{
                frontImage.image = pickedImage
            }else {
                backImage.image = pickedImage
            }
        }
        picker.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}

// MARK: - UITextFieldDelegates
extension BankDetail_VC: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == bankname{
            let currentText = bankname.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 32
        }else if textField == accounttitle {
            let currentText = accounttitle.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 32
        }else if textField == accountnumber {
            let currentText = accountnumber.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 20
        }
        else{
            let currentText = cnicnumber.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 20
        }
        return true
    }
}

// MARK: - API Here
extension BankDetail_VC {
    private func createbankdetailapi(bankAccountNumber:String,bankAccountTitle:String,bankName:String,cnic_no:String,seller:String){
        APIServices.createbankdetails(bankAccountNumber: bankAccountNumber, bankAccountTitle: bankAccountTitle, bankName: bankName, cnic_no: cnic_no, seller: seller){[weak self] data in
            switch data{
            case .success(let res):
                self?.bankId = res.id ?? ""
                self?.uploadBothImages()
//                self?.uploadimage()
                self?.view.makeToast("Bank Created Succsessfully")
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    self?.navigationController?.popViewController(animated: true)
                }
               case .failure(let error):
                print(error)
            }
        }
    }
    
    func uploadBothImages() {
        guard let frontImageData = frontImage.image?.jpegData(compressionQuality: 0.7),
              let backImageData = backImage.image?.jpegData(compressionQuality: 0.7) else {
            print("One or both images are missing.")
            return
        }
        
        let endpoint = "sellerConfidentialDetail"
        let url = AppConstants.API.baseURL.absoluteString + endpoint + "/" + bankId
        
        let headers = [
            "Authorization": "Bearer " + AppDefault.accessToken,
            "Content-type": "multipart/form-data",
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Content-Disposition": "form-data"
        ]
        
        UIApplication.startActivityIndicator()
        
        Alamofire.upload(
            multipartFormData: { multipartFormData in
                // Upload front image
                multipartFormData.append(frontImageData, withName: "cnicFront", fileName: "cnicFront.jpeg", mimeType: "image/jpeg")
                // Upload back image
                multipartFormData.append(backImageData, withName: "cnicBack", fileName: "cnicBack.jpeg", mimeType: "image/jpeg")
            },
            usingThreshold: UInt64.init(),
            to: url,
            method: .post,
            headers: headers,
            encodingCompletion: { result in
                UIApplication.stopActivityIndicator()
                switch result {
                case .success(let upload, _, _):
                    upload.validate(statusCode: 200..<500)
                        .responseJSON { response in
                            if let error = response.error {
                                self.view.makeToast(error.localizedDescription)
                            } else {
                                if self.isCreatedBank == true {
                                    self.view.makeToast("Upload Successful")
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                                        self.navigationController?.popViewController(animated: true)
                                    }
                                }
                                
                            }
                        }
                case .failure(let encodingError):
                    print("Upload failed: \(encodingError.localizedDescription)")
                    self.view.makeToast("Upload Failed")
                }
            }
        )
    }
    
    private func updatebankdetailapi(id:String,bankName: String, cnic_no: String, bankAccountTitle: String, bankAccountNumber: String){
        APIServices.updatebankdetails(id:id,bankName:bankName, cnic_no: cnic_no, bankAccountTitle: bankAccountTitle, bankAccountNumber: bankAccountNumber){[weak self] data in
            switch data{
            case .success(let res):
//                self?.bankId = res.id ?? ""
//                self?.uploadimage()
                self?.view.makeToast("Update Sucsessfully")
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    self?.navigationController?.popViewController(animated: true)
                }
               case .failure(let error):
                print(error)
            }
        }
    }
    
    private func getBankDetails(){
        APIServices.bankDetails(){[weak self] data in
            switch data{
            case .success(let res):
                if res.bankName == nil {
                    self?.editbtn.isHidden = true
                    self?.updatebutton.isHidden = true
                    self?.updatebtnheight.constant = 0
                    self?.uploadimgbtn.setTitle("Create Bank Detail", for: .normal)
                    self?.isCreatedBank = false
                }else {
                    self?.editbtn.isHidden = false
                    self?.updatebutton.isHidden = true
                    self?.updatebtnheight.constant = 0
                    self?.uploadimgbtn.setTitle("Upload Image", for: .normal)
                    self?.isCreatedBank = true
                    self?.updatebutton.setTitle("Update Bank Detail", for: .normal)
                    self?.bankname.text = res.bankName
                    self?.accounttitle.text = res.bankAccountTitle
                    self?.accountnumber.text = res.bankAccountNumber
                    self?.cnicnumber.text = res.cnicNo
                    self?.bankname.isEnabled = false
                    self?.accounttitle.isEnabled = false
                    self?.accountnumber.isEnabled = false
                    self?.cnicnumber.isEnabled = false
                    self?.bankId = res.id ?? ""
                    self?.frontImage.pLoadImage(url: res.cnicFront ?? "")
                    self?.backImage.pLoadImage(url: res.cnicBack ?? "")
                    self?.sellerConfidentialDetailID = res.id ?? ""
                }
               case .failure(let error):
                if error == "OK" {
                    self?.editbtn.isHidden = true
                    self?.updatebutton.isHidden = true
                    self?.updatebtnheight.constant = 0
                    self?.isCreatedBank = false
                    self?.uploadimgbtn.setTitle("Create Bank Detail", for: .normal)
                }else {
                    self?.view.makeToast(error)
                }
 
            }
        }
    }
}
