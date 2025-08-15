//
//  uploadVideo_VC.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 06/10/2023.
//

import UIKit
import MobileCoreServices
import Alamofire
import AVFoundation
import SwiftCommonTools2

import UniformTypeIdentifiers


class uploadVideo_VC: UIViewController {
    
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var entervideotitletxtlbl: UITextField!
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
    @IBOutlet weak var selectVideoImgView: UIImageView!
    
    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    
    var GetProductsData: [ProductResult] = []
    var productsIds = [String]()
    
    
    var isOpen = String()
    var videoData = Data()
    var imgPath = String()
    var videoUrl = String()
    var tencentvideoUrl = String()
    override func viewDidLoad() {
        super.viewDidLoad()
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.methodOfReceivedNotification(notification:)), name: Notification.Name("Productdata"), object: nil)
        mySwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)
        
        
    }
    
    
    
    func validation() -> Bool {
        if entervideotitletxtlbl.text == "" {
            Utility().warningToast(message: "Enter Video Title")
            return false
        }
        else if entervideotitletxtlbl.text?.count ?? 0 < 3 {
            Utility().warningToast(message: "Title must be Min 3 & Max 50 characters and contain only alphabets.")
            return false
        } else if  videoThumnailImage.tag == 0  {
            Utility().warningToast(message: "Please select thumbnail image.")
            return false
        }else if selectVideoImgView.tag == 0  {
            Utility().warningToast(message: "Please select video.")
            return false
        }else if GetProductsData.count < 1 {
            Utility().warningToast(message: "Please select produts.")
            return false
        }
        
        return true
    }
    
    
    @IBAction func switchChanged(_ sender: UISwitch) {
        if sender.isOn {
            let vc = GOLIVE_VC.getVC(.main)
            self.navigationController?.pushViewController(vc, animated: false)
        }
    }
    
    @objc func methodOfReceivedNotification(notification: Notification) {
        let productName = notification.userInfo?["data"] as? [ProductResult]
        //        let onSale = notification.userInfo?["onSale"] as? Bool
        //        let active = notification.userInfo?["active"] as? Bool
        //        print(productName)
        GetProductsData = productName ?? []
        
        var hh = 110 * GetProductsData.count - 1
        
        scrollHeight.constant = CGFloat(500 + hh)
        
        for i in GetProductsData {
            productsIds.append(i.id ?? "")
        }
        
        selectProductTblV.reloadData()
        
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        //        LanguageRender()
        entervideotitletxtlbl.delegate = self
    }
    
    func LanguageRender(){
        if LanguageManager.language == "ar"{
            livelbl.text = "live".pLocalized(lang: LanguageManager.language)
            
            
//            titlelbl.text = "title".pLocalized(lang: LanguageManager.language)
            entervideotitletxtlbl.attributedPlaceholder = NSAttributedString(string:"entervideotitle".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
            descriptionlbl.text = "description".pLocalized(lang: LanguageManager.language)
            entervideodescriptiontxtlbl.attributedPlaceholder = NSAttributedString(string:"entervideodescription".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
            selectthumbnaillbl.text = "selectthumbnail".pLocalized(lang: LanguageManager.language)
            selectvideolbl.text = "selectvideo".pLocalized(lang: LanguageManager.language)
        }
    }
    
    func uploadVideo(videoPaths:String,userID: String, signature: String) {
        
        
        guard let publisher = TXUGCPublish(userID: userID) else {
            Log.e("视频上传服务启动失败……")
            return
        }
        let param = TXPublishParam()
        param.videoPath = videoPaths
        param.signature = signature
        param.enableHTTPS = true
        param.enableResume = true
                publisher.delegate = self
        let resultCode = publisher.publishVideo(param)
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(AppDefault.accessToken)",
            "Content-Type": "multipart/form-data"
        ]
        
        if resultCode == 0 {
            Log.e("视频上传失败retCode = \(resultCode)")
            
        }
        
       
        
        
        
        
    }
    
    func uploadimageAndVideo(){
        if validation() {
            
            
            
            self.getsinatureToken(token: AppDefault.accessToken)
            
            
            
            
            
            
        }
        
        //            self.UPLOD_PickSignature(images: self.videoThumnailImage.image!, endpoint: "vod/save-upload-video", type: "mainImage", typeimg: "mainImage.jpeg", productId: "self.productID", name:  "mainImage")
        //            var ids = [String]()
        //            for i in GetProductsData {
        //                ids.append(i.id ?? "")
        //            }
        //        uploadMedia(file: self.videoData, endpoint: "products", type: "video", mediaType: "video/mp4", productId: ids, name: "productVideo")
        
    }
    
    func selectVideo() {
        let imagePicker = UIImagePickerController()
        imagePicker.delegate = self
        imagePicker.sourceType = .photoLibrary
        imagePicker.mediaTypes = [kUTTypeMovie as String] // Allow only videos
        present(imagePicker, animated: true, completion: nil)
    }
    
    //    func UPLOD_PickSignature(images: UIImage,endpoint: String, type: String, typeimg: String, productId: String, name: String) {
    //          UIApplication.startActivityIndicator()
    //            var parameters = [String:String]()
    //
    //         let headers = [
    //          "Authorization":"Bearer " + AppDefault.accessToken,
    //          "Content-type":"multipart/form-data",
    //         "Content-Type":"application/json","Accept":"application/json",
    //         "Content-Disposition" :"form-data"
    //           ]
    //
    //        var imgData = Data()
    //        let url =  AppConstants.API.videoManagement.absoluteString + endpoint  //+ "/" + productId
    //        imgData = images.jpegData(compressionQuality: 0.7)!
    //        Alamofire.upload(multipartFormData: { multipartFormData in
    //       //Parameter for Upload files
    //       multipartFormData.append(imgData, withName: name,fileName: typeimg , mimeType: "image/jpeg")
    //       for (key, value) in parameters
    //       {
    //       multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
    //        }
    //        }, usingThreshold:UInt64.init(),
    //      to: url, //URL Here
    //      method: .post,
    //       headers: headers, //pass header dictionary here
    //      encodingCompletion: { (result) in
    //      switch result {
    //       case .success(let upload, _, _):
    //           upload
    //            .validate(statusCode: 200 ..< 300)
    //            .response { response in
    //                if let error = response.error {
    //                    UIApplication.stopActivityIndicator()
    //                    self.view.makeToast(error.localizedDescription)
    //                } else {
    //
    //                        UIApplication.stopActivityIndicator()
    ////                        self.uploadimage()
    //                    self.view.makeToast("success")
    //
    //
    //
    //                }
    //        }
    //      break
    //      case .failure(let encodingError):
    //        UIApplication.stopActivityIndicator()
    //
    //     print("the error is  : \(encodingError.localizedDescription)")
    //       break
    //      }
    //     })
    //   }
    
    // Updated uploadImage function with better error handling
    func uploadImage(streamingUrl: String, videoTitle: String, token: String, imgPath: String, productId: String, headers: HTTPHeaders, completion: @escaping (Result<String>) -> Void) {
        let url = AppConstants.API.videoManagement.absoluteString + "vod/save-upload-video"
        
        // Check file size before uploading (add this check)
        let fileManager = FileManager.default
        do {
            let attributes = try fileManager.attributesOfItem(atPath: imgPath)
            if let fileSize = attributes[.size] as? NSNumber {
                let maxSize: Int64 = 50 * 1024 * 1024 // 50MB limit (adjust as needed)
                if fileSize.int64Value > maxSize {
                    completion(.failure(NSError(domain: "FileTooLarge", code: 413, userInfo: [NSLocalizedDescriptionKey: "File size exceeds maximum allowed limit"])))
                    return
                }
            }
        } catch {
            completion(.failure(error))
            return
        }
        
        // Rest of your existing upload code...
        let parameters: [String: String] = [
            "title": videoTitle,
            "token": token,
            "productsId[0]": productId,
            "streamingUrl": streamingUrl,
            "videoType": "reel",
            "duration": "60"
        ]
        
        let fileURL = URL(fileURLWithPath: imgPath)
        
        guard let urlRequest = try? URLRequest(url: url, method: .post, headers: headers) else {
            completion(.failure(NSError(domain: "InvalidURLRequest", code: -1, userInfo: nil)))
            return
        }
        
        Alamofire.upload(
            multipartFormData: { multipartFormData in
                // Append text parameters
                for (key, value) in parameters {
                    if let data = value.data(using: .utf8) {
                        multipartFormData.append(data, withName: key)
                    }
                }

                // Append image file
                multipartFormData.append(fileURL, withName: "photo", fileName: fileURL.lastPathComponent, mimeType: "image/jpeg")
            },
            with: urlRequest,
            encodingCompletion: { result in
                switch result {
                case .success(let upload, _, _):
                    upload
                        .uploadProgress { progress in
                            let percent = progress.fractionCompleted * 100
                            print("Upload progress: \(percent)%")
                        }
                        .validate(statusCode: 200..<300)
                        .responseData { response in
                            if let error = response.error {
                                if let statusCode = response.response?.statusCode, statusCode == 413 {
                                    completion(.failure(NSError(domain: "FileTooLarge", code: 413, userInfo: [
                                        NSLocalizedDescriptionKey: "The file is too large. Please choose a smaller file."
                                    ])))
                                } else {
                                    completion(.failure(error))
                                }
                            } else if let data = response.data, let responseString = String(data: data, encoding: .utf8) {
                                completion(.success(responseString))
                            } else {
                                completion(.failure(NSError(domain: "InvalidResponse", code: -1, userInfo: nil)))
                            }
                        }

                case .failure(let encodingError):
                    completion(.failure(encodingError))
                }
            }
        )
    }
    
    //    func uploadVideo(videoTitle: String, token: String, videoData: Data, productId: [String], headers: HTTPHeaders, completion: @escaping (Result<String>) -> Void) {
    //        let url = AppConstants.API.videoManagement.absoluteString + "vod/save-upload-video/\(AppDefault.userId ?? "")"
    //
    //        // Parameters to be sent in the multipart request
    //        var parameters: [String: Any] = [
    //            "title": videoTitle,
    //            "token": AppDefault.accessToken
    //        ]
    //
    //        // Add each productId as a separate key-value pair
    //        for (index, id) in productId.enumerated() {
    //            parameters["productsId[\(index)]"] = id
    //        }
    //
    //        // Alamofire upload for video
    //        Alamofire.upload(
    //            multipartFormData: { multipartFormData in
    //                // Add text parameters
    //                for (key, value) in parameters {
    //                    if let valueString = value as? String {
    //                        multipartFormData.append(valueString.data(using: .utf8)!, withName: key)
    //                    } else if let valueArray = value as? [String] {
    //                        for (index, item) in valueArray.enumerated() {
    //                            multipartFormData.append(item.data(using: .utf8)!, withName: "\(key)[\(index)]")
    //                        }
    //                    }
    //                }
    //
    //                // Add video data as file
    //                multipartFormData.append(videoData, withName: "photo", fileName: "video.mp4", mimeType: "video/mp4")
    //            },
    //            to: url,
    //            method: .post,
    //            headers: headers,
    //            encodingCompletion: { result in
    //                switch result {
    //                case .success(let upload, _, _):
    //                    upload
    //                        .validate(statusCode: 200..<300) // Validate success status codes (200-299)
    //                        .response { response in
    //                            if let error = response.error {
    //                                // Stop the activity indicator on error
    //                                UIApplication.stopActivityIndicator()
    //                                print("Error: \(error.localizedDescription)")
    //                                completion(.failure(error))
    //                            } else {
    //                                // Stop the activity indicator on success
    //                                UIApplication.stopActivityIndicator()
    //                                if let responseData = response.data, let responseString = String(data: responseData, encoding: .utf8) {
    //                                    // Handle successful response
    //                                    completion(.success(responseString))
    //                                }
    //                            }
    //                        }
    //                case .failure(let encodingError):
    //                    // Handle failure in encoding the request
    //                    UIApplication.stopActivityIndicator()
    //                    print("Error: \(encodingError.localizedDescription)")
    //                    completion(.failure(encodingError))
    //                }
    //            }
    //        )
    //    }
    
    
    
    
    
    func uploadMedia(file: Data, endpoint: String, type: String, mediaType: String, productId: [String], name: String) {
        UIApplication.startActivityIndicator()
        
        var parameters = [String: String]()
        
        let headers = [
            "Authorization": "Bearer " + AppDefault.accessToken,
            "Content-type": "multipart/form-data",
            "Content-Type": "application/json",
            "Accept": "application/json",
            "Content-Disposition": "form-data"
        ]
        
        let url = AppConstants.API.videoManagement.absoluteString + endpoint
        
        Alamofire.upload(
            multipartFormData: { multipartFormData in
                // Add parameters
                for (key, value) in parameters {
                    multipartFormData.append(value.data(using: .utf8)!, withName: key)
                }
                
                // Add media file (image or video)
                multipartFormData.append(file, withName: name, fileName: type, mimeType: mediaType)
            },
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
                                // Handle successful response
                            }
                        }
                case .failure(let encodingError):
                    UIApplication.stopActivityIndicator()
                    print("Error: \(encodingError.localizedDescription)")
                }
            }
        )
    }
    
    private func getsinatureToken(token:String){
        APIServices.signatureTokenApi(token: token){[weak self] data in
            switch data{
            case .success(let res):
                self?.uploadVideo(videoPaths:  self?.videoUrl ?? "" , userID: res.user?.id ?? "", signature: res.result ?? "")
                print(res)
            case .failure(let error):
                print(error)
            }
        }
    }
    
    
    
    @IBAction func selectThumbnailBtnTapped(_ sender: Any) {
        isOpen = "gallary"
        let imagePicker = UIImagePickerController()
        imagePicker.delegate = self
        imagePicker.sourceType = .photoLibrary
        present(imagePicker, animated: true, completion: nil)
    }
    
    @IBAction func selectVideoBtnTapped(_ sender: Any) {
        isOpen = "video"
        selectVideo()
    }
    
    @IBAction func uploadVideoBtnTapped(_ sender: Any) {
        uploadimageAndVideo()
    }
    
    @IBAction func selectProductBtnTapped(_ sender: UIButton) {
        let vc = SelectProductViewController.getVC(.main)
        
        self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
    func generateThumbnail(from videoURL: URL, completion: @escaping (UIImage?) -> Void) {
        let asset = AVAsset(url: videoURL)
        let generator = AVAssetImageGenerator(asset: asset)
        
        // Set the time to generate the thumbnail (e.g., at 1 second)
        let time = CMTimeMakeWithSeconds(1.0, preferredTimescale: 600)
        
        generator.generateCGImagesAsynchronously(forTimes: [NSValue(time: time)]) { _, image, _, _, _ in
            guard let cgImage = image else {
                completion(nil)
                return
            }
            let thumbnail = UIImage(cgImage: cgImage)
            completion(thumbnail)
        }
    }
    
    



    
    
}

