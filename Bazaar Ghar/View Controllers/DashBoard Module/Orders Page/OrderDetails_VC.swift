//
//  OrderDetails_VC.swift
//  Bazaar Ghar
//
//  Created by Zany on 01/11/2023.
//

import UIKit

class OrderDetails_VC: UIViewController {
    @IBOutlet weak var shiporderBtnOutlet: UIButton!
    @IBOutlet weak var oederDeatilsTb: UITableView!
    @IBOutlet weak var lepoardslbl: UILabel!
    @IBOutlet weak var tcslbl: UILabel!
    @IBOutlet weak var cencelBtn: UIButton!
    @IBOutlet weak var bysellerlbl: UILabel!
    @IBOutlet weak var pleaseselectshipmentlbl: UILabel!
    @IBOutlet weak var confirmBtn:UIButton!
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var orderBtn: UIButton!
    @IBOutlet weak var scrollHeight: NSLayoutConstraint!
    @IBOutlet weak var orderidlbl: UILabel!
    @IBOutlet weak var sellertbtn: UIButton!
    @IBOutlet weak var downloadshippmentinfo: UIButton!
    @IBOutlet weak var deliverycharges: UILabel!
    @IBOutlet weak var leapordbtn: UIButton!
    @IBOutlet weak var tcsbtn: UIButton!
    @IBOutlet weak var deliveryView: UIView!
    @IBOutlet weak var cencelLabel: UILabel!
    @IBOutlet weak var orderid: UILabel!
    @IBOutlet weak var customerInfoView: UIView!
    @IBOutlet weak var fullname: UILabel!
    @IBOutlet weak var address: UILabel!
    @IBOutlet weak var email: UILabel!
    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    
    var orderItems: [NewOrderItem]?
    var orderResult: MyOrderResult?
    var orderStatusname =  String()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        oederDeatilsTb.dataSource = self
        oederDeatilsTb.delegate = self
        email.text =  orderResult?.customer?.email
        fullname.text = orderResult?.customer?.fullname
        address.text =  orderResult?.customer?.defaultAddress?.address

                
        mySwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)

    }
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }
    func languagerender(){
  

        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
        orderidlbl.text = "orderid".pLocalized(lang: LanguageManager.language)
        deliverycharges.text = "deliverycharges".pLocalized(lang: LanguageManager.language)
        pleaseselectshipmentlbl.text = "pleaseselectshippment".pLocalized(lang: LanguageManager.language)
        bysellerlbl.text = "byseller".pLocalized(lang: LanguageManager.language)
        lepoardslbl.text = "Leopard".pLocalized(lang: LanguageManager.language)
        tcslbl.text = "tcs".pLocalized(lang: LanguageManager.language)
        cencelBtn.setTitle("cancel".pLocalized(lang: LanguageManager.language), for: .normal);

        confirmBtn.setTitle("confirm".pLocalized(lang: LanguageManager.language), for: .normal);
       
        shiporderBtnOutlet.setTitle("shiporder".pLocalized(lang: LanguageManager.language), for: .normal);
        downloadshippmentinfo.setTitle("downloadshipping".pLocalized(lang: LanguageManager.language), for: .normal);

           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
    }
    override func viewWillAppear(_ animated: Bool) {
        languagerender()
        if(orderStatusname == "cancel"){
            orderBtn.backgroundColor = UIColor(hexString: "FE0909")
        }else if(orderStatusname == "ready"){
           orderBtn.backgroundColor = UIColor(hexString: "FE0909")
        }else if(orderStatusname == "completed"){
            orderBtn.backgroundColor = UIColor(hexString: "00CE00")
        }else if(orderStatusname == "delivered"){
            orderBtn.backgroundColor = UIColor(hexString: "09BBFE")
        }else if(orderStatusname == "new"){
           orderBtn.backgroundColor = UIColor(hexString: "FE0909")
        }
        else{
            orderBtn.backgroundColor = UIColor(hexString: "00CE00")
        }
        self.navigationController?.isNavigationBarHidden = true
        shiporderBtnOutlet.isHidden = true
        cencelLabel.text = orderStatusname
        self.orderid.text = orderResult?.orderID ?? ""
        if(orderStatusname == "cancel"){
            cencelLabel.text = "Cancelled"
            cencelBtn.isHidden = true
            confirmBtn.isHidden = true
            deliveryView.isHidden = true
            customerInfoView.isHidden = true
            oederDeatilsTb.reloadData()

        }else if(orderStatusname == "ready"){
            cencelLabel.text = "Ready"

            shiporderBtnOutlet.isHidden = true
            confirmBtn.isHidden = true
            deliveryView.isHidden = true
            cencelBtn.isHidden = true
            customerInfoView.isHidden = true

        }else if(orderStatusname == "new"){
            cencelLabel.text = "New"

            shiporderBtnOutlet.isHidden = true
            deliveryView.isHidden = true
            confirmBtn.isHidden = false
            cencelBtn.isHidden = false
            customerInfoView.isHidden = true

        }else if (orderStatusname == "confirmed"){
            cencelLabel.text = "Confirmed"

            cencelBtn.isHidden = true
            confirmBtn.isHidden = false
            confirmBtn.setTitle("Ready", for: .normal)
            deliveryView.isHidden = true
            customerInfoView.isHidden = true

        }else if (orderStatusname == "delivered"){
            cencelLabel.text = "Delivered"

            cencelBtn.isHidden = true
            confirmBtn.isHidden = true
            deliveryView.isHidden = true
            customerInfoView.isHidden = false

        }else{
            cencelLabel.text = "Completed"

            cencelBtn.isHidden = true
            confirmBtn.isHidden = true
            deliveryView.isHidden = true
            customerInfoView.isHidden = false
        }
        
        var h = 250 * (orderItems?.count ?? 0)
        
        
        scrollHeight.constant = CGFloat(h + 450)
        
    }
    
    func shipOrder(order:String,seller:String,shippmentType:String){
        APIServices.shipOrder(order:order,seller:seller,shippmentType:shippmentType){[weak self] data in
            switch data{
            case .success(let res):
                print(res)
                self?.shiporderBtnOutlet.isHidden  = true
                
                //                self?.orderResponse = res.results ?? []
                //                for i  in res.results ?? []{
                //                    self?.orderItems = i.orderItems
                //                }
                //                self?.ordersTblV.reloadData()
                
            case .failure(let error):
                print(error)
            }
        }
    }
    func updateOrderStatus(order:String,name:String){
        APIServices.confirmOrder(order:order,name:name){[weak self] data in
            switch data{
            case .success(let res):
                if(name == "cancel"){
//                    self?.cencelBtn.isHidden = true
//                    self?.confirmBtn.isHidden = true
//                    self?.shiporderBtnOutlet.isHidden = true
                    self?.view.makeToast("Your order cancelled successfully")
                    Utility().performAfterDelay(1.5){
                        self?.navigationController?.popViewController(animated: true)
                    }
                }else if name == "confirmed"{
//                    self?.cencelBtn.isHidden = true
//                    self?.confirmBtn.isHidden = true
//                    self?.shiporderBtnOutlet.isHidden = true
                    self?.view.makeToast("Your order confirmed successfully")
                    Utility().performAfterDelay(1.5){
                        self?.navigationController?.popViewController(animated: true)
                    }
                }else if name == "ready"{
//                    self?.cencelBtn.isHidden = true
//                    self?.confirmBtn.isHidden = true
//                    self?.shiporderBtnOutlet.isHidden = true
                    self?.view.makeToast("Your order is ready")
                    Utility().performAfterDelay(1.5){
                        self?.navigationController?.popViewController(animated: true)
                    }
                }else {
                    self?.shiporderBtnOutlet.isHidden = false
                    self?.confirmBtn.isHidden = true
                    self?.cencelBtn.isHidden = true
                }
                print(res)
                
                //                self?.orderResponse = res.results ?? []
                //                for i  in res.results ?? []{
                //                    self?.orderItems = i.orderItems
                //                }
                //                self?.ordersTblV.reloadData()
                
            case .failure(let error):
                print(error)
            }
        }
    }

    @IBAction func cancelBtnTap(_ sender: Any) {
        updateOrderStatus(order:orderResult?.id ?? "",name:"cancel")
    }
    
    @IBAction func confirmBtnTap(_ sender: Any) {
        if (orderStatusname == "confirmed") {
            updateOrderStatus(order: orderResult?.id ?? "", name: "ready")
        }else {
            updateOrderStatus(order: orderResult?.id ?? "", name: "confirmed")
        }
    }
    @IBAction func sellerBtnTapped(_ sender: Any) {
        tcsbtn.setImage(UIImage(named: "circle_"), for: .normal)
        leapordbtn.setImage(UIImage(named: "circle_"), for: .normal)
        sellertbtn.setImage(UIImage(named: "circle_fill"), for: .normal)
    }
    @IBAction func leopardBtnTap(_ sender: Any) {
        sellertbtn.setImage(UIImage(named: "circle_"), for: .normal)
        tcsbtn.setImage(UIImage(named: "circle_"), for: .normal)
        leapordbtn.setImage(UIImage(named: "circle_fill"), for: .normal)
    }
   
    @IBAction func shipOrderBtn(_ sender: Any) {
        shipOrder(order:orderResult?.id ?? "",seller:orderResult?.seller?.id ?? "",shippmentType:"local")
    }
    @IBAction func tcsBtnTap(_ sender: Any) {
        leapordbtn.setImage(UIImage(named: "circle_"), for: .normal)
        sellertbtn.setImage(UIImage(named: "circle_"), for: .normal)
        tcsbtn.setImage(UIImage(named: "circle_fill"), for: .normal)
    }
}
extension OrderDetails_VC:UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return orderItems?.count ?? 0
      }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "order_detail_cell", for: indexPath) as! order_detail_cell
        let data = orderItems?[indexPath.row].product
//        orderBtn.titleLabel?.text = orderItemsResponse?.orderStatus?.name
//        orderBtn.setTitle(orderItemsResponse?.orderStatus?.name, for: .normal)
        cell.productImage.pLoadImage(url: data?.mainImage ?? "")
        cell.title.text = data?.productName 
        if data?.onSale == true {
            cell.price.text =  "SAR \(data?.salePrice ?? 0)"  //Utility().convertAmountInComma("\(data?.price ?? 0)")
        }else {
            cell.price.text =  "SAR \(data?.price ?? 0)"  //Utility().convertAmountInComma("\(data?.price ?? 0)")

        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let data = orderItems?[indexPath.row].product
        if data?.productName?.count ?? 0 > 50 {
        return  280
        }
        return  250
    }
    
}
