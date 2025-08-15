//
//  AccountSetting_VC.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 08/11/2023.
//

import UIKit

class AccountSetting_VC: UIViewController {
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var backbtn: UIButton!
    @IBOutlet weak var accountsettingtblview: UITableView!
    @IBOutlet weak var mySwitch: UISwitch!{
        didSet{
            mySwitch.onTintColor = .white
            mySwitch.tintColor = .white
            mySwitch.subviews[0].subviews[0].backgroundColor = .white
        }
    }
    
 var name = [String]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        accountsettingtblview.dataSource = self
        accountsettingtblview.delegate = self
        if LanguageManager.language == "ar"{
            name = ["بيانات المستخدم","التفاصيل المصرفية","تفاصيل المتجر"]
        }else{
            name = ["User Details","Bank Details","Shop Details"]
           }
      
        // Do any additional setup after loading the view.
        mySwitch.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)
        
    }
    func LanguageRender(){
        if LanguageManager.language == "ar"{
            backbtn.setImage(UIImage(systemName: "arrow.right"), for: .normal)
           }else{
               backbtn.setImage(UIImage(systemName: "arrow.left"), for: .normal)
           }

        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
       
           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left


    }
    
    @IBAction func switchChanged(_ sender: UISwitch) {
           if sender.isOn {
               let vc = GOLIVE_VC.getVC(.main)
               self.navigationController?.pushViewController(vc, animated: false)
           }
       }
    
}

extension AccountSetting_VC:UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return name.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "AccountSetting_CELL", for: indexPath) as! AccountSetting_CELL
        cell.name.text = name[indexPath.row]
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if  indexPath.row == 0{
            let vc = UserDetail_VC.getVC(.main)
          self.navigationController?.pushViewController(vc, animated: true)
        }else if indexPath.row == 1{
            let vc = BankDetail_VC.getVC(.main)
          self.navigationController?.pushViewController(vc, animated: true)
            
        }else{
            let vc = StoreDetail_VC.getVC(.main)
          self.navigationController?.pushViewController(vc, animated: true)
            
        }
        
        
    }
}
