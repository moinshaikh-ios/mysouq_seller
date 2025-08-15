//
//  Singleproduct_VC.swift
//  Bazaar Ghar
//
//  Created by Developer on 14/12/2023.
//

import UIKit

class Singleproduct_VC: UIViewController {
    @IBOutlet weak var descriptionlbl: UILabel!
    @IBOutlet weak var backbtn: UIButton!
    @IBOutlet weak var activeview: UIView!
    @IBOutlet weak var pricelbl: UILabel!
   
    @IBOutlet weak var productvideolbl: UILabel!
    @IBOutlet weak var varaitionlbl: UILabel!
    @IBOutlet weak var productimage: UIImageView!
    @IBOutlet weak var activelbl: UILabel!
    
    @IBOutlet weak var addnewvariantlbl: UILabel!

    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var salepricelbl: UILabel!
    @IBOutlet weak var varientstblview: UITableView!
    @IBOutlet weak var descriptiontxt: UILabel!
    @IBOutlet weak var saleprice: UILabel!
    @IBOutlet weak var price: UILabel!
    @IBOutlet weak var productname: UILabel!
    @IBOutlet weak var galaryImagesCollectionView: UICollectionView!
    @IBOutlet weak var productVideoImage: UIImageView!
    @IBOutlet weak var productVideoView: NSLayoutConstraint!
    @IBOutlet weak var scrollHeight: NSLayoutConstraint!
    @IBOutlet weak var galleryimglbl: UILabel!
    @IBOutlet weak var galleryimgcollectviewheight: NSLayoutConstraint!
    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    var pricingData: [PricingResponse]? {
        didSet {
            let gp = getGrandTotal(price: "\(singelProductResponse?.regularPrice ?? 0)")
              self.price.text = "SAR \(gp)"
//            price.text = "SAR \(singelProductResponse?.regularPrice ?? 0)"
            if singelProductResponse?.onSale == true {
                salepricelbl.isHidden = false
                saleprice.isHidden = false
                let gsp = getGrandTotal(price: "\(singelProductResponse?.salePrice ?? 0)")
                self.saleprice.text = "SAR \(gsp)"
            }else {
                salepricelbl.isHidden = true
                saleprice.isHidden = true
                self.saleprice.text = "SAR 0.0"
            }

//            saleprice.text = "SAR \(singelProductResponse?.salePrice ?? 0)"
        }
    }

    var singelProductResponse: ProductResult? {
        didSet {
            productimage.pLoadImage(url: singelProductResponse?.mainImage ?? "")
            productname.text = singelProductResponse?.productName ?? ""
            descriptiontxt.text = singelProductResponse?.description?.htmlToString().withoutHtml ?? ""
      
            
            if singelProductResponse?.active == true {
                activelbl.text = "Active"
                activeview.backgroundColor = UIColor(hex: "#7AC141")
            } else{
                activelbl.text = "Inactive"
                activeview.backgroundColor = UIColor(hex: "#FF8319")

            }
            if singelProductResponse?.gallery?.count == 0{
                galleryimglbl.isHidden = true
                galleryimgcollectviewheight.constant = 0
            }else{
                galleryimglbl.isHidden = false
                galleryimgcollectviewheight.constant = 230
                scrollHeight.constant = 800 + 230
            }
            if singelProductResponse?.videoURL == nil {
                productVideoView.constant = 0
            }else {
                scrollHeight.constant = scrollHeight.constant + 150
                productVideoView.constant = 150
                if let videoURL = URL(string: singelProductResponse?.videoURL ?? "") {
                    Utility().generateThumbnail(for: videoURL) { thumbnailImage in
                        if let thumbnailImage = thumbnailImage {
                            // Use the thumbnail image
                            self.productVideoImage.image = thumbnailImage
                        } else {
                            print("Failed to obtain thumbnail image")
                        }
                    }
                }
            }

            if singelProductResponse?.variants?.count ?? 0 > 0 {
                for i in singelProductResponse?.variants ?? [] {
                    if i.selectedAttributes?.count ?? 0 > 0 {
                        scrollHeight.constant = scrollHeight.constant + 390
                    }else {
                        scrollHeight.constant = scrollHeight.constant + 300
                    }
                }
            }
            galaryImagesCollectionView.reloadData()
            varientstblview.reloadData()
        }
    }
    var selectedImages: [UIImage] = []

