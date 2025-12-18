//
//  PersonalStoryVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 15/01/23.
//

import UIKit

class PersonalStoryVC: UIViewController {
    @IBOutlet weak var navTitleLbl: UILabel!
    
    @IBOutlet weak var tableView: UITableView!
    var communityId:Int?
    var getStoryData: [storyData] = []
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
      self.tableView.register(UINib(nibName: "PersonalStoryCell", bundle: nil), forCellReuseIdentifier: "PersonalStoryCell")
        
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                self.getStoryData(token: userData.data?.token ?? "")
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
    func getStoryData(token:String?)
    {
        APIManager.shared.getStoryAPIMethod(parameters: [:], ApiUrl: API.BASE_URL + API.stories, token: token) { response in
            let getReponse = response as? Story
            if getReponse?.status == "success"
            {
                DispatchQueue.main.async {
                    self.getStoryData = getReponse?.data ?? []
                    self.tableView.reloadData()
                }
            }
        }
    }
}
extension PersonalStoryVC:  UITableViewDataSource,UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
       return 1
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return  self.getStoryData.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
      
        let cell1 = tableView.dequeueReusableCell(withIdentifier: "PersonalStoryCell", for: indexPath) as! PersonalStoryCell
        let getData = self.getStoryData[indexPath.row]
        cell1.desLbl.text = getData.message
        cell1.titleLbl.text = getData.user?.name
        cell1.img.sd_setImage(with: URL(string: API.BASE_URL_image + (  getData.user?.image ?? "")), placeholderImage: UIImage(named: "image.png"))
//        print("images/user.jpg ::",API.BASE_URL_image + (  getData.user?.image ?? ""))
//        let createdTime = getDate(dateStr: getData.createdAt ?? "")
                
        cell1.lblTime.text = getData.createdAt?.convertDateFormatter(format: "yyyy-MM-dd'T'HH:mm:ss.SSSZ", formatter: "MMM d, yyyy")
        
        return cell1
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
    
    func getDate(dateStr: String) -> Date? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        dateFormatter.timeZone = TimeZone.current
        dateFormatter.locale = Locale.current
        return dateFormatter.date(from: dateStr) // replace Date String
    }
    
}
