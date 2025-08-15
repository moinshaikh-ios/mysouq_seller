//
//  updateVideo_VC.swift
//  Bazaar Ghar
//
//  Created by Developer on 21/02/2024.
//

import UIKit
import Alamofire

class updateVideo_VC: UIViewController,UIImagePickerControllerDelegate, UINavigationControllerDelegate,UITextFieldDelegate {
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var titlelbl: UILabel!
    @IBOutlet weak var entervideotitletxt: UITextField!
    @IBOutlet weak var descriptionlbl: UILabel!
    @IBOutlet weak var entervideodescriptiontxt: UITextField!
    @IBOutlet weak var entervideodescriptiontxtlbl: UITextField!
    @IBOutlet weak var selectthumbnaillbl: UILabel!
    @IBOutlet weak var selectvideolbl: UILabel!
    @IBOutlet weak var selectproductsbtn: UIButton!
    @IBOutlet weak var uploadvideobtn: UIButton!
    @IBOutlet weak var videoThumnailImage: UIImageView!
    @IBOutlet weak var selectProductTblV: UITableView!
    @IBOutlet weak var scrollHeight: NSLayoutConstraint!
    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    var videomanagementdata: VideomanagementResult?
    var GetProductsData: [ProductResult] = []
    var productsIds = [String]()
    var selImage : UIImage?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        entervideotitletxt.text = videomanagementdata?.title ?? ""
        entervideodescriptiontxt.text = videomanagementdata?.description ?? ""
        videoThumnailImage.pLoadImage(url: videomanagementdata?.thumbnail ?? "")
        selectProductTblV.dataSource = self
        selectProductTblV.delegate = self
        NotificationCenter.default.addObserver(self, selector: #selector(self.methodOfReceivedNotification(notification:)), name: Notification.Name("Productdata"), object: nil)
        entervideotitletxt.delegate = self

    }
    
    @objc func methodOfReceivedNotification(notification: Notification) {
        let productName = notification.userInfo?["data"] as? [ProductResult]
        //        let onSale = notification.userInfo?["onSale"] as? Bool
//        let active = notification.userInfo?["active"] as? Bool
//        print(productName)
        GetProductsData = productName ?? []
        
        let hh = 110 * GetProductsData.count - 1
        
        scrollHeight.constant = CGFloat(700 + hh)
        
        for i in GetProductsData {
            productsIds.append(i.id ?? "")
        }
        
        selectProductTblV.reloadData()
        
    }
    override func viewWillAppear(_ animated: Bool) {
        validation()
        
    }
    @IBAction func selectProductBtnTapped(_ sender: UIButton) {
        let vc = SelectProductViewController.getVC(.main)
       
      self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
    
    @IBAction func videoThumnailImagetapped(_ sender: Any) {
        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = .photoLibrary
        imagePicker.delegate = self
        present(imagePicker, animated: true, completion: nil)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let selectedImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            videoThumnailImage.image = selectedImage
            selImage = selectedImage
        }
        picker.dismiss(animated: true, completion: nil)
    }

    
    func uploadDataToServer(url: String, productId: [String], title: String, description: String, categoryId: String, image: UIImage) {
        let boundary = "Boundary-\(UUID().uuidString)"
        var body = Data()
        
        // Append productId
        body += "--\(boundary)\r\n".data(using: .utf8)!
        body += "Content-Disposition:form-data; name=\"productsId[]\"\r\n\r\n".data(using: .utf8)!
        body += "\(productId)\r\n".data(using: .utf8)!
        
        // Append title
        body += "--\(boundary)\r\n".data(using: .utf8)!
        body += "Content-Disposition:form-data; name=\"title\"\r\n\r\n".data(using: .utf8)!
        body += "\(title)\r\n".data(using: .utf8)!
        
        // Append description
        body += "--\(boundary)\r\n".data(using: .utf8)!
        body += "Content-Disposition:form-data; name=\"description\"\r\n\r\n".data(using: .utf8)!
        body += "\(description)\r\n".data(using: .utf8)!
        
        // Append categoryId
        body += "--\(boundary)\r\n".data(using: .utf8)!
        body += "Content-Disposition:form-data; name=\"categories[]\"\r\n\r\n".data(using: .utf8)!
        body += "\(categoryId)\r\n".data(using: .utf8)!
        
        // Append image
        if let imageData = image.jpegData(compressionQuality: 0.5) {
            body += "--\(boundary)\r\n".data(using: .utf8)!
            body += "Content-Disposition:form-data; name=\"photo\"; filename=\"image.jpg\"\r\n".data(using: .utf8)!
            body += "Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!
            body.append(imageData)
            body += "\r\n".data(using: .utf8)!
        }
        
        body += "--\(boundary)--\r\n".data(using: .utf8)!
        
        var request = URLRequest(url: URL(string: url)!, timeoutInterval: Double.infinity)
        request.httpMethod = "POST"
        request.addValue("Bearer \(AppDefault.accessToken)", forHTTPHeaderField: "Authorization")
        request.addValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        request.httpBody = body
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data else {
                print(String(describing: error))
                return
            }
            print(String(data: data, encoding: .utf8)!)
            DispatchQueue.main.async {
                self.navigationController?.popViewController(animated: true)
            }
        }
        task.resume()
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // Get the current text in the text field

            let currentText = entervideotitletxt.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 32  // Allow changes only if new length <= 16
        }
    func validation() -> Bool {
        if entervideotitletxt.text == "" {
            self.warningToast(message: "Enter Video Title")
            return false
        }
        else if entervideotitletxt.text?.count ?? 0 < 3 {
            self.warningToast(message: "Title must be Min 3 & Max 32 characters and contain only alphabets.")
            return false
        }
      
        
        
        return true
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
    @IBAction func updateVideoBtnTapped(_ sender: Any) {
        
        self.uploadDataToServer(url: AppConstants.API.videoManagement.absoluteString + "updatevideo/\(videomanagementdata?.id ?? "")" , productId: productsIds, title: entervideotitletxt.text ?? "", description: entervideodescriptiontxt.text ?? "", categoryId: "", image: videoThumnailImage.image!)
    }
}

extension updateVideo_VC : UITableViewDelegate, UITableViewDataSource {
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
            
            let selectedProduct = GetProductsData[indexToRemove]

            GetProductsData.remove(at: indexToRemove)
            print("Selected Product: \(selectedProduct)")
            print("Updated Product Array: \(GetProductsData)")
        } else {
            print("Product with name '\(data.productName ?? "")' not found")
        }
        let hh = 110 * GetProductsData.count - 1
        scrollHeight.constant = CGFloat(800 + hh)
        selectProductTblV.reloadData()
   }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 110
    }
    
}
