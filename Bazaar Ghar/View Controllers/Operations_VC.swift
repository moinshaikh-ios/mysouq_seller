//
//  Operations_VC.swift
//  Bazaar Ghar
//
//  Created by Developer on 08/12/2023.
//

import UIKit

class Operations_VC: UIViewController {

    @IBOutlet weak var activelbl: UILabel!
    @IBOutlet weak var inactivelbl: UILabel!
    @IBOutlet weak var nochangelbl: UILabel!
    @IBOutlet weak var productstatus: UILabel!
    @IBOutlet weak var productcategorylbl: UILabel!
    @IBOutlet weak var subcategorylbl: UILabel!
    @IBOutlet weak var rootcategorylbl: UILabel!
    @IBOutlet weak var categorylbl: UILabel!
    @IBOutlet weak var livelbl: UILabel!
    @IBOutlet weak var rootCatBtn: UIButton!
    
    @IBOutlet weak var subCatBtn: UIButton!
    @IBOutlet weak var productCatBtn: UIButton!
    @IBOutlet weak var rootCatLbl: UILabel!
    @IBOutlet weak var subCatLbl: UILabel!
    @IBOutlet weak var productCatLbl: UILabel!
    
    
    @IBOutlet weak var nochange: UIButton!
    @IBOutlet weak var active: UIButton!
    @IBOutlet weak var inactive: UIButton!
    
    @IBOutlet weak var rootCheckBtn: UIButton!
    @IBOutlet weak var subCheckBtn: UIButton!
    @IBOutlet weak var productCheckBtn: UIButton!
    
    @IBOutlet weak var applyBtn: UIButton!

    
    var rootCatdata = [String]()
    var productIds = [String]()
    var activeStatus = Bool()
    var subCatdata = [String]()
    var productCatdata = [String]()

