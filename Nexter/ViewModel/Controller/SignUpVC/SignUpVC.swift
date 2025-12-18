//
//  SignUpVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 06/01/23.
//

import UIKit

class SignUpVC: UIViewController,UIWebViewDelegate {

    @IBOutlet weak var lastNameTxt: UITextField!
    @IBOutlet weak var confirmPasswordTxt: UITextField!
    @IBOutlet weak var passwordTxt: UITextField!
    @IBOutlet weak var emailTxt: UITextField!
    @IBOutlet weak var showPasBtn: UIButton!
    @IBOutlet weak var confirmShow: UIButton!
    @IBOutlet weak var fullNameTxt: UITextField!
    
    @IBOutlet weak var imgCheck: UIImageView!
    @IBOutlet weak var lblAcceptTC: UILabel!
    
    
    var regData: Login?
    var iconClick = true
    var confirmClick = true
    
    var isAcceptTAndC = false

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        passwordTxt.autocorrectionType = .no
        emailTxt.autocorrectionType = .no
        fullNameTxt.autocorrectionType = .no
        confirmPasswordTxt.autocorrectionType = .no
        lastNameTxt.autocorrectionType = .no
        UserDefaults.standard.set("", forKey: "stripe_id")
        UserDefaults.standard.synchronize()
        
        self.setAttributeString()
        imgCheck.image = UIImage(named: "ic_unchecksquare")
        
