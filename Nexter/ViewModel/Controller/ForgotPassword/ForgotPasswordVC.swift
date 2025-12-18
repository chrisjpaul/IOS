//
//  ForgotPasswordVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 06/01/23.
//

import UIKit

class ForgotPasswordVC: UIViewController {

    @IBOutlet weak var emailTxt: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        emailTxt.attributedPlaceholder = NSAttributedString(
            string: "Email",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(named: "Color_placeholder")!]
        )
    }


    @IBAction func backAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func resetEmailAction(_ sender: Any) {
//        let cont = ResetPasswordVC.init(nibName: "ResetPasswordVC", bundle: nil)
//        self.navigationController?.pushViewController(cont, animated: true)
        if emailTxt.text == "" {
           showErrorAlertWithMsg(msg: "Please enter email" ,controller:self)
       }
       else if isValidEmail(testStr: self.emailTxt.text ?? "") == false {
           showErrorAlertWithMsg(msg: "Please enter valid email" ,controller:self)
       }
        else
        {
            let para:[String:Any] = ["email":emailTxt.text ?? ""]
            self.forgotPasswordAPI(para: para)
        }
    }
    func forgotPasswordAPI(para:[String:Any])  {
        
        APIManager.shared.forgotPasswordMethod(parameters: para, ApiUrl: API.BASE_URL + (API.forgot_password), token: "") { resposne in
            
            let getResponse = resposne as? Forgot
            if getResponse?.success == true
            {
                DispatchQueue.main.async {
                    let alert = UIAlertController(title: "Nexter", message: getResponse?.message ?? "", preferredStyle: .alert)
                    let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in
                        let storyboard = UIStoryboard.init(name: "Main", bundle: nil)
                        let cont = storyboard.instantiateViewController(withIdentifier: "VerifyPasswordVC") as! VerifyPasswordVC
                        cont.getEmailId = self.emailTxt.text ?? ""
                        self.navigationController?.pushViewController(cont, animated: true)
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
