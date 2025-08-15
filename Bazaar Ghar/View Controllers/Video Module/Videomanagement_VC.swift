//
//  Videomanagement_VC.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 02/11/2023.
//

import UIKit

class Videomanagement_VC: UIViewController {
    @IBOutlet weak var allvideolbl: UILabel!
    @IBOutlet weak var backbtn: UIButton!
    @IBOutlet weak var livelbl: UILabel!
    
    @IBOutlet weak var updatefacbookviewlbl: UIButton!
    @IBOutlet weak var uploadnewvideolbl: UIButton!
    @IBOutlet weak var searchvideoTF: UITextField!
    @IBOutlet weak var videomanagementtblview: UITableView!
    @IBOutlet weak var noVideoFoundLbl: UILabel!

    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    
    var videomanagementdata:[VideomanagementResult] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        videomanagementtblview.dataSource = self
        videomanagementtblview.delegate = self

        mySwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)
        searchvideoTF.delegate = self
        searchvideoTF.returnKeyType = .search
        searchvideoTF.clearButtonMode = . whileEditing
        searchvideoTF.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)

        // Do any additional setup after loading the view.
    }
    @objc func textFieldDidChange(_ textField: UITextField) {
        videosearchapi(name: "title", value: searchvideoTF.text ?? "", userId: AppDefault.userId ?? "", page: "1", limit: "10")
    }
    
    func LanguageRender(){
        if LanguageManager.language == "ar"{
            backbtn.setImage(UIImage(systemName: "arrow.right"), for: .normal)
           }else{
               backbtn.setImage(UIImage(systemName: "arrow.left"), for: .normal)
           }

        searchvideoTF.attributedPlaceholder = NSAttributedString(string:"searchvideo".pLocalized(lang: LanguageManager.language), attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray])
        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
        allvideolbl.text = "allvideos".pLocalized(lang: LanguageManager.language)
        uploadnewvideolbl.setTitle("uploadnewvideo".pLocalized(lang: LanguageManager.language), for: .normal);
        updatefacbookviewlbl.setTitle("updatefacbookview".pLocalized(lang: LanguageManager.language), for: .normal);
           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left


    }
    
    func showShareSheet(id:String) {
        print(id)
        guard let url = URL(string: "\(AppConstants.API.shareUrl)\(id)") else { return }

        let activityViewController = UIActivityViewController(activityItems: [url], applicationActivities: nil)

        // On iPad, provide a sourceView and sourceRect to display the share sheet as a popover
        if let popoverPresentationController = activityViewController.popoverPresentationController {
            popoverPresentationController.sourceView = self.view
//            popoverPresentationController.sourceRect = sender.frame
        }

        // Present the share sheet
        present(activityViewController, animated: true, completion: nil)
    }
    

 
    
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }

    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
        videomanagementapi(limit:10,page:1,userId:AppDefault.userId ?? "")

    }
    
    private func videomanagementapi(limit:Int,page:Int,userId:String){
        APIServices.videomanagement(limit: limit, page: page, userId:userId){[weak self] data in
            switch data{
            case .success(let res):
                self?.videomanagementdata = res.results ?? []
                if res.results?.count ?? 0 > 0 {
                    self?.noVideoFoundLbl.isHidden = true
                }else {
                    self?.noVideoFoundLbl.isHidden = false
                }
                self?.videomanagementtblview.reloadData()
            
            case .failure(let error):
                print(error)
            }
        }
    }
    private func deleteRecordVideo(productId: String){
        APIServices.deleteRecordedVideo(userId:productId){[weak self] data in
            switch data{
            case .success(let res):
                self?.videomanagementapi(limit:10,page:1,userId:AppDefault.userId ?? "")
            
            case .failure(let error):
                print(error)
            }
        }
    }
    
    @IBAction func uploadnewvideobtn(_ sender: Any) {
        let vc = uploadVideo_VC.getVC(.main)
      self.navigationController?.pushViewController(vc, animated: false)
    }
    
    private func videosearchapi(name:String,value:String,userId:String,page:String,limit:String){
        APIServices.videosearch(name: name, value: value, userId: userId, page: page, limit: limit){[weak self] data in
            switch data{
            case .success(let res):
             
                self?.videomanagementdata = res.results ?? []
                self?.videomanagementtblview.reloadData()

            case .failure(let error):
                print(error)
                self?.view.makeToast(error)
            }
        }
    }
    
    @IBAction func searchBtn(_ sender: Any) {
        searchvideoTF.resignFirstResponder()
        videosearchapi(name: "title", value: searchvideoTF.text ?? "", userId: AppDefault.userId ?? "", page: "1", limit: "10")
    }
}
extension Videomanagement_VC:UITableViewDataSource,UITableViewDelegate
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return videomanagementdata.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Videomanagement_cell", for: indexPath) as! Videomanagement_cell
        let data = videomanagementdata[indexPath.row]
            cell.productImage.pLoadImage(url: data.thumbnail ?? "")
        cell.productname.text = data.title
        cell.views.text =   "Total Views: \(data.totalViews ?? 0)"
        cell.deletebtn.tag = indexPath.row
        cell.sharebtn.tag = indexPath.row
        cell.deletebtn.addTarget(self, action: #selector(deleteBtnTap(_:)), for: .touchUpInside)
        cell.sharebtn.addTarget(self, action: #selector(shareBtnTapped(_:)), for: .touchUpInside)
        return cell
    }
    
    @objc func deleteBtnTap(_ sender: UIButton){
        let data = videomanagementdata[sender.tag]
        
        appDelegate.ChineseShowCustomerAlertControllerHeight(title: "Are you sure you want to delete this Video?", heading: "Delete Video", note: "", miscid: "self.miscid", btn1Title: "Delete", btn1Callback: {
            self.deleteRecordVideo(productId: data.id ?? "")
        }, btn2Title: "Cancel") { token, id in
        }
            
    }
    
    @objc func shareBtnTapped(_ sender: UIButton){
        let data = videomanagementdata[sender.tag]

        showShareSheet(id: data.slug ?? "")
    
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let vc = updateVideo_VC.getVC(.main)
        vc.videomanagementdata = videomanagementdata[indexPath.row]
      self.navigationController?.pushViewController(vc, animated: false)
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
       return 250
//        if(videomanagementdata.count == 1 ){
//            return 250
//        }else{
//            return CGFloat(videomanagementdata.count * 80)
//        }
    
    }
}

extension Videomanagement_VC: UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        searchvideoTF.resignFirstResponder()
        videosearchapi(name: "title", value: searchvideoTF.text ?? "", userId: AppDefault.userId ?? "", page: "1", limit: "10")
        return true
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        searchvideoTF.resignFirstResponder()
        videosearchapi(name: "title", value: searchvideoTF.text ?? "", userId: AppDefault.userId ?? "", page: "1", limit: "10")
       }
    
}
