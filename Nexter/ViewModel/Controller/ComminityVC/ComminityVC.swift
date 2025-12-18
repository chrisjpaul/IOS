//
//  ComminityVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 14/01/23.
//

import UIKit
import SDWebImage
import Refreshable
import CoreLocation

class ComminityVC: UIViewController, CLLocationManagerDelegate {

    @IBOutlet weak var navTitleLbl: UILabel!
    @IBOutlet weak var tableView: UITableView!
    var communityList:[Community] = []
    var getMeta:Meta?
    var currentPage:Int = 0
    var locationManager:CLLocationManager!
    var currentLocationStr = ""
    var getUserCompaignDetail:[UserCompaignDetail]?

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.tableView.register(UINib(nibName: "CommunityCell", bundle: nil), forCellReuseIdentifier: "CommunityCell")
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                determineCurrentLocation(isloadMore: true)
            }
        }
        tableView.addLoadMore(action: { [weak self] in
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                    let decoder = JSONDecoder()
                    if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                        self?.determineCurrentLocation(isloadMore:true)
                        self?.tableView.stopLoadMore()
                    }
                }
            }
        })
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.isHidden = true
//        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
//            let decoder = JSONDecoder()
//            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
//                getComminityMethod(para: [:], token: userData.data?.token,isloadMore: false)
//            }
//        }
//        tableView.addLoadMore(action: { [weak self] in
//            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
//                if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
//                    let decoder = JSONDecoder()
//                    if let userData = try? decoder.decode(Login.self, from: savedPerson) {
//                        self?.getComminityMethod(para: [:], token: userData.data?.token,isloadMore: true)
//                        self?.tableView.stopLoadMore()
//                    }
//                }
//            }
//        })

    }
    
    func determineCurrentLocation(isloadMore:Bool?) {
        locationManager = CLLocationManager()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.requestAlwaysAuthorization()
        DispatchQueue.main.async {
            if CLLocationManager.locationServicesEnabled() {
                self.locationManager.startUpdatingLocation()
            }
        
            if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                let decoder = JSONDecoder()
                if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                    self.getNearByMethod(para:[:] , token: userData.data?.token, lat: "\(self.locationManager.location?.coordinate.latitude ?? 30.7333)", long: "\(self.locationManager.location?.coordinate.longitude ?? 76.7794)", isloadMore: isloadMore)

                }
            }
        }
    }
    func getNearByMethod(para:[String:Any], token:String?, lat:String?, long:String?, isloadMore:Bool?)
    {
        if isloadMore == false
           {
             self.getUserCompaignDetail = []
             self.currentPage = 0
   
           }
        APIManager.shared.getNearByCommunityAPIMethod(parameters: para, ApiUrl: API.BASE_URL + (API.nearbycommunity) + (lat ?? "") + ("/") + (long ?? "") + "?page=" + "\(self.currentPage + 1)", token: token, isloadMore: isloadMore) { respone in
            let getResponse = respone as? NearBy
            if getResponse?.success == true
            {
                DispatchQueue.main.async {
                    self.getUserCompaignDetail = getResponse?.userCompaigns
                    self.tableView.reloadData()
                    if  (self.getUserCompaignDetail?.count ?? 0) == 0
                    {
                        self.showErrorAlertWithMsg(msg: "Discover nearby communities within a 5-mile radius." ,controller:self)
                    }
                }
            }
        }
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
    @IBAction func addlocationAction(_ sender: Any) {
        let cont = CommuniyMapVC.init(nibName: "CommuniyMapVC", bundle: nil)
        self.navigationController?.pushViewController(cont, animated: true)
    }
    @IBAction func backAction(_ sender: Any) {
    }
//    func getComminityMethod(para:[String:Any],token:String?, isloadMore:Bool?)
//    {
//        if isloadMore == false
//        {
//          self.communityList = []
//         self.currentPage = 0
//
//        }
//        APIManager.shared.getCommunityAPIMethod(parameters: para, ApiUrl: API.BASE_URL + (API.communities) + "?page=" + "\(self.currentPage + 1)", token:token, isloadMore: isloadMore ) { response in
//            let getResponse = response as? communityModel
//           // DispatchQueue.main.async {
//                DispatchQueue.main.async( execute: {
//                self.getMeta = getResponse?.meta
//                self.currentPage = self.getMeta?.currentPage ?? 1
//                print("%d*****************",self.currentPage)
//                let getCommunityList = getResponse?.communities ?? []
//                self.communityList.append(contentsOf: getCommunityList)
//                self.tableView.reloadData()
//            })
//        }
//    }
}
extension ComminityVC:  UITableViewDataSource,UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
           return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {

//        return self.communityList.count
        return self.getUserCompaignDetail?.count ?? 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
      
        let cell1 = tableView.dequeueReusableCell(withIdentifier: "CommunityCell", for: indexPath) as! CommunityCell
        if self.getUserCompaignDetail?.count ?? 0 > 0 {
            let dict = self.getUserCompaignDetail?[indexPath.row]
            cell1.titleLbl.text = dict?.title
            cell1.detailLbl.text = dict?.description
            cell1.communityImg.sd_setImage(with: URL(string: API.BASE_URL_image + (dict?.image ?? "")), placeholderImage: UIImage(named: "image.png"))
        }
            return cell1
        
    }
//    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat
//    {
//        return 300
//    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let dict = self.getUserCompaignDetail?[indexPath.row]
        let cont = CommunityDetailVC.init(nibName: "CommunityDetailVC", bundle: nil)
        cont.communityId = dict?.id
        self.navigationController?.pushViewController(cont, animated: true)
    }
}
