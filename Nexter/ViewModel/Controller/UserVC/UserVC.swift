//
//  UserVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 14/01/23.
//

import UIKit

class UserVC: UIViewController {
    
    @IBOutlet weak var profileImg: SGImageView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var emailLbl: UILabel!
    @IBOutlet weak var tableView: UITableView!
    var getProfile:Profile?
    var getUserCamp:[UserCompaign] = []
    @IBOutlet weak var editBtn: UIButton!
    @IBOutlet weak var yourCampainLbl: UILabel!
    @IBOutlet weak var storyView: SGView!
    @IBOutlet weak var viewStripeConnected: SGView!
    
    var showStory:getStory?
    var getStripId:String?
    var currentPage:Int = 0

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.tableView.register(UINib(nibName: "AllCampaignCell", bundle: nil), forCellReuseIdentifier: "AllCampaignCell")
        self.viewStripeConnected.isHidden = true
       
       
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.isHidden = true
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                self.getStripId = userData.data?.user?.stripeID
                getProfile(para: [:], token: userData.data?.token)
                getUserCampaign(para: [:], token: userData.data?.token, isload: self.getUserCamp.count > 0)
            }
        }
        
        tableView.addLoadMore(action: { [weak self] in
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                    let decoder = JSONDecoder()
                    if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                        self?.getUserCampaign(para: [:], token: userData.data?.token, isload: true)
                        self?.tableView.stopLoadMore()
                        self?.tableView.stopPullToRefresh()
                    }
                }
            }
        })
        
    if UserDefaults.standard.bool(forKey: "is_guest") == true {
        self.editBtn.isHidden = true
        self.storyView.isHidden = true
        self.yourCampainLbl.isHidden = true
      }
    }
    @IBAction func logoutACtion(_ sender: Any) {
        
        if UserDefaults.standard.bool(forKey: "is_guest") == true {
            let defaults = UserDefaults.standard
             defaults.set("", forKey: "save_On_Login_Register")
            UserDefaults.standard.set(false, forKey: "is_signupSucessFull")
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
    @IBAction func allstories(_ sender: Any) {
        let cont = PersonalStoryVC.init(nibName: "PersonalStoryVC", bundle: nil)
        self.navigationController?.pushViewController(cont, animated: true)
    }
    @IBAction func nextAction(_ sender: Any) {
       
    }
    @IBAction func storyAction(_ sender: Any) {
        let cont = AddStoryPopupVC.init(nibName: "AddStoryPopupVC", bundle: nil)
      //  cont.modalPresentationStyle = .fullScreen
        cont.storyGet = self.showStory
        self.present(cont, animated: true, completion: nil)
    }
    @IBAction func editAction(_ sender: Any) {
        let cont = UpdateProfileVC.init(nibName: "UpdateProfileVC", bundle: nil)
        cont.getProfile = getProfile
        self.navigationController?.pushViewController(cont, animated: true)
    }
    func getProfile(para:[String:Any], token:String?)
    {
        APIManager.shared.getProfileAPIMethod(parameters: para, ApiUrl: API.BASE_URL + (API.profile), token: token) { response in
            self.getProfile = response as? Profile
            if self.getProfile?.status == true
            {
                DispatchQueue.main.sync {
                    self.titleLbl.text = self.getProfile?.data?.name
                    self.emailLbl.text = self.getProfile?.data?.email
                    self.showStory = self.getProfile?.data?.story
                    self.profileImg.sd_setImage(with: URL(string: API.BASE_URL_image + (  self.getProfile?.data?.image ?? "")), placeholderImage: UIImage(named: "image.png"))
                    
                    if self.getProfile?.data?.stripeID != nil
                    {
                        self.viewStripeConnected.isHidden = false
                    }else{
                        self.viewStripeConnected.isHidden = true
                    }
                }
            }
        }
    }
    func getUserCampaign(para:[String:Any], token:String?, isload:Bool?)
    {
        if isload == false
        {
            self.getUserCamp = []
            self.currentPage = 0
        }
        APIManager.shared.getUserCompaignAPIMethod(parameters: para, ApiUrl: API.BASE_URL + (API.usercampaigns) + "?page=" + "\(self.currentPage + 1)", isload:isload, token: token) { response in
            
            let getResponse = response as? userCampaign
            if getResponse?.success == true
            {
             //   DispatchQueue.main.sync {
                    DispatchQueue.main.async( execute: {
                    let getObj = getResponse?.userCompaigns ?? []
                    self.getUserCamp.append(contentsOf: getObj)
                    self.currentPage = getResponse?.meta?.currentPage ?? 1
                    self.tableView.reloadData()
                })
            }
        }
    }
    func logoutAPIMethod(_ para:[String:Any],token:String?)
    {
        APIManager.shared.logoutMethod(parameters: para, ApiUrl: API.BASE_URL + (API.logout), token: token) { respone in
            let getResponse = respone as? Profile
            DispatchQueue.main.async {
                self.showErrorAlertWithMsg(msg: getResponse?.message ?? "" ,controller:self)
                let defaults = UserDefaults.standard
                UserDefaults.standard.set(false, forKey: "is_signupSucessFull")

                 defaults.set("", forKey: "save_On_Login_Register")
                let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                let cont = storyBaord.instantiateViewController(withIdentifier: "WelcomeVC") as! WelcomeVC
                let nav = UINavigationController(rootViewController: cont)
                UIApplication.shared.windows.first?.rootViewController = nav
            }
        }
    }
}
extension UserVC:  UITableViewDataSource,UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
           return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  self.getUserCamp.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
      
        let cell1 = tableView.dequeueReusableCell(withIdentifier: "AllCampaignCell", for: indexPath) as! AllCampaignCell
        if self.getUserCamp.count > 0 {
            let dict = self.getUserCamp[indexPath.row]
            cell1.foodLbl.text = dict.title
            cell1.goalLbl.text = "$" + (dict.amount ?? "").currencyConversion
            cell1.covidLbl.text = dict.description
            cell1.byLbl.text = dict.user?.name
            cell1.proImg.sd_setImage(with: URL(string: API.BASE_URL_image + (dict.image ?? "")), placeholderImage: UIImage(named: "image.png"))
            let getStatus = Float(dict.status ?? "")
            
            if dict.received_percentage != nil {
                cell1.progressView.progress = Float(dict.received_percentage ?? 0)/100
            }else{
                cell1.progressView.progress = 0.0
            }
            if dict.status == "0" {
                cell1.viewBtn.isHidden = false
//                cell1.viewBtnHeight.constant = 50
                cell1.lblCampaignNotPublish.isHidden = false
            }
            else
            {
                cell1.viewBtn.isHidden = true
//                cell1.viewBtnHeight.constant = 0
                cell1.lblCampaignNotPublish.isHidden = true
            }
            
            
            cell1.editBtn.tag = indexPath.row
            cell1.editBtn.addTarget(self, action: #selector(editCamAction(sender:)), for: .touchUpInside)

            cell1.deleteBtn.tag = indexPath.row
            cell1.deleteBtn.addTarget(self, action: #selector(deleteCamAction(sender:)), for: .touchUpInside)

        }
        return cell1
        
    }
    @objc func editCamAction(sender:UIButton)
    {
        self.tableView.stopLoadMore()
        self.tableView.stopPullToRefresh()
        
        let dict = self.getUserCamp[sender.tag]
        let cont = FillCampaignVC.init(nibName: "FillCampaignVC", bundle: nil)
        cont.isEdit = true
        cont.getUserCamp = dict
        self.navigationController?.pushViewController(cont, animated: true)
    }
    @objc func deleteCamAction(sender:UIButton)
    {
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                let dict = self.getUserCamp[sender.tag]
                APIManager.shared.deleteCampaign(parameters:[:] , ApiUrl: API.BASE_URL + API.campaign + "/\(dict.id ?? 0)" , token: userData.data?.token) { response in
                    let getresponse = response as? Post
                    if getresponse?.status == "success"  {
                        DispatchQueue.main.async {
                            let alert = UIAlertController(title: "Nexter", message: getresponse?.message ?? "", preferredStyle: .alert)
                            let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in
                                if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                                    let decoder = JSONDecoder()
                                    if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                                        self.getStripId = userData.data?.user?.stripeID
                                        self.getProfile(para: [:], token: userData.data?.token)
                                        self.getUserCampaign(para: [:], token: userData.data?.token, isload: false)
                                    }
                                }
                            }
                            alert.addAction(okAction)
                            self.present(alert, animated: true, completion: nil)
                        }
                     }
                    }
                }
            }
       
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        let storyBaord = UIStoryboard(name: "Main", bundle: nil)
//        let cont = storyBaord.instantiateViewController(withIdentifier: "DonateVC") as! DonateVC
//        cont.getProfile = getProfile
//        self.navigationController?.pushViewController(cont, animated: true)
        
        let dict = self.getUserCamp[indexPath.row]
        let cont = AllCampaignDetailVC.init(nibName: "AllCampaignDetailVC", bundle: nil)
        cont.getCompaignId = dict.id
        self.navigationController?.pushViewController(cont, animated: true)
    }
}