extension uploadVideo_VC : UITableViewDelegate, UITableViewDataSource {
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
            AppDefault.SelectedProductResultData = GetProductsData
        } else {
            print("Product with name '\(data.productName ?? "")' not found")
        }
        let hh = 110 * GetProductsData.count - 1
        
        scrollHeight.constant = CGFloat(500 + hh)
        
        selectProductTblV.reloadData()
        
   }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 110
    }
    
}

extension uploadVideo_VC : UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // Get the current text in the text field

            let currentText = entervideotitletxtlbl.text ?? ""
            let newLength = currentText.count + string.count - range.length
            return newLength <= 50  // Allow changes only if new length <= 16
        }
    
}

extension uploadVideo_VC : UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        picker.dismiss(animated: true, completion: nil)
        
        if isOpen == "video" {
            guard let mediaType = info[.mediaType] as? String,
                  mediaType == kUTTypeMovie as String,
                  let originalURL = info[.mediaURL] as? URL else {
                print("Invalid video selection")
                return
            }

            // Step 1: Convert MOV to MP4
            convertToMP4(movURL: originalURL) { result in
                DispatchQueue.main.async {
                    switch result {
                    case .success(let mp4URL):
                        print("Converted to MP4: \(mp4URL)")
                        // Step 2: Compress MP4
                        self.compressVideo(inputURL: mp4URL) { compressionResult in
                            DispatchQueue.main.async {
                                switch compressionResult {
                                case .success(let compressedURL):
                                    print("Compressed Video URL: \(compressedURL)")
                                    self.videoUrl = compressedURL.path
                                    do {
                                        self.videoData = try Data(contentsOf: compressedURL)
                                    } catch {
                                        print("Error converting video to data: \(error.localizedDescription)")
                                    }
                                case .failure(let error):
                                    print("Video compression failed: \(error.localizedDescription)")
                                }
                            }
                        }
                    case .failure(let error):
                        print("MP4 conversion failed: \(error.localizedDescription)")
                    }
                }
            }

            // Generate thumbnail from original URL (or use mp4URL if you prefer)
            generateThumbnail(from: originalURL) { thumbnail in
                DispatchQueue.main.async {
                    self.selectVideoImgView.image = thumbnail
                    self.selectVideoImgView.tag = 1
                }
            }

        } else {
            if let pickedImage = info[.originalImage] as? UIImage {
                videoThumnailImage.image = pickedImage
                videoThumnailImage.tag = 1
                
                // Resize first
                let resizedImage = resizeImage(pickedImage, targetSize: CGSize(width: 1024, height: 1024)) ?? pickedImage
                
                // Then compress
                if let compressedData = compressImage(resizedImage, compressionQuality: 0.3) {
                    let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString).appendingPathExtension("jpg")
                    try? compressedData.write(to: tempURL)
                    self.imgPath = tempURL.path
                    
                    // Optional: Log the final size
                    if let attributes = try? FileManager.default.attributesOfItem(atPath: self.imgPath),
                       let fileSize = attributes[.size] as? Int64 {
                        print("Final compressed image size: \(Double(fileSize) / 1024.0) KB")
                    }
                }
            }
        }
    }

    func resizeImage(_ image: UIImage, targetSize: CGSize) -> UIImage? {
        let size = image.size

        let widthRatio  = targetSize.width  / size.width
        let heightRatio = targetSize.height / size.height

        let scaleFactor = min(widthRatio, heightRatio)

        let newSize = CGSize(width: size.width * scaleFactor, height: size.height * scaleFactor)

        UIGraphicsBeginImageContextWithOptions(newSize, false, 1.0)
        image.draw(in: CGRect(origin: .zero, size: newSize))
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()

        return newImage
    }
    
    
    func compressVideo(inputURL: URL, completion: @escaping (Result<URL>) -> Void) {
        let asset = AVAsset(url: inputURL)
        guard let exportSession = AVAssetExportSession(asset: asset, presetName: AVAssetExportPresetMediumQuality) else {
            completion(.failure(NSError(domain: "ExportSessionError", code: -1, userInfo: nil)))
            return
        }
        
        let outputURL = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString).appendingPathExtension("mp4")
        
        exportSession.outputURL = outputURL
        exportSession.outputFileType = .mp4
        exportSession.shouldOptimizeForNetworkUse = true
        
        exportSession.exportAsynchronously {
            switch exportSession.status {
            case .completed:
                completion(.success(outputURL))
            case .failed:
                completion(.failure(exportSession.error ?? NSError(domain: "ExportFailed", code: -1, userInfo: nil)))
            case .cancelled:
                completion(.failure(NSError(domain: "ExportCancelled", code: -1, userInfo: nil)))
            default:
                completion(.failure(NSError(domain: "ExportUnknown", code: -1, userInfo: nil)))
            }
        }
    }
    
    enum VideoConversionResult {
        case success(URL)
        case failure(Error)
    }

    func convertToMP4(movURL: URL, completion: @escaping (VideoConversionResult) -> Void) {
        let asset = AVAsset(url: movURL)
        guard let exportSession = AVAssetExportSession(asset: asset, presetName: AVAssetExportPresetMediumQuality) else {
            completion(.failure(NSError(domain: "ExportSessionInitialization", code: -1, userInfo: nil)))
            return
        }

        let outputURL = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString).appendingPathExtension("mp4")

        exportSession.outputURL = outputURL
        exportSession.outputFileType = .mp4
        exportSession.shouldOptimizeForNetworkUse = true

        exportSession.exportAsynchronously {
            switch exportSession.status {
            case .completed:
                completion(.success(outputURL))
            case .failed:
                completion(.failure(exportSession.error ?? NSError(domain: "ExportFailed", code: -1, userInfo: nil)))
            case .cancelled:
                completion(.failure(NSError(domain: "ExportCancelled", code: -1, userInfo: nil)))
            default:
                completion(.failure(NSError(domain: "ExportUnknown", code: -1, userInfo: nil)))
            }
        }
    }

    func compressImage(_ image: UIImage, compressionQuality: CGFloat = 0.5) -> Data? {
        return image.jpegData(compressionQuality: compressionQuality)
    }
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            picker.dismiss(animated: true, completion: nil)
        }
}

