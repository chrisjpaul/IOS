//
//  ChangePasswordVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 04/03/23.
//

import UIKit

class ChangePasswordVC: UIViewController {
    
    @IBOutlet weak var currentpswTxt: UITextField!
    
    @IBOutlet weak var confirmpswBtn: UIButton!
    @IBOutlet weak var newpswBtn: UIButton!
    @IBOutlet weak var currentPswBtn: UIButton!
    @IBOutlet weak var confirmpswTxt: UITextField!
    @IBOutlet weak var newpswTxt: UITextField!
    var currentClick = true
    var newClick = true
    var confirmClick = true

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }
    
    @IBAction func backACtion(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func submitACtion(_ sender: Any) {
        if currentpswTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter current password" ,controller:self)
        }
        else if newpswTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter new password" ,controller:self)
            
        }
        else if confirmpswTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please confirn password" ,controller:self)
        }
        else if newpswTxt.text != confirmpswTxt.text {
            showErrorAlertWithMsg(msg: "Please match correct password" ,controller:self)
        }
        else
        {
            if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                let decoder = JSONDecoder()
                if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                    let para:[String:Any] = ["old_password":currentpswTxt.text ?? "", "new_password":newpswTxt.text ?? "", "confirm_password":confirmpswTxt.text ?? ""]
                    self.oldpasswordAPI(para: para, token:userData.data?.token)
                }
            }
          
        }
    }
    
    @IBAction func currentShowAction(_ sender: Any) {
        if currentClick {
                currentpswTxt.isSecureTextEntry = false
               currentPswBtn.setTitle("Hide", for: .normal)
            } else {
                currentpswTxt.isSecureTextEntry = true
                currentPswBtn.setTitle("Show", for: .normal)


            }
        currentClick = !currentClick
    }
    @IBAction func newpswAction(_ sender: Any) {
        if newClick {
                newpswTxt.isSecureTextEntry = false
               newpswBtn.setTitle("Hide", for: .normal)

            } else {
                newpswTxt.isSecureTextEntry = true
                newpswBtn.setTitle("Show", for: .normal)

            }
        newClick = !newClick
    }
    @IBAction func confirmpswAction(_ sender: Any) {
        if confirmClick {
                confirmpswTxt.isSecureTextEntry = false
               confirmpswBtn.setTitle("Hide", for: .normal)

            } else {
                confirmpswTxt.isSecureTextEntry = true
                confirmpswBtn.setTitle("Show", for: .normal)
            }
        confirmClick = !confirmClick
    }
    func oldpasswordAPI(para:[String:Any],token:String?)
    {
        APIManager.shared.oldPasswordMethod(parameters: para, ApiUrl: API.BASE_URL + "\(API.change_password)", token: token ?? "") { response in
            let getresponse = response as? Forgot
            if getresponse?.status == 200
            {
                DispatchQueue.main.async {
                    let alert = UIAlertController(title: "Nexter", message: getresponse?.message ?? "", preferredStyle: .alert)
                    let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in
                        let cont = LoginVC.init(nibName: "LoginVC", bundle: nil)
                        cont.fromchangePass = true
                        let nav = UINavigationController(rootViewController: cont)
                        UIApplication.shared.windows.first?.rootViewController = nav
                    }
                    alert.addAction(okAction)
                    self.present(alert, animated: true, completion: nil)
                }
            }
            else
            {
                self.showErrorAlertWithMsg(msg: getresponse?.message ?? "" ,controller:self)
            }
        }
    }
}
