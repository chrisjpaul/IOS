//
//  StripeController.swift
//  Nexter
//
//  Created by Shailendra Yadav on 26/02/23.
//

import UIKit
import WebKit

class StripeController: UIViewController,WKNavigationDelegate {

    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var webView: WKWebView!
    
    let url = URL(string: "https://nexterapp.nexterforall.com/nexterstripe/authorize")
    var checkCampaign:Bool?
    var regData:Login?
    var isReg:Bool?
    var isSignUpSucessfull:Bool?

    var stripeConntected: (() -> Void)?
    
     
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        if isReg == true
        {
            let cachePolicy = NSURLRequest.CachePolicy.reloadIgnoringLocalAndRemoteCacheData
            let timeout: TimeInterval = Double.infinity
            var request = URLRequest(url: URL(string:"https://dashboard.stripe.com/register")!, cachePolicy: cachePolicy, timeoutInterval: timeout)
            request.httpMethod = "GET"
            self.activityIndicator.isHidden = false
            self.webView.navigationDelegate = self
            self.webView.load(request)
        }
        else
        {
            activityIndicator.isHidden = true
            guard let url = self.url else {
                self.alert(message: "The URL seems to be Invalid.")
                return
            }
            DispatchQueue.main.async {
                let cachePolicy = NSURLRequest.CachePolicy.reloadIgnoringLocalAndRemoteCacheData
                let timeout: TimeInterval = Double.infinity
                var request = URLRequest(url: url, cachePolicy: cachePolicy, timeoutInterval: timeout)
                request.httpMethod = "GET"
                self.activityIndicator.isHidden = false
                self.webView.navigationDelegate = self
                self.webView.load(request)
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
    func alert(message: String) {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        
        let action = UIAlertAction(title: "OK", style: .default, handler: {(alert: UIAlertAction!) in
            self.dismiss(animated: true, completion: nil)
        })
        alertController.addAction(action)
        DispatchQueue.main.async(execute: { () -> Void in
            self.present(alertController, animated: true, completion: nil)
        })
    }
    
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        print("Start Request")
        activityIndicator.startAnimating()
    }
    
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        print("Failed Request")
        self.alert(message: error.localizedDescription)
        activityIndicator.isHidden = true

    }
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        print("Finished Request")
        //        self.alert(message: error.localizedDescription)
        activityIndicator.isHidden = true
    }
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping ((WKNavigationActionPolicy) -> Void)) {

        if let url = navigationAction.request.url {
            if let urlComponents = URLComponents(string: url.absoluteString) {
                if let queryString = urlComponents.queryItems {
                    for query in queryString {
                        if query.name == "stripe_user_id" {
                            if let value = query.value {
                                
                                //If authentication to your Stripe Account was successful, the Stripe User ID will be returned as a query string in the variable 'value'.  You can then proceed to save it to your application’s database, to use at a later stage for any subsequent Stripe connection requests.
                                print("Stripe User ID = \(value)")
                                UserDefaults.standard.set("\(value))", forKey: "stripe_id")
                                stripeConntected?()
//                                showErrorAlertWithMsg(msg: "You are sucssesfully connected with stripe" ,controller:self)
                                
                                if checkCampaign == true
                                {
                                    if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                                        let decoder = JSONDecoder()
                                        if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                                            let para:[String:Any] = ["stripe_id": "\(value))"]
                                            self.saveStripeAccountDetail(para, token: userData.data?.token)

                                        }
                                    }
                                }
                                else if isSignUpSucessfull == true
                                {
                                    UserDefaults.standard.set(false, forKey: "is_signupSucessFull")
                                    UserDefaults.standard.set(false, forKey: "is_guest")
                                    let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                                            let cont = storyBaord.instantiateViewController(withIdentifier: "TabBarContollerVC") as! TabBarContollerVC
                                            let nav = UINavigationController(rootViewController: cont)
                                            UIApplication.shared.windows.first?.rootViewController = nav
                                }
                                self.navigationController?.popViewController(animated: true)
                            }
                        }
                    }
                }
            }
        }

       decisionHandler(.allow)
   }
    func saveStripeAccountDetail(_ parameters:[String:Any], token:String?)
    {
        APIManager.shared.saveStripeMethod(parameters: parameters, ApiUrl: API.BASE_URL + API.save_stripe_id, token: token) { responnce in
            let getResponce = responnce as? Login
            self.regData = getResponce
            let encoder = JSONEncoder()
//            if let encoded = try? encoder.encode(self.regData) {
//                let defaults = UserDefaults.standard
//                defaults.set(encoded, forKey: "save_On_Login_Register")
//            }
            self.showErrorAlertWithMsg(msg: getResponce?.message ?? "", controller: self)
        }
    }
    
}