    var rootCatmenu: [UIMenuElement] = []
    var subCatmenu: [UIMenuElement] = []
    var productCatmenu: [UIMenuElement] = []
    var rootIndex = Int()
    var subIndex = Int()

    
    var category: [Resultsss]?

    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        rootCheckBtn.setImage(UIImage(named: "circle_"), for: .normal)
        subCheckBtn.setImage(UIImage(named: "circle_"), for: .normal)
        productCheckBtn.setImage(UIImage(named: "circle_"), for: .normal)
        

    }
    
    override func viewWillAppear(_ animated: Bool) {
        languagerender()
        category(limit: 10, page: 1, sortBy: "desc")
        applyBtn.isEnabled = false

    }
    func languagerender(){
        
        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
        categorylbl.text = "category".pLocalized(lang: LanguageManager.language)
        rootcategorylbl.text = "rootcategory".pLocalized(lang: LanguageManager.language)
        subcategorylbl.text = "subcategory".pLocalized(lang: LanguageManager.language)
        productcategorylbl.text = "productcategory".pLocalized(lang: LanguageManager.language)
        productstatus.text = "productcategory".pLocalized(lang: LanguageManager.language)
        nochangelbl.text = "nochange".pLocalized(lang: LanguageManager.language)
        inactivelbl.text = "inactive".pLocalized(lang: LanguageManager.language)

        activelbl.text = "active".pLocalized(lang: LanguageManager.language)
        applyBtn.setTitle("apply".pLocalized(lang: LanguageManager.language), for: .normal);
           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
    }
    
    private func bulkProducts(active:Bool, category:String, productIds:[String]){
      APIServices.bulkProducts(active: active, category: category, productIds: productIds){[weak self] data in
          switch data{
          case .success(let res):
            print(res)
              let alert = UIAlertController(title: "Updated Successfully", message: "", preferredStyle: UIAlertController.Style.alert)
              alert.addAction(UIAlertAction(title: "OK", style: UIAlertAction.Style.default, handler: {_ in
                  self?.navigationController?.popViewController(animated: false)
                    }))
              alert.addAction(UIAlertAction(title: "Cancel", style: UIAlertAction.Style.cancel, handler: {_ in
                  self?.dismiss(animated: false)
                    }))
              self?.present(alert, animated: true, completion: nil)
            case .failure(let error):
              print(error)
          }
      }
  }
    private func category(limit:Int,page:Int, sortBy:String){
        APIServices.category(limit: limit, page: page, sortBy: sortBy){[weak self] data in
            switch data{
            case .success(let res):
                self?.rootCatdata.removeAll()
                self?.rootCatmenu.removeAll()
                self?.category = res.results
                for i in self?.category ?? [] {
                    self?.rootCatdata.append(i.name ?? "")
                }
                
                self?.btnMenuList1()
               case .failure(let error):
                print(error)
            }
        }
    }
    
    
    
    
    func btnMenuList1 () {
        
        let rootCatBtnAction: (UIAction) -> Void = { [weak self] action in
            guard let self = self else { return }
            self.subCatdata.removeAll()
            self.subCatmenu.removeAll()
            if let selectedIndex = self.rootCatmenu.firstIndex(where: { $0.title == action.title }) {
                // Do something with the selected index, for example, print it
                print("Selected Index: \(selectedIndex)")
                rootIndex = selectedIndex
                self.subCatLbl.text = self.category?[self.rootIndex].subCategories?.first?.name
                for i in self.category?[self.rootIndex].subCategories ?? []{
                    self.subCatdata.append(i.name ?? "")
                }
                // Update the label text
                self.rootCatLbl.text = action.title
            }

            self.btnMenuList2()
        }

        for fruit in rootCatdata{
            rootCatmenu.append(UIAction(title: fruit , handler: rootCatBtnAction))
        }

        rootCatBtn.menu = UIMenu(options: .displayInline, children: rootCatmenu)
        
        
    }
    
    
    func btnMenuList2 () {
        
        //////////////////////////
        let subCatBtnAction: (UIAction) -> Void = { [weak self] action in
            guard let self = self else { return }
            self.productCatmenu.removeAll()
            self.productCatdata.removeAll()
            if let selectedIndex = self.subCatmenu.firstIndex(where: { $0.title == action.title }) {
                // Do something with the selected index, for example, print it
                print("Selected Index: \(selectedIndex)")
                subIndex = selectedIndex
                self.productCatLbl.text = self.category?[self.rootIndex].subCategories?[subIndex].subCategories?.first?.name

                for i in self.category?[self.rootIndex].subCategories?[subIndex].subCategories ?? []{
                    self.productCatdata.append(i.name ?? "")
                }
                // Update the label text
                self.subCatLbl.text = action.title
            }
            self.btnMenuList3()

        }
        for fruit in subCatdata {
            subCatmenu.append(UIAction(title: fruit, handler: subCatBtnAction))
        }

        subCatBtn.menu = UIMenu(options: .displayInline, children: subCatmenu)
        
    }
    
    func btnMenuList3 () {
        ///////////////
         let productCatBtnAction: (UIAction) -> Void = { [weak self] action in
             guard let self = self else { return }
             
             if let selectedIndex = self.productCatmenu.firstIndex(where: { $0.title == action.title }) {
                 // Do something with the selected index, for example, print it
                 print("Selected Index: \(selectedIndex)")
                 
                 // Update the label text
                 self.productCatLbl.text = action.title
             }
         }

         for fruit in productCatdata {
             productCatmenu.append(UIAction(title: fruit, handler: productCatBtnAction))
         }

         productCatBtn.menu = UIMenu(options: .displayInline, children: productCatmenu)
    }

    @IBAction func rootCheckBtnTapped(_ sender: Any) {
        if rootCheckBtn.imageView?.image == UIImage(named: "circle_") {
            rootCheckBtn.setImage(UIImage(named: "circle_fill"), for: .normal)
        }else  {
            rootCheckBtn.setImage(UIImage(named: "circle_"), for: .normal)
        }
    }
    @IBAction func subCheckBtnTapped(_ sender: Any) {
        if subCheckBtn.imageView?.image == UIImage(named: "circle_") {
            subCheckBtn.setImage(UIImage(named: "circle_fill"), for: .normal)
        }else  {
            subCheckBtn.setImage(UIImage(named: "circle_"), for: .normal)
        }
    }
    @IBAction func productCheckBtnTapped(_ sender: Any) {
        if productCheckBtn.imageView?.image == UIImage(named: "circle_") {
            productCheckBtn.setImage(UIImage(named: "circle_fill"), for: .normal)
        }else  {
            productCheckBtn.setImage(UIImage(named: "circle_"), for: .normal)
        }
    }
    
    @IBAction func nochangetap(_ sender: Any) {
        nochange.setImage(UIImage(named: "circle_fill"), for: .normal)
        active.setImage(UIImage(named: "circle_"), for: .normal)

        inactive.setImage(UIImage(named: "circle_"), for: .normal)
        activeStatus =  false
        applyBtn.isEnabled = true

    }
    @IBAction func activetap(_ sender: Any) {
        nochange.setImage(UIImage(named: "circle_"), for: .normal)
        active.setImage(UIImage(named: "circle_fill"), for: .normal)

        inactive.setImage(UIImage(named: "circle_"), for: .normal)
        activeStatus =  true
        applyBtn.isEnabled = true

    }
   
   
    @IBAction func inactivetap(_ sender: Any) {
        nochange.setImage(UIImage(named: "circle_"), for: .normal)
        active.setImage(UIImage(named: "circle_"), for: .normal)

        inactive.setImage(UIImage(named: "circle_fill"), for: .normal)
        activeStatus =  false
        applyBtn.isEnabled = true
    }
    
    
    @IBAction func apllyBtnClick(_ sender: Any) {
    bulkProducts(active:activeStatus, category: self.category?[self.rootIndex].id ?? "", productIds: productIds)
    }
    
}
