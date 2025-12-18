//
//  PostVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 14/01/23.
//

import UIKit

class PostVC: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var navTitleLbl: UILabel!
    var getPost: [PostData] = []
    var currentPage:Int = 0

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.tableView.register(UINib(nibName: "CommunityCell", bundle: nil), forCellReuseIdentifier: "CommunityCell")
        
       
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                getPostMethod(para: [:], token: userData.data?.token, isLoad: true)
            }
        }
        tableView.addLoadMore(action: { [weak self] in
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                    let decoder = JSONDecoder()
                    if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                        self?.getPostMethod(para: [:], token: userData.data?.token, isLoad: true)
                        self?.tableView.stopLoadMore()
                    }
                }
            }
        })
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
          //  DispatchQueue.main.async {
                DispatchQueue.main.async( execute: {
                self.showErrorAlertWithMsg(msg: getResponse?.message ?? "" ,controller:self)
                let defaults = UserDefaults.standard
                 defaults.set("", forKey: "save_On_Login_Register")
                let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                let cont = storyBaord.instantiateViewController(withIdentifier: "WelcomeVC") as! WelcomeVC
                let nav = UINavigationController(rootViewController: cont)
                UIApplication.shared.windows.first?.rootViewController = nav
            })
        }
    }
    @IBAction func backAction(_ sender: Any) {
        
    }
    @IBAction func addAction(_ sender: Any) {
       
    }
    func getPostMethod(para:[String:Any],token:String?, isLoad:Bool?)
    {
        if isLoad == false
        {
            self.getPost = []
            self.currentPage = 0
        }
        APIManager.shared.getPostMethod(parameters: para, ApiUrl: API.BASE_URL + (API.posts) + "?page=" + "\(self.currentPage + 1)" , token: token, isLoad: isLoad) { response in
            let getresponse = response as? Post
            if getresponse?.status == "success"
            {
                DispatchQueue.main.sync {
                   let postData = getresponse?.data ?? []
                    self.getPost = postData
                    self.currentPage = getresponse?.meta?.currentPage ?? 1
                    print("%d***********", self.currentPage)
                    self.tableView.reloadData()
                }
            }
        }
    }
}
extension PostVC:  UITableViewDataSource,UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
           return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.getPost.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
      
        let cell1 = tableView.dequeueReusableCell(withIdentifier: "CommunityCell", for: indexPath) as! CommunityCell
        
        if self.getPost.count > 0 {
            let dict = self.getPost[indexPath.row]
            cell1.titleLbl.text = dict.title
            cell1.detailLbl.text = dict.description
            let getPostImg = dict.postImages
            if getPostImg?.count ?? 0 > 0 {
                let postObj = getPostImg?[0]
                cell1.communityImg.sd_setImage(with: URL(string: API.BASE_URL_image + (postObj?.itemName ?? "")), placeholderImage: UIImage(named: "image.png"))
                
            }
        }
        return cell1
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let dict = self.getPost[indexPath.row]
        let cont = PostsDetailVC.init(nibName: "PostsDetailVC", bundle: nil)
        cont.getpostID = dict.id
        cont.getBlog = dict
        self.navigationController?.pushViewController(cont, animated: true)
    }
//    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        return 400
//    }
//
}