        passwordTxt.attributedPlaceholder = NSAttributedString(
            string: "Password",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(named: "Color_placeholder")!]
        )
        emailTxt.attributedPlaceholder = NSAttributedString(
            string: "Email",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(named: "Color_placeholder")!]
        )
        fullNameTxt.attributedPlaceholder = NSAttributedString(
            string: "First Name",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(named: "Color_placeholder")!]
        )
        
        confirmPasswordTxt.attributedPlaceholder = NSAttributedString(
            string: "Confirm",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(named: "Color_placeholder")!]
        )
        lastNameTxt.attributedPlaceholder = NSAttributedString(
            string: "Last Name",
            attributes: [NSAttributedString.Key.foregroundColor: UIColor.init(named: "Color_placeholder")!]
        )
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.isHidden = true
        
    }
    
    func setAttributeString() {
        
        let text1 = "I accept Terms & Conditions and Privacy Policy."
        
        let lblOne1 = "Terms & Conditions"
        let lblOne2 = "Privacy Policy"
        
        let rangeOne1 = (text1 as NSString).range(of: lblOne1)
        let rangeOne2 = (text1 as NSString).range(of: lblOne2)
        
        let boldFont = UIFont(name: "Inter-Regular", size: 12.0)!
        
        let attributedString1 = NSMutableAttributedString(string:text1)
        attributedString1.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor(red: 10.0/255.0, green: 186.0/255.0, blue: 182.0/255.0, alpha: 1.0) , range: rangeOne1)
        attributedString1.addAttribute(NSAttributedString.Key.foregroundColor, value: UIColor(red: 10.0/255.0, green: 186.0/255.0, blue: 182.0/255.0, alpha: 1.0) , range: rangeOne2)
        attributedString1.addAttribute(NSAttributedString.Key.font, value: boldFont, range: rangeOne1)
        attributedString1.addAttribute(NSAttributedString.Key.font, value: boldFont, range: rangeOne2)
        
        self.lblAcceptTC.attributedText = attributedString1
        
        lblAcceptTC.isUserInteractionEnabled = true
        lblAcceptTC.addGestureRecognizer(UITapGestureRecognizer(target:self, action: #selector(tapLabel(gesture:))))
    }
    
    @IBAction func confirmShowMes(_ sender: Any) {
         if confirmClick {
                confirmPasswordTxt.isSecureTextEntry = false
             confirmShow.setTitle("Hide", for: .normal)
            } else {
                confirmPasswordTxt.isSecureTextEntry = true
                confirmShow.setTitle("Show", for: .normal)

            }
        confirmClick = !confirmClick
    }
    @IBAction func stripeAction(_ sender: UIButton) {
        
        let alert = UIAlertController(title: "Nexter", message:"if you have already stripe account then click YES otherwise click on NO", preferredStyle: .alert)
        let okAction = UIAlertAction(title: "YES", style: .default) { (action) -> Void in
            let cont = StripeController.init(nibName: "StripeController", bundle: nil)
            cont.stripeConntected = { () -> Void in
                cont.dismiss(animated: true, completion: {
                    self.showErrorAlertWithMsg(msg: "You are sucssesfully connected with stripe" ,controller:self)
                })
            }
            self.navigationController?.pushViewController(cont, animated: true)
        }
        let cancelAction = UIAlertAction(title: "NO", style: .default) { (action) -> Void in
            let cont = StripeController.init(nibName: "StripeController", bundle: nil)
            cont.isReg = true
            cont.stripeConntected = { () -> Void in
                cont.dismiss(animated: true, completion: {
                    self.showErrorAlertWithMsg(msg: "You are sucssesfully connected with stripe" ,controller:self)
                })
            }
            self.navigationController?.pushViewController(cont, animated: true)
        }
        alert.addAction(cancelAction)
        alert.addAction(okAction)
        self.present(alert, animated: true, completion: nil)
    }
    @IBAction func showAction(_ sender: Any) {
        if iconClick {
                passwordTxt.isSecureTextEntry = false
               showPasBtn.setTitle("Hide", for: .normal)

            } else {
                passwordTxt.isSecureTextEntry = true
                showPasBtn.setTitle("Show", for: .normal)

            }
            iconClick = !iconClick
    }
    @IBAction func backAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func loginAction(_ sender: Any) {
        
        if fullNameTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter first name" ,controller:self)
        }
        else  if fullNameTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter last name" ,controller:self)
        }
        else if emailTxt.text == "" {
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
        else if imgCheck.image == UIImage(named: "ic_unchecksquare") {
            showErrorAlertWithMsg(msg: "Please accept Terms & Conditions and Privacy Policy." ,controller:self)
        }
        else
        {
            let getDeviceToken = UserDefaults.standard.value(forKey: "fcm_token")
            let stripeId = UserDefaults.standard.value(forKey: "stripe_id")
    
            let para:[String:Any] = ["first_name":fullNameTxt.text ?? "","last_name":lastNameTxt.text ?? "","email":emailTxt.text ?? "","device_token":getDeviceToken ?? "", "password":passwordTxt.text ?? "", "password_confirmation":confirmPasswordTxt.text ?? "","stripe_id":stripeId ?? ""]
            registerAPI(para)
        }
        
    }
    
    @IBAction func btnAcceptTC(_ sender: Any) {
        if imgCheck.image == UIImage(named: "ic_checksquare") {
            self.imgCheck.image = UIImage(named: "ic_unchecksquare")
            self.isAcceptTAndC = false
        } else {
            self.imgCheck.image = UIImage(named: "ic_checksquare")
            self.isAcceptTAndC = true
        }
    }
    
    @IBAction func tapLabel(gesture: UITapGestureRecognizer) {
        
        let text = "I accept Terms & Conditions and Privacy Policy."
        
        let termsRange = (text as NSString).range(of: "Terms & Conditions")
        let privacyRange = (text as NSString).range(of: "Privacy Policy")
        
        if gesture.didTapAttributedTextInLabel(label: lblAcceptTC, inRange: termsRange) {
            print("Tapped terms")
            
            let url = URL(string: "https://nexterapp.nexterforall.com/privacy-policy")
            UIApplication.shared.open(url!)
            
        } else if gesture.didTapAttributedTextInLabel(label: lblAcceptTC, inRange: privacyRange) {
            print("Tapped privacy")
            
            let url = URL(string: "https://nexterapp.nexterforall.com/privacy-policy")
            UIApplication.shared.open(url!)
            
        } else {
            print("Tapped none")
        }
    }
    
    func registerAPI(_ para:[String:Any])
    {
        APIManager.shared.registerApiMethod(parameters: para, ApiUrl: API.BASE_URL + (API.register),isLogin: false) { response in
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
                    
                    let stripeId = UserDefaults.standard.value(forKey: "stripe_id")
                    
                    /*if (stripeId as? String) == ""
                    {
                        let alert = UIAlertController(title: "Nexter", message:"if you want to create campaign then click yes otherwise click on skip for Stripe", preferredStyle: .alert)
                        let okAction = UIAlertAction(title: "Yes", style: .default) { (action) -> Void in
                            UserDefaults.standard.set(true, forKey: "is_signupSucessFull")
                            let cont = StripeController.init(nibName: "StripeController", bundle: nil)
                            cont.isSignUpSucessfull = true
                            self.navigationController?.pushViewController(cont, animated: true)
                        }
                        let cancelAction = UIAlertAction(title: "Skip", style: .default) { (action) -> Void in
                            UserDefaults.standard.set(false, forKey: "is_guest")
                            UserDefaults.standard.set(false, forKey: "is_signupSucessFull")
                            let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                            let cont = storyBaord.instantiateViewController(withIdentifier: "TabBarContollerVC") as! TabBarContollerVC
                            let nav = UINavigationController(rootViewController: cont)
                            UIApplication.shared.windows.first?.rootViewController = nav
                        }
                        alert.addAction(cancelAction)
                        alert.addAction(okAction)
                        self.present(alert, animated: true, completion: nil)
                    }else{*/
                        UserDefaults.standard.set(false, forKey: "is_guest")
                        UserDefaults.standard.set(false, forKey: "is_signupSucessFull")
                        let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                        let cont = storyBaord.instantiateViewController(withIdentifier: "TabBarContollerVC") as! TabBarContollerVC
                        let nav = UINavigationController(rootViewController: cont)
                        UIApplication.shared.windows.first?.rootViewController = nav
                    //}
                }
                else{
                    if UserDefaults.standard.bool(forKey: "is_signupSucessFull") == true  {
                        UserDefaults.standard.set(false, forKey: "is_guest")
                        UserDefaults.standard.set(false, forKey: "is_signupSucessFull")
                        let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                                let cont = storyBaord.instantiateViewController(withIdentifier: "TabBarContollerVC") as! TabBarContollerVC
                                let nav = UINavigationController(rootViewController: cont)
                                UIApplication.shared.windows.first?.rootViewController = nav
                    }
                    else {
                        self.showErrorAlertWithMsg(msg: message ?? "" ,controller:self)
                    }
                }
            }

        }
    }
}
extension UITapGestureRecognizer {
    
