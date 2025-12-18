//
//  UpdateProfileVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 15/01/23.
//

import UIKit

class UpdateProfileVC: UIViewController,FloatingTextFieldDelegate {

    @IBOutlet weak var firstNameTxt: FloatingTextField!
    @IBOutlet weak var profileImg: SGImageView!
    @IBOutlet weak var emailTxt: FloatingTextField!
    var imagePicker: ImagePicker!
    var selectedImage: UIImage?
    var getProfile:Profile?

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        DispatchQueue.main.async {
            self.imagePicker = ImagePicker(presentationController: self, delegate: self)
        }
        self.firstNameTxt.placeHolder = ""
        self.emailTxt.placeHolder = ""

        self.firstNameTxt.text = self.getProfile?.data?.firstName
        self.emailTxt.text = self.getProfile?.data?.lastName
        self.profileImg.sd_setImage(with: URL(string: API.BASE_URL_image + (  self.getProfile?.data?.image ?? "")), placeholderImage: UIImage(named: "ic_profile 1.png"))
       
        
   }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.isHidden = true
    }
    @IBAction func changePasswordAction(_ sender: Any) {
        let cont = ChangePasswordVC.init(nibName: "ChangePasswordVC", bundle: nil)
        self.navigationController?.pushViewController(cont, animated: true)
    }
    
    @IBAction func backAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    @IBAction func nextAction(_ sender: Any) {
        
    }
    @IBAction func cameraAction(_ sender: UIButton) {
        self.imagePicker.present(from: sender, vc: self)
    }
    @IBAction func updateAction(_ sender: Any) {
        
        if firstNameTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter full name" ,controller:self)
        }
        else if emailTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter last name" ,controller:self)
        }
        else
        {
            if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                let decoder = JSONDecoder()
                if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                    let para :[String:Any] = ["first_name":self.firstNameTxt.text ?? "", "last_name":emailTxt.text ?? "","id":userData.data?.user?.id ?? 0]
                    self.editProfile(para: para, token: userData.data?.token)
                }
            }
        }
    }
   
    
    @IBAction func btnDeleteAccount(_ sender: Any) {
        
        let alertController = UIAlertController(title: "Nexter", message: "Are you sure you want to delete account?", preferredStyle:.alert)
        alertController.addAction(UIAlertAction(title: "Delete", style: .default)
                                  { action -> Void in
            // Put your code here
            if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                let decoder = JSONDecoder()
                if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                    self.deleteAccount([:], token: userData.data?.token)
                }
            }
        })
        alertController.addAction(UIAlertAction(title: "Cancel", style: .cancel)
                                  { action -> Void in
            // Put your code here
        })
        self.present(alertController, animated: true, completion: nil)
        
    }
    
    func deleteAccount(_ para:[String:Any],token:String?)
    {
        APIManager.shared.deleteAccountMethod(parameters: para, ApiUrl: API.BASE_URL + (API.deleteacocunt), token: token) { respone in
            let getResponse = respone as? Profile
            DispatchQueue.main.async {
                self.showErrorAlertWithMsg(msg: getResponse?.message ?? "" ,controller:self)
                let defaults = UserDefaults.standard
                UserDefaults.standard.set(false, forKey: "is_signupSucessFull")

                 defaults.set("", forKey: "save_On_Login_Register")
                let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                let cont = storyBaord.instantiateViewController(withIdentifier: "WelcomeVC") as! WelcomeVC
                let nav = UINavigationController(rootViewController: cont)
                UIApplication.shared.windows.first?.rootViewController = nav
            }
        }
    }
    
    func editProfile(para:[String:Any], token:String?)
    {
        var imageData = Data()
        if ((selectedImage?.pngData()) != nil) {
            imageData  = (selectedImage?.pngData())!
        }
        else
        {
            imageData = Data()
        }
        APIManager.shared.editProfileUpdate(parameters:para , ApiUrl:API.BASE_URL + API.profile_edit,token:token, imageData:imageData ) { response in
            let getResponse = response as? EditProfile
            DispatchQueue.main.async {
                if getResponse?.status == "success" {
                    let alert = UIAlertController(title: "Nexter", message: getResponse?.message ?? "", preferredStyle: .alert)
                    let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in
                        guard let vc = self.navigationController?.viewControllers else { return }
                        for controller in vc {
                           if controller.isKind(of: TabBarContollerVC.self) {
                              let tabVC = controller as! TabBarContollerVC
                              tabVC.selectedIndex = 3
                              self.navigationController?.popToViewController(tabVC, animated: true)
                           }
                        }
                    }
                    alert.addAction(okAction)
                    self.present(alert, animated: true, completion: nil)
                }
                else
                {
                    DispatchQueue.main.async {
                        self.showErrorAlertWithMsg(msg: getResponse?.message ?? "Error occurs" ,controller:self)
                    }
                }
                
            }
        }
    }
}
extension UpdateProfileVC: ImagePickerDelegate {
    func didSelect(image: UIImage?) {
        if image == nil{
            self.profileImg.image = UIImage(named: "ic_profile 1")
        }else{
            self.profileImg.image = image
            self.selectedImage = resizeImage(image: self.profileImg.image!, size: CGSize(width: 200.0, height: 200.0))
        }
    }
}
