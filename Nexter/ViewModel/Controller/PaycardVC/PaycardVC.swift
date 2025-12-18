//
//  PaycardVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 15/01/23.
//

import UIKit
import Stripe

class PaycardVC: UIViewController ,UITextFieldDelegate{
    
    @IBOutlet weak var amountLbl: UILabel!
    @IBOutlet weak var saveImg: UIImageView!
    @IBOutlet weak var cardNumberTxt: UITextField!
    @IBOutlet weak var expDateTxt: UITextField!
    @IBOutlet weak var expiryear: UITextField!
    @IBOutlet weak var nameTxt: UITextField!
    @IBOutlet weak var saveCardBtn: UIButton!
    @IBOutlet weak var cvvTxt: UITextField!
    var amountStr:String?
    var compaignID:Int?
    var currentClick:Bool = false
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
//        let getAmount = Double(amountStr ?? "")
        self.amountLbl.text = ("$" + "" + (amountStr ?? "0.00"))
        
        self.cardNumberTxt.text = "\(UserDefaults.standard.value(forKey: "card_number") ?? "")"
        self.nameTxt.text = "\(UserDefaults.standard.value(forKey: "card_name") ?? "")"
        self.expDateTxt.text = "\(UserDefaults.standard.value(forKey: "exp_month") ?? "")"
        self.expiryear.text = "\(UserDefaults.standard.value(forKey: "exp_year") ?? "")"
        self.cvvTxt.text = "\(UserDefaults.standard.value(forKey: "cvv") ?? "")"

        cvvTxt.delegate = self
        expiryear.delegate = self
        expDateTxt.delegate = self
        cardNumberTxt.delegate = self

        cardNumberTxt.addTarget(self, action: #selector(self.textIsChanging(_:)), for: .editingChanged)
        expDateTxt.addTarget(self, action: #selector(self.textIsChanging(_:)), for: .editingChanged)
        expiryear.addTarget(self, action: #selector(self.textIsChanging(_:)), for: .editingChanged)
        cvvTxt.addTarget(self, action: #selector(self.textIsChanging(_:)), for: .editingChanged)
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.isHidden = true
    }
    @IBAction func sendDonationAction(_ sender: Any) {

        if cardNumberTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter card number" ,controller:self)
        }
        else  if expDateTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter expiry date" ,controller:self)
        }
        else  if expiryear.text == "" {
            showErrorAlertWithMsg(msg: "Please enter expiry year" ,controller:self)
        }
        else if cvvTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter CVV" ,controller:self)
        }
        else if nameTxt.text == "" {
         showErrorAlertWithMsg(msg: "Please enter name" ,controller:self)
        }
        else
        {
            
            getToken()
            
        }
    }
    
