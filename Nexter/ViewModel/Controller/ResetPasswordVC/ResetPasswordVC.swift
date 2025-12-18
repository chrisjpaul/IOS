//
//  ResetPasswordVC.swift
//  smartpatch
//
//  Created by Shailendra Yadav on 05/02/23.
//  Copyright © 2023 Bitcot. All rights reserved.
//

import UIKit

class ResetPasswordVC: UIViewController {
    
    @IBOutlet weak var emailTxt: SGTextField!
    @IBOutlet weak var passwordTxt: SGTextField!
    @IBOutlet weak var confirmPasswordTxt: SGTextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
      
    }
    @IBAction func saveAction(_ sender: Any) {
         if emailTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter email" ,controller:self)
        }
        else if isValidEmail(testStr: self.emailTxt.text ?? "") == false {
            showErrorAlertWithMsg(msg: "Please enter valid email" ,controller:self)
        }
        else if passwordTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter password" ,controller:self)
        }
        else if confirmPasswordTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please confirn password" ,controller:self)
        }
        else if passwordTxt.text != confirmPasswordTxt.text {
         showErrorAlertWithMsg(msg: "Please match correct password" ,controller:self)
        }
        else
        {
            let para:[String:Any] = ["email":self.emailTxt.text ?? "", "password":passwordTxt.text ?? "", "password_confirmation":confirmPasswordTxt.text ?? ""]
            self.resetPasswordMethod(para: para)
        }
    }
    @IBAction func backAction(_ sender: Any) {
       self.navigationController?.popViewController(animated: true)
    }
    func resetPasswordMethod(para:[String:Any])
    {
        APIManager.shared.resetPasswordMethod(parameters: para, ApiUrl: API.BASE_URL + (API.reset_password)) { response in
            
            let getResponse = response as? resetModel
             if getResponse?.success == true
            {
                DispatchQueue.main.async {
                    let alert = UIAlertController(title: "Nexter", message: getResponse?.message ?? "", preferredStyle: .alert)
                    let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in

                        let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                        let cont = storyBaord.instantiateViewController(withIdentifier: "WelcomeVC") as! WelcomeVC
                        let nav = UINavigationController(rootViewController: cont)
                        UIApplication.shared.windows.first?.rootViewController = nav
                    }
                    alert.addAction(okAction)
                    self.present(alert, animated: true, completion: nil)
                }
            }
            else
            {
                self.showErrorAlertWithMsg(msg: getResponse?.message ?? "" ,controller:self)
            }
        }
    }
}

