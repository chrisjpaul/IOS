//
//  LoginVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 06/01/23.
//

import UIKit

class LoginVC: UIViewController {

    @IBOutlet weak var loginBtn: UIButton!
    @IBOutlet weak var showBtn: UIButton!
    @IBOutlet weak var passwordTxt: UITextField!
    @IBOutlet var emailTxt: UITextField!
    var regData:Login?
    var fromchangePass:Bool?
    var currentClick:Bool = true
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        passwordTxt.attributedPlaceholder = NSAttributedString(
            string: "Password",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(named: "Color_placeholder")!]
        )
        emailTxt.attributedPlaceholder = NSAttributedString(
            string: "Email",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(named: "Color_placeholder")!]
        )
        passwordTxt.isSecureTextEntry = true
        passwordTxt.autocorrectionType = .no
        emailTxt.autocorrectionType = .no
#if targetEnvironment(simulator)
        emailTxt.text = "pk.parshar9197@gmail.com"
        passwordTxt.text = "Tango@123"
        //MonyGoodForHealth#@!123
        //98685 44311
#else
        // your real device code
#endif
        
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.isHidden = true
        if fromchangePass == true {
            loginBtn.isHidden = true
        }
    }
    @IBAction func showAction(_ sender: Any) {
        
        if currentClick {
                passwordTxt.isSecureTextEntry = false
                showBtn.setTitle("Hide", for: .normal)
            } else {
                passwordTxt.isSecureTextEntry = true
                showBtn.setTitle("Show", for: .normal)
            }
        currentClick = !currentClick
    }
    @IBAction func loginAction(_ sender: Any) {
        if emailTxt.text == "" {
           showErrorAlertWithMsg(msg: "Please enter email" ,controller:self)
       }
       else if isValidEmail(testStr: self.emailTxt.text ?? "") == false {
           showErrorAlertWithMsg(msg: "Please enter valid email" ,controller:self)
       }
       else if passwordTxt.text == ""
       {
           showErrorAlertWithMsg(msg: "Please enter password" ,controller:self)
       }
       else
       {
           UserDefaults.standard.set(false, forKey: "is_signupSucessFull")

               let getDeviceToken = UserDefaults.standard.value(forKey: "fcm_token")
               let para:[String:Any] = ["device_token":getDeviceToken ?? "", "password":passwordTxt.text ?? "", "email":emailTxt.text ?? ""]
               registerAPI(para)
       }
    }
    @IBAction func forgotPassword(_ sender: Any) {
        let cont = ForgotPasswordVC.init(nibName: "ForgotPasswordVC", bundle: nil)
        self.navigationController?.pushViewController(cont, animated: true)
    }
    @IBAction func backAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    func registerAPI(_ para:[String:Any])
    {
        APIManager.shared.registerApiMethod(parameters: para, ApiUrl: API.BASE_URL + (API.login),isLogin: true) { response in
            let getResponce = response
            self.regData = getResponce as? Login
            DispatchQueue.main.async {
                let data = self.regData?.data
                let message = self.regData?.message
                let status = self.regData?.status
                let encoder = JSONEncoder()
                if let encoded = try? encoder.encode(self.regData) {
                    let defaults = UserDefaults.standard
                    defaults.set(encoded, forKey: "save_On_Login_Register")
                }
                if status == "success" {
                    let alert = UIAlertController(title: "Nexter", message: message ?? "", preferredStyle: .alert)
                    let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in
                            UserDefaults.standard.set(false, forKey: "is_guest")

                                let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                                let cont = storyBaord.instantiateViewController(withIdentifier: "TabBarContollerVC") as! TabBarContollerVC
                                let nav = UINavigationController(rootViewController: cont)
                                UIApplication.shared.windows.first?.rootViewController = nav
                    }
                    alert.addAction(okAction)
                    self.present(alert, animated: true, completion: nil)
                }
                else{
                    self.showErrorAlertWithMsg(msg: message ?? "" ,controller:self)
                }
            }

        }
    }
}
