//
//  WelcomeVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 06/01/23.
//

import UIKit

class WelcomeVC: UIViewController {
    var regData:Login?
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                if userData.data?.user?.id != nil {
                    let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                    let cont = storyBaord.instantiateViewController(withIdentifier: "TabBarContollerVC") as! TabBarContollerVC
                    let nav = UINavigationController(rootViewController: cont)
                    UIApplication.shared.windows.first?.rootViewController = nav
                }
            }
        }
    }
    @IBAction func guestAction(_ sender: Any) {
        
        APIManager.shared.postGuestUserMethod(ApiUrl: API.BASE_URL + (API.guestlogin)) { response in
            let getResponce = response
            self.regData = getResponce as? Login
            DispatchQueue.main.async {
                let message = self.regData?.message
                let status = self.regData?.status
                let encoder = JSONEncoder()
                if let encoded = try? encoder.encode(self.regData) {
                    let defaults = UserDefaults.standard
                    defaults.set(encoded, forKey: "save_On_Login_Register")
                }
                if status == "success" {
                    UserDefaults.standard.set(true, forKey: "is_guest")
                    let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                    let cont = storyBaord.instantiateViewController(withIdentifier: "TabBarContollerVC") as! TabBarContollerVC
                    let nav = UINavigationController(rootViewController: cont)
                    UIApplication.shared.windows.first?.rootViewController = nav
                }
                else{
                    self.showErrorAlertWithMsg(msg: message ?? "" ,controller:self)
                }
            }
        }
    }

    @IBAction func signupAction(_ sender: Any) {
        let cont = SignUpVC.init(nibName: "SignUpVC", bundle: nil)
        self.navigationController?.pushViewController(cont, animated: true)
    }
    @IBAction func loginAction(_ sender: Any) {
        let cont = LoginVC.init(nibName: "LoginVC", bundle: nil)
        self.navigationController?.pushViewController(cont, animated: true)
    }
}
