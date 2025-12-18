//
//  VerifyPasswordVC.swift
//  Reema
//
//  Created by developer on 09/05/22.
//

import UIKit

class VerifyPasswordVC: UIViewController, UITextFieldDelegate {
    
    @IBOutlet weak var tf1: UITextField!
    @IBOutlet weak var tf2: UITextField!
    @IBOutlet weak var tf3: UITextField!
    @IBOutlet weak var tf4: UITextField!
    @IBOutlet weak var tf5: UITextField!
    @IBOutlet weak var tf6: UITextField!
//    @IBOutlet weak var requesrBtn: UIButton!
    @IBOutlet weak var enterCodeLbl: UILabel!
    @IBOutlet weak var verifyLbl: UILabel!
    @IBOutlet weak var saveBtn: UIButton!
    
    @IBOutlet weak var navView: UIView!
//    @IBOutlet weak var donotRbCodeLbl: UILabel!
    let yourAttributes: [NSAttributedString.Key: Any] = [
        .font: UIFont.systemFont(ofSize: 14),
        .foregroundColor: UIColor.white,
        .underlineStyle: NSUnderlineStyle.single.rawValue
    ]
    var getResponse:Forgot?
    var getEmailId:String?
    var isSignup:Bool?
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        let attributeString = NSMutableAttributedString(
               string: "Request again",
               attributes: yourAttributes
            )
        
        tf1.textContentType = .oneTimeCode
        tf2.textContentType = .oneTimeCode
        tf3.textContentType = .oneTimeCode
        tf4.textContentType = .oneTimeCode
        tf5.textContentType = .oneTimeCode
        tf6.textContentType = .oneTimeCode
        
//        requesrBtn.setAttributedTitle(attributeString, for: .normal)
        tf1.delegate = self
        tf2.delegate = self
        tf3.delegate = self
        tf4.delegate = self
        tf5.delegate = self
        tf6.delegate = self

        tf1.addTarget(self, action: #selector(self.textFieldDidChange(textField:)), for: UIControl.Event.editingChanged)
        tf2.addTarget(self, action: #selector(self.textFieldDidChange(textField:)), for: UIControl.Event.editingChanged)
        tf3.addTarget(self, action: #selector(self.textFieldDidChange(textField:)), for: UIControl.Event.editingChanged)
        tf4.addTarget(self, action: #selector(self.textFieldDidChange(textField:)), for: UIControl.Event.editingChanged)
        tf5.addTarget(self, action: #selector(self.textFieldDidChange(textField:)), for: UIControl.Event.editingChanged)
        tf6.addTarget(self, action: #selector(self.textFieldDidChange(textField:)), for: UIControl.Event.editingChanged)

    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        tf1.becomeFirstResponder()
//        donotRbCodeLbl.text = "Didn’t receive again?"
//        let signUpTitle = NSAttributedString(string:"Request again",
//                                             attributes: [NSAttributedString.Key.foregroundColor : UIColor.init(named: "DarkBlue")!])
//        self.requesrBtn.setAttributedTitle(signUpTitle, for: .normal)
        self.saveBtn.setTitle("Save", for: .normal)

    }
    @objc func textFieldDidChange(textField: UITextField){
        
        let text = textField.text
        
        if text?.utf16.count==1{
            switch textField{
            case tf1:
                tf2.becomeFirstResponder()
            case tf2:
                tf3.becomeFirstResponder()
            case tf3:
                tf4.becomeFirstResponder()
            case tf4:
                tf5.becomeFirstResponder()
            case tf5:
                tf6.becomeFirstResponder()
            case tf6:
                tf6.resignFirstResponder()
            default:
                break
            }
        }else{
           print("ttttttt")
        }
        
        if  text?.count == 0 {
            switch textField{
            case tf1:
                tf1.becomeFirstResponder()
            case tf2:
                tf1.becomeFirstResponder()
            case tf3:
                tf2.becomeFirstResponder()
            case tf4:
                tf3.becomeFirstResponder()
            case tf5:
                tf4.becomeFirstResponder()
            case tf6:
                tf5.becomeFirstResponder()
            default:
                break
            }
        }
    }
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        
        textField.text = ""
    }
    
    
    @IBAction func saveAction(_ sender: Any) {
        if tf1.text == "" || tf2.text == "" || tf3.text == "" || tf4.text == "" || tf5.text == "" || tf6.text == "" {
                self.showErrorAlertWithMsg(msg:  "Please enter a valid otp" ,controller:self)
            } else {
                // Break up the OTP concatenation into simpler steps
                let part1 = tf1.text ?? ""
                let part2 = tf2.text ?? ""
                let part3 = tf3.text ?? ""
                let part4 = tf4.text ?? ""
                let part5 = tf5.text ?? ""
                let part6 = tf6.text ?? ""
                
                let otp = part1 + part2 + part3 + part4 + part5 + part6
                
                // Create parameters for the request
                let para: [String: Any] = [
                    "token": otp,
                    "email": getEmailId ?? ""
                ]
                
                self.verifyOtp(para: para, resend: false)
            }
        }
    
    @IBAction func requestAction(_ sender: Any) {
        var para:[String:Any] = [:]
        if isSignup == true {
            para = ["action":"resendaccount",
                                    "email":getEmailId ?? ""
                                   ]
        }
        else
        {
            para = ["action":"resendresetpass",
                                    "email":getEmailId ?? ""
                                   ]
        }
        self.forgotPasswordAPI(para: para, resend: true)
    }
    @IBAction func backAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    func forgotPasswordAPI(para:[String:Any], resend:Bool?)  {
        
        APIManager.shared.forgotPasswordMethod(parameters: para, ApiUrl: API.BASE_URL + (API.forgot_password), token: "") { resposne in
            
            let getResponse = resposne as? Forgot
            if getResponse?.success == true
            {
                DispatchQueue.main.async {
                    let alert = UIAlertController(title: "Nexter", message: getResponse?.message ?? "", preferredStyle: .alert)
                    let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in
    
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
    func verifyOtp(para:[String:Any], resend:Bool?)
    {
        APIManager.shared.verifyOTP(parameters:para , ApiUrl: API.BASE_URL + (API.verifypin)) { respone in
            self.getResponse = respone as? Forgot
            
            if self.getResponse?.success == true
            {
                DispatchQueue.main.async {
                    let alert = UIAlertController(title: "Nexter", message: self.getResponse?.message ?? "", preferredStyle: .alert)
                    let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in
                        let cont = ResetPasswordVC.init(nibName: "ResetPasswordVC", bundle: nil)
                        self.navigationController?.pushViewController(cont, animated: true)
                    }
                    alert.addAction(okAction)
                    self.present(alert, animated: true, completion: nil)
                }
            }
            else
            {
                self.showErrorAlertWithMsg(msg: self.getResponse?.message ?? "" ,controller:self)

            }
        }
    }
}