    func didTapAttributedTextInLabel(label: UILabel, inRange targetRange: NSRange) -> Bool {
        // Create instances of NSLayoutManager, NSTextContainer and NSTextStorage
        let layoutManager = NSLayoutManager()
        let textContainer = NSTextContainer(size: CGSize.zero)
        let textStorage = NSTextStorage(attributedString: label.attributedText!)
        
        // Configure layoutManager and textStorage
        layoutManager.addTextContainer(textContainer)
        textStorage.addLayoutManager(layoutManager)
        
        // Configure textContainer
        textContainer.lineFragmentPadding = 0.0
        textContainer.lineBreakMode = label.lineBreakMode
        textContainer.maximumNumberOfLines = label.numberOfLines
        let labelSize = label.bounds.size
        textContainer.size = labelSize
        
        // Find the tapped character location and compare it to the specified range
        let locationOfTouchInLabel = self.location(in: label)
        let textBoundingBox = layoutManager.usedRect(for: textContainer)
        //let textContainerOffset = CGPointMake((labelSize.width - textBoundingBox.size.width) * 0.5 - textBoundingBox.origin.x,
        //(labelSize.height - textBoundingBox.size.height) * 0.5 - textBoundingBox.origin.y);
        let textContainerOffset = CGPoint(x: (labelSize.width - textBoundingBox.size.width) * 0.5 - textBoundingBox.origin.x, y: (labelSize.height - textBoundingBox.size.height) * 0.5 - textBoundingBox.origin.y)
        
        //let locationOfTouchInTextContainer = CGPointMake(locationOfTouchInLabel.x - textContainerOffset.x,
        // locationOfTouchInLabel.y - textContainerOffset.y);
        let locationOfTouchInTextContainer = CGPoint(x: locationOfTouchInLabel.x - textContainerOffset.x, y: locationOfTouchInLabel.y - textContainerOffset.y)
        let indexOfCharacter = layoutManager.characterIndex(for: locationOfTouchInTextContainer, in: textContainer, fractionOfDistanceBetweenInsertionPoints: nil)
        return NSLocationInRange(indexOfCharacter, targetRange)
    }
    
}