    var productId: String?
    override func viewDidLoad() {
        super.viewDidLoad()
        varientstblview.dataSource = self
        varientstblview.delegate = self
        // Do any additional setup after loading the view.
        
        mySwitch.addTarget(self, action: #selector(switchChangedlive(_:)), for: .valueChanged)
        
        // Create and add the tap gesture recognizer
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(showImagePreview))
        productimage.isUserInteractionEnabled = true
        productimage.addGestureRecognizer(tapGesture)
                                          
    }
    @objc func showImagePreview(_ sender: UITapGestureRecognizer) {
        // Ensure the image exists
        guard let image = productimage.image else {
            print("No image found!")
            return
        }
        
        // Create a new view controller for the image preview
        let imagePreviewVC = UIViewController()
        
        // Create a dimmed background view
        let backgroundView = UIView(frame: imagePreviewVC.view.bounds)
        backgroundView.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        imagePreviewVC.view.addSubview(backgroundView)
        
        // Create a container view to hold the scroll view
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: self.view.frame.width, height: 400))
        containerView.center = imagePreviewVC.view.center
        containerView.backgroundColor = .clear
        imagePreviewVC.view.addSubview(containerView)
        
        // Create the scroll view to allow zooming
        let scrollView = UIScrollView(frame: CGRect(x: 0, y: 0, width: self.view.frame.width, height: 400))
        scrollView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        scrollView.delegate = self
        scrollView.minimumZoomScale = 1.0
        scrollView.maximumZoomScale = 5.0
        containerView.addSubview(scrollView)
        
        // Create the image view for the zoomable image
        let imageView = UIImageView(image: image)
        imageView.contentMode = .scaleAspectFit
        imageView.frame = CGRect(x: 0, y: 0, width: self.view.frame.width, height: 400)
        scrollView.addSubview(imageView)
        
        // Set the content size of the scroll view
        scrollView.contentSize = imageView.frame.size
        
        // Add double-tap gesture recognizer to zoom in/out
        let doubleTapGesture = UITapGestureRecognizer(target: self, action: #selector(handleDoubleTapGesture(_:)))
        doubleTapGesture.numberOfTapsRequired = 2
        scrollView.addGestureRecognizer(doubleTapGesture)
        
        // Enable user interaction on the image view
        imageView.isUserInteractionEnabled = true
        
        // Add a tap gesture to close the preview when tapping outside the image
        let tap = UITapGestureRecognizer(target: self, action: #selector(closeImagePreview))
        backgroundView.addGestureRecognizer(tap)
        
        // Create a navigation controller to present the image preview VC
        let navController = UINavigationController(rootViewController: imagePreviewVC)
        navController.modalPresentationStyle = .overFullScreen
        present(navController, animated: true, completion: nil)
    }

       
       @objc func handleDoubleTapGesture(_ sender: UITapGestureRecognizer) {
           guard let scrollView = sender.view?.superview as? UIScrollView else { return }
           
           if scrollView.zoomScale == scrollView.minimumZoomScale {
               let tapPoint = sender.location(in: sender.view)
               let zoomRect = zoomRectForScale(scale: scrollView.maximumZoomScale, center: tapPoint, in: scrollView)
               scrollView.zoom(to: zoomRect, animated: true)
           } else {
               scrollView.setZoomScale(scrollView.minimumZoomScale, animated: true)
           }
       }
       
       func zoomRectForScale(scale: CGFloat, center: CGPoint, in scrollView: UIScrollView) -> CGRect {
           var zoomRect = CGRect()
           let size = CGSize(
               width: scrollView.frame.size.width / scale,
               height: scrollView.frame.size.height / scale
           )
           
           zoomRect.size = size
           zoomRect.origin = CGPoint(
               x: center.x - (size.width / 2.0),
               y: center.y - (size.height / 2.0)
           )
           
           return zoomRect
       }
       
       func viewForZooming(in scrollView: UIScrollView) -> UIView? {
           return scrollView.subviews.first(where: { $0 is UIImageView })
       }
       
       @objc func closeImagePreview() {
           dismiss(animated: true, completion: nil)
       }
    

    func LanguageRender(){
        
//        if LanguageManager.language == "ar"{
//            backbtn.setImage(UIImage(systemName: "arrow.right"), for: .normal)
//           }else{
//               backbtn.setImage(UIImage(systemName: "arrow.left"), for: .normal)
//           }
//   
        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
        pricelbl.text = "price".pLocalized(lang: LanguageManager.language)
        salepricelbl.text = "saleprice".pLocalized(lang: LanguageManager.language)
//        descriptionlbl.text = "description".pLocalized(lang: LanguageManager.language)
        galleryimglbl.text = "galleryimage".pLocalized(lang: LanguageManager.language)
        productvideolbl.text = "Productvideo".pLocalized(lang: LanguageManager.language)
        varaitionlbl.text = "variation".pLocalized(lang: LanguageManager.language)
        addnewvariantlbl.text = "addnewvariant".pLocalized(lang: LanguageManager.language)
//
//        UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
//        UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
//        descriptionlbl.text = "description"

    }
    @IBAction func switchChangedlive(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }

    
    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
        scrollHeight.constant = 800
        mySwitch.isOn = false
        editproductdetail(productid: self.productId ?? "")
        
//        singleproductdetailapi(productid: self.productId ?? "")
      }
    
    @IBAction func editproduct(_ sender: Any) {
        let data = singelProductResponse
        let vc = EditProductViewController.getVC(.main)
        vc.singelProductResponse = data
        vc.isEdit = true
        vc.productname = data?.productName
        vc.weighttxt = "\(data?.weight ?? 0)"
        vc.descriptiontext = data?.description
        vc.sku = data?.sku
        vc.pricetxt = "\(data?.price ?? 0)"
        vc.productID = data?.id ?? ""
        self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
    @IBAction func deleteproduct(_ sender: Any) {
        
        appDelegate.ChineseShowCustomerAlertControllerHeight(title: "Are you sure you want to delete this Product?", heading: "Delete Product", note: "", miscid: "self.miscid", btn1Title: "Delete", btn1Callback: {
            let data = self.singelProductResponse
            self.deleteProduct(id: data?.id ?? "")
            
        }, btn2Title: "Cancel") { token, id in
        }
      
    }
    private func singleproductdetailapi(productid:String){
        APIServices.singleproductdetail(productid: productid){[weak self] data in
            switch data{
            case .success(let res):
              print(res)
                self?.singelProductResponse = res
            case .failure(let error):
                self?.view.makeToast(error)

                print(error)
            }
        }
    }
    private func editproductdetail(productid:String){
        APIServices.editproductdetail(productid: productid){[weak self] data in
            switch data{
            case .success(let res):
              print(res)
                self?.singelProductResponse = res
                self?.pricingApiCall(origin: res.origin?.lowercased() ?? "",sellerId: AppDefault.currentUser?.sellerDetail?.id ?? "")

            case .failure(let error):
                self?.view.makeToast(error)

                print(error)
            }
        }
    }
    private func deleteProduct(id:String){
        APIServices.deleteProduct(id: id){[weak self] data in
            switch data{
            case .success(let res):
              print(res)
                self?.navigationController?.popViewController(animated: false)
                
            case .failure(let error):
                self?.view.makeToast(error)

                print(error)
            }
        }
    }
    private func deleteVarintProduct(id:String){
        APIServices.deleteVarintProduct(id: id){[weak self] data in
            switch data{
            case .success(let res):
               print(res)
                self?.navigationController?.popViewController(animated: false)
               case .failure(let error):
                print(error)
            }
        }
    }
    
    @IBAction func addVariantsBtnTapped(_ sender: Any) {
        let vc = AddVariantsViewController.getVC(.main)
        vc.singelProductResponse = singelProductResponse
        vc.variantID = ""
        self.navigationController?.pushViewController(vc, animated: true)
    }
    

}
extension Singleproduct_VC:UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return singelProductResponse?.variants?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "singleProductVareintTableViewCell", for: indexPath) as! singleProductVareintTableViewCell
        let data = singelProductResponse?.variants?[indexPath.row]
        cell.productimg.pLoadImage(url: data?.mainImage ?? "")
        cell.productname.text = data?.productName
        cell.productpricetxt.text = "SAR \(data?.regularPrice ?? 0)"
        cell.salePriceLbl.text = "SAR \(data?.salePrice ?? 0)"
        cell.quantitylbl.text = "\(Int(data?.quantity ?? 0))"
        cell.qtylbl.text = "qty".pLocalized(lang: LanguageManager.language)
        cell.singelProductResponse = singelProductResponse?.variants?[indexPath.row]
        cell.deleteBtn.tag = indexPath.row
        cell.deleteBtn.addTarget(self, action: #selector(deleteBtnTap(_:)), for: .touchUpInside)
        
        return cell
    }
    
    @objc func deleteBtnTap(_ sender: UIButton){
        appDelegate.ChineseShowCustomerAlertControllerHeight(title: "Are you sure you want to delete this Variant?", heading: "Delete Variant", note: "", miscid: "self.miscid", btn1Title: "Delete", btn1Callback: {
            let data = self.singelProductResponse?.variants?[sender.tag]
            self.deleteVarintProduct(id: data?.id ?? "")
            
        }, btn2Title: "Cancel") { token, id in
        }
       
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if singelProductResponse?.variants?[indexPath.row].selectedAttributes?.count ?? 0 > 0 {
            return 390
        }else {
            return 300
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = AddVariantsViewController.getVC(.main)
        
        vc.singelProductResponse = singelProductResponse
        vc.singelProductVariantResponse = singelProductResponse?.variants?[indexPath.row]
        vc.variantID = singelProductResponse?.variants?[indexPath.row].id ?? ""
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}
extension Singleproduct_VC: UICollectionViewDelegate,UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return singelProductResponse?.gallery?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "gallaryImagesCollectionViewCell", for: indexPath) as! gallaryImagesCollectionViewCell
        let data = singelProductResponse?.gallery?[indexPath.row]
        cell.image.pLoadImage(url: data ?? "")
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width/3, height: collectionView.frame.height/2.5)
    }
        
    
}


extension Singleproduct_VC {
    
    private func pricingApiCall(origin:String,sellerId:String) {
        APIServices.pricingApi(origin: origin,sellerId: sellerId,completion: {[weak self] data in
            switch data{
            case .success(let res):
                print(res)
                
                self?.pricingData = res
            case .failure(let error):
                print(error)
                self?.view.makeToast(error)
            }
        })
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

}
