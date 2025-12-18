//
//  AllCampaignDetailVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 14/01/23.
//

import UIKit

class AllCampaignDetailVC: UIViewController {
    @IBOutlet weak var foodImg: UIImageView!
    @IBOutlet weak var navTitleLbl: UILabel!
    @IBOutlet weak var byLbl: UILabel!
    @IBOutlet weak var progressView: UIProgressView!
    @IBOutlet weak var gaolLbl: UILabel!
    @IBOutlet weak var foodDetailLbl: UILabel!
    var getCompaignId:Int?
    var getCompaign:SignleDataClass?
    var getStripId:String?

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                getStripId = userData.data?.user?.stripeID
                getallCompaignDetailMethod(para: [:], token: userData.data?.token, compaignId:self.getCompaignId, isload: false)
            }
        }
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.isHidden = true
    }
    @IBAction func backAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func nextAction(_ sender: Any) {
        if UserDefaults.standard.bool(forKey: "is_guest") == true {
            let defaults = UserDefaults.standard
             defaults.set("", forKey: "save_On_Login_Register")
            let storyBaord = UIStoryboard(name: "Main", bundle: nil)
            let cont = storyBaord.instantiateViewController(withIdentifier: "WelcomeVC") as! WelcomeVC
            let nav = UINavigationController(rootViewController: cont)
            UIApplication.shared.windows.first?.rootViewController = nav
        }
        else
        {
            let alertController = UIAlertController(title: "Nexter", message: "Are you sure you want to logout?", preferredStyle:.alert)
            alertController.addAction(UIAlertAction(title: "Logout", style: .default)
                                      { action -> Void in
                // Put your code here
                if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                    let decoder = JSONDecoder()
                    if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                        self.logoutAPIMethod([:], token: userData.data?.token)
                    }
                }
            })
            alertController.addAction(UIAlertAction(title: "Cancel", style: .cancel)
                                      { action -> Void in
                // Put your code here
            })
            self.present(alertController, animated: true, completion: nil)
        }
    }
    func logoutAPIMethod(_ para:[String:Any],token:String?)
    {
        APIManager.shared.logoutMethod(parameters: para, ApiUrl: API.BASE_URL + (API.logout), token: token) { respone in
            let getResponse = respone as? Profile
            DispatchQueue.main.async {
                self.showErrorAlertWithMsg(msg: getResponse?.message ?? "" ,controller:self)
                let defaults = UserDefaults.standard
                 defaults.set("", forKey: "save_On_Login_Register")
                var storyBaord = UIStoryboard(name: "Main", bundle: nil)
                let cont = storyBaord.instantiateViewController(withIdentifier: "WelcomeVC") as! WelcomeVC
                let nav = UINavigationController(rootViewController: cont)
                UIApplication.shared.windows.first?.rootViewController = nav
            }
        }
    }
    @IBAction func donateAction(_ sender: Any) {
      
       let storyBaord = UIStoryboard(name: "Main", bundle: nil)
       let cont = storyBaord.instantiateViewController(withIdentifier: "DonateVC") as! DonateVC
       cont.compaignID = self.getCompaign?.id
       self.navigationController?.pushViewController(cont, animated: true)
       
    }
    func getallCompaignDetailMethod(para:[String:Any],token:String?, compaignId:Int?, isload:Bool?)
    {
        APIManager.shared.getSigleCompaignAPIMethod(parameters: para, ApiUrl: API.BASE_URL + (API.campaign) + "/" + "\(compaignId ?? 0)", token:token, isload: isload ) { response in
            let getResponse = response as? SingleCampaign
            DispatchQueue.main.async {
                self.getCompaign = getResponse?.data
                self.navTitleLbl.text = self.getCompaign?.title
                self.gaolLbl.text = "$" + (self.getCompaign?.amount ?? "").currencyConversion
                self.foodDetailLbl.text = self.getCompaign?.description
                self.byLbl.text = self.getCompaign?.user?.name
                self.foodImg.sd_setImage(with: URL(string: API.BASE_URL_image + (self.getCompaign?.image ?? "")), placeholderImage: UIImage(named: "image.png"))
                let getStatus = Float(self.getCompaign?.status ?? "")
//                self.progressView.progress = getStatus ?? 0.0
                if self.getCompaign?.receivedPercentage != nil {
                    self.progressView.progress = Float(self.getCompaign?.receivedPercentage ?? 0)/100
                }
            }
            
        }
    }
    
    @IBAction func btnReportCampaign(_ sender: Any) {
     
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                 
                let para:[String:Any] = ["id":getCompaignId ?? 0]
                print("para ::",para)
                self.reportCampaign(para: para, token:userData.data?.token)
            }
        }
        
    }
    
    func reportCampaign(para:[String:Any],token:String?) {
        
        APIManager.shared.reportCampaignPostMethod(parameters: para, ApiUrl: API.BASE_URL + (API.reportCampaign) + "?id=\(getCompaignId ?? 0)", token: token) { respone in
            let getResponse = respone as? EditProfile
            DispatchQueue.main.async {
                self.showErrorAlertWithMsg(msg: getResponse?.message ?? "" ,controller:self)
            }
        }
    }
    
}
