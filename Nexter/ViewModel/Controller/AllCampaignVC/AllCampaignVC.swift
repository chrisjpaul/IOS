//
//  AllCampaignVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 14/01/23.
//

import UIKit

class AllCampaignVC: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    var getCompaign:[CommunityDetail] = []
    var getStripId:String?
    var currentPage:Int = 0
    var perPage:Int?
    var totalRecod = 0
    
    @IBOutlet weak var btnAdd: UIButton!
    @IBOutlet weak var allCampBtn: UIButton!
    
    @IBOutlet weak var viewSearch: UIView!
    
    @IBOutlet weak var txtSearch: UITextField!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        print("USer",UserDefaults.standard.value(forKey: "stripe_id"))
        
        // Do any additional setup after loading the view.
        self.tableView.register(UINib(nibName: "AllCampaignCell", bundle: nil), forCellReuseIdentifier: "AllCampaignCell")
       
        txtSearch.delegate = self
        
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                getStripId = userData.data?.user?.stripeID
                
            }
        }
        if UserDefaults.standard.bool(forKey: "is_guest") == true {
            //hide
            btnAdd.isHidden = true
        }
        else if getStripId == nil
        {
            //hide
            btnAdd.isHidden = true
        }else{
            //show
            btnAdd.isHidden = false
        }
    }
    
    override func viewWillLayoutSubviews() {
        
        viewSearch.layer.cornerRadius = viewSearch.frame.size.height / 2
        viewSearch.layer.borderWidth = 2.0
        viewSearch.layer.borderColor = UIColor.init(named: "DarkBlue")!.cgColor
        viewSearch.clipsToBounds = true
        
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                getStripId = userData.data?.user?.stripeID
                if getStripId == nil {
                    allCampBtn.isHidden = true
                }
                getallCompaignMethod(para: [:], token: userData.data?.token, isload: true)
            }
        }
        
        DispatchQueue.main.async {
            self.tableView.addLoadMore(action: { [weak self] in
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                        let decoder = JSONDecoder()
                        if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                            if self?.txtSearch.text! == ""
                            {
                                self?.getallCompaignMethod(para: [:], token: userData.data?.token, isload:true)
                            }else{
                                self?.getsearchCompaignMethod(para: [:], token: userData.data?.token, isload:true)
                            }
                            self?.tableView.stopLoadMore()
                            self?.tableView.stopPullToRefresh()

                        }
                    }
                }
            })
        }

    }
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        self.tableView.stopLoadMore()
        self.tableView.stopPullToRefresh()
    }
    @IBAction func logoutAction(_ sender: Any) {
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
    
    @IBAction func btnSearch(_ sender: Any) {
        
        
        
        
    }
    
    
    
    @IBAction func backAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func nextAction(_ sender: Any) {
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
    func logoutAPIMethod(_ para:[String:Any],token:String?)
    {
        APIManager.shared.logoutMethod(parameters: para, ApiUrl: API.BASE_URL + (API.logout), token: token) { respone in
            let getResponse = respone as? Profile
            DispatchQueue.main.async {
                self.showErrorAlertWithMsg(msg: getResponse?.message ?? "",controller:self)
                let defaults = UserDefaults.standard
                 defaults.set("", forKey: "save_On_Login_Register")
                let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                let cont = storyBaord.instantiateViewController(withIdentifier: "WelcomeVC") as! WelcomeVC
                let nav = UINavigationController(rootViewController: cont)
                UIApplication.shared.windows.first?.rootViewController = nav
            }
        }
    }
    
    
    @IBAction func addACtion(_ sender: Any) {

        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                getStripId = userData.data?.user?.stripeID
                
            }
        }
        if UserDefaults.standard.bool(forKey: "is_guest") == true {
            showErrorAlertWithMsg(msg: "Please login to create campaign" ,controller:self)
        }
        else if getStripId == nil
        {
            let get_StripId = UserDefaults.standard.string(forKey:"stripe_id")
            if get_StripId == nil
            {
                let alert = UIAlertController(title: "Nexter", message: "Please you have not added stripe account", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "Add Stripe", style: .default, handler: { action in
                    let cont = StripeController.init(nibName: "StripeController", bundle: nil)
                    cont.checkCampaign = true
                    self.navigationController?.pushViewController(cont, animated: true)
                }))
                alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { action in

                }))
                self.present(alert, animated: true, completion: nil)
            }
            else
            {
                let cont = FillCampaignVC.init(nibName: "FillCampaignVC", bundle: nil)
                self.navigationController?.pushViewController(cont, animated: true)
            }
           