extension uploadVideo_VC: TXVideoPublishListener {

    func onPublishProgress(_ uploadBytes: Int, totalBytes: Int) {
        Log.i("视频上传进度uploadBytes=\(uploadBytes); totalBytes=\(totalBytes)")
        let progress = uploadBytes * 100 / totalBytes
        self.selectthumbnaillbl.text = "\(progress)%"
    }

    func onPublishComplete(_ result: TXPublishResult!) {
        if let result = result {
//            self.videoID = result.videoId
            let des = "retCode=\(result.retCode), msg=\(result.descMsg ?? "")"
            let videourl = result.videoId
            let des2 = "videoId=\(result.videoId ?? ""), videoURL=\(result.videoURL ?? "")"
            if(videourl != ""){
                tencentvideoUrl = result.videoURL
                let headers: HTTPHeaders = [
                    "Authorization": "Bearer \(AppDefault.accessToken)",
                    "Content-Type": "multipart/form-data"
                ]
                self.uploadImage(streamingUrl:tencentvideoUrl,videoTitle: entervideotitletxtlbl.text ?? "", token: AppDefault.accessToken, imgPath: self.imgPath, productId: GetProductsData[0].id ?? "", headers: headers) { result in
                    switch result {
                    case .success(let response):
                        print("Upload successful: \(response)")
                        self.view.makeToast("Upload successful")

                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                            self.navigationController?.popViewController(animated: false)
                        }

                    case .failure(let error):
                        print("Upload failed: \(error.localizedDescription)")
                        self.view.makeToast(error.localizedDescription)
                    }
                    
                }
            }
            Log.i("视频发布成功:\(des),\(des2)")
        }
    }

    func onPublishEvent(_ evt: [AnyHashable: Any]!) {
        Log.i("视频发布事件： ", evt!)
    }
}