    private func getToken(){
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let cardParams = STPCardParams()
        cardParams.number = (cardNumberTxt.text ?? "").replacingOccurrences(of: "-", with: "")
        cardParams.cvc = cvvTxt.text ?? ""
        cardParams.name = nameTxt.text ?? ""
        let expYear = Int(expiryear.text ?? "")
        let expMonth = Int(expDateTxt.text ?? "")
        cardParams.expYear = UInt(expYear ?? 0)
        cardParams.expMonth = UInt(expMonth ?? 0)
        //print(cardParams)
        STPAPIClient.shared.createToken(withCard: cardParams) { (token: STPToken?, error: Error?) in
            guard let token = token, error == nil else {
                self.showErrorAlertWithMsg(msg: error?.localizedDescription ?? "" ,controller:self)
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            print("token \(token.tokenId)")
            
            
            let getDeviceToken = UserDefaults.standard.value(forKey: "fcm_token")
            if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                let decoder = JSONDecoder()
                if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                    
                    let fullString = (self.cardNumberTxt.text ?? "").replacingOccurrences(of: "-", with: "")
                    let lastFourDigits = String(fullString.suffix(4))
                    
                    let para:[String:Any] = ["card_no":lastFourDigits,
                                             "token":token.tokenId,
                                             "amount":self.amountStr ?? "",
                                             "campaign_id":"\(self.compaignID ?? 0)"]
                    self.saveAccountDetail(para:para , token: userData.data?.token)
                }
            }
            
        }
    }
    
    @IBAction func saveCardtAction(_ sender: UIButton) {
        if currentClick {
              self.saveImg.image = UIImage.init(named: "ic_uncheck")
                  UserDefaults.standard.set("", forKey: "card_number")
                UserDefaults.standard.set("", forKey: "card_name")
                UserDefaults.standard.set("", forKey: "exp_month")
                UserDefaults.standard.set("", forKey: "exp_year")
                UserDefaults.standard.set("", forKey: "cvv")
            } else {
                self.saveImg.image = UIImage.init(named: "ic_checked")
                UserDefaults.standard.set(self.cardNumberTxt.text ?? "", forKey: "card_number")
                UserDefaults.standard.set(self.nameTxt.text ?? "", forKey: "card_name")
                UserDefaults.standard.set(self.expDateTxt.text ?? "", forKey: "exp_month")
                UserDefaults.standard.set(self.expiryear.text ?? "", forKey: "exp_year")
                UserDefaults.standard.set(self.cvvTxt.text ?? "", forKey: "cvv")


            }
        currentClick = !currentClick
        
    }
    @IBAction func backAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    func saveAccountDetail(para:[String:Any], token:String?)
    {
        APIManager.shared.stripPaymenet(parameters: para, ApiUrl: API.BASE_URL + (API.postPaymentStripe),token: token) { responce in
            let getResponce = responce as? StripeModel
            if getResponce?.status == "error"
            {
                let alert = UIAlertController(title: "Nexter", message: getResponce?.message ?? "", preferredStyle: .alert)
                let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in
                }
                alert.addAction(okAction)
                self.present(alert, animated: true, completion: nil)
            }
            else if getResponce?.status == "success"
            {
                let alert = UIAlertController(title: "Nexter", message: getResponce?.message ?? "", preferredStyle: .alert)
                let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in
                    let cont = PaySuccessFulyVC.init(nibName: "PaySuccessFulyVC", bundle: nil)
                    cont.modalPresentationStyle = .fullScreen
                    cont.amountStr = self.amountStr ?? ""
                    self.present(cont, animated: true)
                }
                alert.addAction(okAction)
                self.present(alert, animated: true, completion: nil)
            }
            else
            {
                let alert = UIAlertController(title: "Nexter", message: getResponce?.message ?? "", preferredStyle: .alert)
                let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in
                }
                alert.addAction(okAction)
                self.present(alert, animated: true, completion: nil)
            }
        }
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        guard let currentText = (textField.text as NSString?)?.replacingCharacters(in: range, with: string) else { return true }
        if textField == cardNumberTxt {
            if currentText.count >= 20 {
                return false
            }
            return true
        }else if(textField == expDateTxt) {
            guard let text = textField.text else {
                return true
            }
            let newLength = text.count + string.count - range.length
            if newLength <= 2 {
                return true
            } else {
                return false
            }
        }else if(textField == expiryear) {
            guard let text = textField.text else {
                return true
            }
            let newLength = text.count + string.count - range.length
            if newLength <= 4 {
                return true
            } else {
                return false
            }
        }else if(textField == cvvTxt) {
            guard let text = textField.text else {
                return true
            }
            let newLength = text.count + string.count - range.length
            if newLength <= 4 {
                return true
            } else {
                return false
            }
        }else{
            return true
        }
    }

    @objc func textIsChanging(_ textField:UITextField){
        
        
        if textField == cardNumberTxt{
            let cardNumberString = cardNumberTxt.text?.trimmed() ?? ""
            textField.text = cardNumberString.grouping(every: 4, with: "-")
        }
        
    }
    
}

extension String {
    func trimmed() -> String {
        return trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
    }
    func grouping(every groupSize: String.IndexDistance, with separator: Character) -> String {
        let cleanedUpCopy = replacingOccurrences(of: String(separator), with: "")
        return String(cleanedUpCopy.enumerated().map() {
            $0.offset % groupSize == 0 ? [separator, $0.element] : [$0.element]
        }.joined().dropFirst())
    }
    
}