//          showErrorAlertWithMsg(msg: "Please you have not added stripe account" ,controller:self)
        }
        else
        {
            let cont = FillCampaignVC.init(nibName: "FillCampaignVC", bundle: nil)
            self.navigationController?.pushViewController(cont, animated: true)
        }
    }
    func getallCompaignMethod(para:[String:Any],token:String?,isload:Bool?)
    {
        if isload == false
        {
            self.getCompaign = []
            self.currentPage = 0
        }else{
            if totalRecod == getCompaign.count &&  getCompaign.count > 0
            {
                return
            }
        }
        APIManager.shared.getCompaignAPIMethod(parameters: para, ApiUrl: API.BASE_URL + (API.campaign) + "?page=" + "\(self.currentPage + 1)", token:token, isload:isload ) { response in
            let getResponse = response as? compaignModel
          //  DispatchQueue.main.async {
            DispatchQueue.main.async( execute: {
                let getCampaignArr = getResponse?.communities ?? []
                self.currentPage = getResponse?.meta?.currentPage ?? 1
                self.totalRecod = getResponse?.meta?.total ?? 1
                print("%d***************",self.currentPage)
                self.getCompaign.append(contentsOf: getCampaignArr)
                self.tableView.reloadData()
                })
           //}
        }
    }
    
     
    
    func getsearchCompaignMethod(para:[String:Any],token:String?,isload:Bool?)
    {
        if isload == false
        {
            self.getCompaign = []
            self.currentPage = 0
        }else{
            if totalRecod == getCompaign.count
            {
                return
            }
        }
        let apiUrl = API.BASE_URL + (API.searchCampaign) + "/\(txtSearch.text!)?page=" + "\(self.currentPage + 1)"
        let encodedString = apiUrl.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)

        print("apiUrl ::",apiUrl)
        APIManager.shared.getsearchCompaignAPIMethod(parameters: para, ApiUrl: encodedString , token:token, isload:isload ) { response in
            let getResponse = response as? searchcompaignModel
          //  DispatchQueue.main.async {
            DispatchQueue.main.async( execute: {
                let getCampaignArr = getResponse?.communities ?? []
                self.currentPage = getResponse?.meta?.currentPage ?? 1
                self.totalRecod = getResponse?.meta?.total ?? 1
                print("%d***************",self.currentPage)
                self.getCompaign.append(contentsOf: getCampaignArr)
                self.tableView.reloadData()
                })
           //}
        }
    }
    
}

extension AllCampaignVC: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == txtSearch {
//            let currentText = textField.text! as NSString
//            let updatedText = currentText.replacingCharacters(in: range , with: string)
//            placeAutocomplete(search: updatedText)
            
            NSObject.cancelPreviousPerformRequests(
                withTarget: self,
                selector: #selector(self.searchCampaign),
                object: nil)
            self.perform(
                #selector(self.searchCampaign),
                with: nil,
                afterDelay: 0.5)
            
        }
        return true
    }
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
         
        return true
    }
    
    @objc func searchCampaign()  {
        
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                getStripId = userData.data?.user?.stripeID
                if getStripId == nil {
                    allCampBtn.isHidden = true
                }
                if self.txtSearch.text! == ""
                {
                    self.getallCompaignMethod(para: [:], token: userData.data?.token, isload:false)
                }else{
                    self.getsearchCompaignMethod(para: [:], token: userData.data?.token, isload:false)
                }
            }
        }
        
    }
}


extension AllCampaignVC:  UITableViewDataSource,UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
           return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  self.getCompaign.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
      
        let cell1 = tableView.dequeueReusableCell(withIdentifier: "AllCampaignCell", for: indexPath) as! AllCampaignCell
        if self.getCompaign.count > 0 {
            let dict = self.getCompaign[indexPath.row]
            cell1.foodLbl.text = dict.title
            cell1.goalLbl.text = "$" + (dict.amount ?? "0.0").currencyConversion
            cell1.covidLbl.text = dict.description
            cell1.byLbl.text = dict.user?.name
            cell1.proImg.sd_setImage(with: URL(string: API.BASE_URL_image + (dict.image ?? "")), placeholderImage: UIImage(named: "image.png"))
            let getStatus = Float(dict.status ?? "")
            
            if dict.received_percentage != nil {
                cell1.progressView.progress = Float(dict.received_percentage ?? 0)/100.0
            }else{
                cell1.progressView.progress = 0.0
            }
            cell1.viewBtn.isHidden = true
            cell1.viewBtnHeight.constant = 0
            
            cell1.btnReportCampaign.isHidden = true
            
        }
                
        return cell1
        
    }
     
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let dict = self.getCompaign[indexPath.row]
        let cont = AllCampaignDetailVC.init(nibName: "AllCampaignDetailVC", bundle: nil)
        cont.getCompaignId = dict.id
        self.navigationController?.pushViewController(cont, animated: true)
    }
    
}

extension String {
    var currencyConversion: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
        formatter.decimalSeparator = "."
        formatter.groupingSeparator = ","

        let number = NSNumber(value: Double(self) ?? 0.0)
        let formattedValue = formatter.string(from: number)!
        return "\(formattedValue)"

    }
}


