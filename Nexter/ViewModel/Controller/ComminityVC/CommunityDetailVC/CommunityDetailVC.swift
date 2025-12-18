//
//  CommunityDetailVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 12/02/23.
//

import UIKit

class CommunityDetailVC: UIViewController {

    @IBOutlet weak var comImg: UIImageView!
    @IBOutlet weak var desLbl: UILabel!
    @IBOutlet weak var titleLbl: UILabel!
    var getDetail:Data_Class?
    var communityId:Int?
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                
                getComminityMethod(para: [:], token: userData.data?.token,communityID:self.communityId)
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
    func getComminityMethod(para:[String:Any],token:String?, communityID:Int?)
    {
        APIManager.shared.getCommunityDetailAPIMethod(parameters: para, ApiUrl: API.BASE_URL + (API.communitiesDeat) + "\(communityID ?? 0)", token:token ) { response in
            let getResponse = response as? communityDetail
            DispatchQueue.main.async {
                if getResponse?.status == "success" {
                    self.getDetail = getResponse?.data
                    self.titleLbl.text = self.getDetail?.title
                    self.desLbl.text = self.getDetail?.description
                    self.comImg.sd_setImage(with: URL(string: API.BASE_URL_image + (self.getDetail?.image ?? "")), placeholderImage: UIImage(named: "image.png"))
                }
            }
        }
    }
}
