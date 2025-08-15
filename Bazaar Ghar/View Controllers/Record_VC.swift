//
//  Record_VC.swift
//  Bazaar Ghar
//
//  Created by Umair ALi on 19/09/2023.
//

import UIKit

class Record_VC: UIViewController {
    @IBOutlet weak var livelbl: UILabel!

    @IBOutlet weak var videolbl: UILabel!
    
    @IBOutlet weak var viewallbtnlbl: UIButton!
    @IBOutlet weak var golivelbl: UIButton!
    @IBOutlet weak var uploadlbl: UIButton!
    @IBOutlet weak var shortvideolbl: UILabel!
    @IBOutlet weak var recordlbl: UIButton!
    @IBOutlet weak var uploadbtnlbl: UIButton!
    @IBOutlet weak var notelbl: UILabel!
    @IBOutlet weak var recordshortvideolbl: UILabel!
    @IBOutlet weak var maximumsizelcl: UILabel!
    @IBOutlet weak var weightheightlbl: UILabel!
    @IBOutlet weak var durationlbl: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        LanguageRender()
    }
    func LanguageRender(){
        livelbl.text = "live".pLocalized(lang: LanguageManager.language)
        videolbl.text = "video".pLocalized(lang: LanguageManager.language)
        viewallbtnlbl.setTitle("viewall".pLocalized(lang: LanguageManager.language), for: .normal);
        golivelbl.setTitle("golive".pLocalized(lang: LanguageManager.language), for: .normal);
        uploadbtnlbl.setTitle("upload".pLocalized(lang: LanguageManager.language), for: .normal);
        shortvideolbl.text = "shortvideos".pLocalized(lang: LanguageManager.language)
        recordlbl.setTitle("record".pLocalized(lang: LanguageManager.language), for: .normal);
        uploadlbl.setTitle("upload".pLocalized(lang: LanguageManager.language), for: .normal);
        notelbl.text = "note".pLocalized(lang: LanguageManager.language)
        recordshortvideolbl.text = "recordashortvideo".pLocalized(lang: LanguageManager.language)
        maximumsizelcl.text = "maximun70mb".pLocalized(lang: LanguageManager.language)
        weightheightlbl.text = "widthheightless".pLocalized(lang: LanguageManager.language)
        durationlbl.text = "durationless".pLocalized(lang: LanguageManager.language)


           UIView.appearance().semanticContentAttribute = LanguageManager.language == "ar" ? .forceRightToLeft : .forceLeftToRight
            UITextField.appearance().textAlignment = LanguageManager.language == "ar" ? .right : .left
    }
    @IBAction func golivebtn(_ sender: Any) {
        let vc = GOLIVE_VC.getVC(.main)
       
      self.navigationController?.pushViewController(vc, animated: true)
        
    }
    @IBAction func uploadbtn(_ sender: Any) {
        let vc = uploadVideo_VC.getVC(.main)
       
      self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
    @IBAction func videoViewAll(_ sender: Any) {
        let vc = Videomanagement_VC.getVC(.main)
            self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
    @IBAction func recordBtnTapped(_ sender: Any) {
        let vc = VideoRecordViewController.getVC(.main)
            self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
}
