//
//  FillCampaignVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 06/01/23.
//

import UIKit
import iOSDropDown
import CoreLocation
import GooglePlaces

class FillCampaignVC: UIViewController, UITextFieldDelegate {
    var imagePicker: ImagePicker!
    var selectedImage: UIImage?
    
    @IBOutlet weak var docImg: UIImageView!
    @IBOutlet weak var docBtnImg: UIButton!
    @IBOutlet weak var titleTxt: SkyFloatingLabelTextField!
    @IBOutlet weak var amountTxt: SkyFloatingLabelTextField!
    @IBOutlet weak var donationTxt: SkyFloatingLabelTextField!
    @IBOutlet weak var uploadImgTxt: SkyFloatingLabelTextField!
    @IBOutlet weak var desTxt: SkyFloatingLabelTextField!
    @IBOutlet weak var endDateTxt: SkyFloatingLabelTextField!
    
    @IBOutlet weak var addressTxt: SkyFloatingLabelTextField!
    
    let datePicker = UIDatePicker()
    
    var isEdit:Bool?
    
    var getUserCamp:UserCompaign?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        DispatchQueue.main.async {
            self.imagePicker = ImagePicker(presentationController: self, delegate: self)
        }
        endDateTxt.delegate = self
        showDatePicker()
        amountTxt.keyboardType = .numberPad
        
        if isEdit == true
        {
            self.titleTxt.placeholder = ""
            self.desTxt.placeholder = ""
            self.amountTxt.placeholder = ""
            self.endDateTxt.placeholder = ""
            self.donationTxt.placeholder = ""
            self.addressTxt.placeholder = ""

            self.docImg.sd_setImage(with: URL(string: API.BASE_URL_image + (  getUserCamp?.image ?? "")), placeholderImage: UIImage(named: "ic_profile 1.png"))
            self.titleTxt.text = getUserCamp?.title ?? ""
            self.desTxt.text = getUserCamp?.description ?? ""
            self.amountTxt.text = getUserCamp?.amount ?? ""
            self.endDateTxt.text = getUserCamp?.lastDate ?? ""
            self.donationTxt.text = getUserCamp?.type ?? ""
            self.addressTxt.text = getUserCamp?.address ?? ""

        }
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.isHidden = true
    }
    
    @IBAction func dropSelectionAction(_ sender: Any) {
        
        let alert = UIAlertController(title: "Nexter", message: "Please Select an Option", preferredStyle: .actionSheet)
        
        alert.addAction(UIAlertAction(title: "Donation for Myself", style: .default , handler:{ (UIAlertAction)in
            print("User click Approve button")
            self.donationTxt.text = "Donation for Myself"
        }))
        
        alert.addAction(UIAlertAction(title: "Donation for Other", style: .default , handler:{ (UIAlertAction)in
            print("User click Edit button")
            self.donationTxt.text = "Donation for Other"
        }))
        self.present(alert, animated: true, completion: {
            print("completion block")
        })
    }
    
    @IBAction func imageSelection(_ sender: UIButton) {
        self.imagePicker.present(from: sender, vc: self)
    }
    
    @IBAction func backAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func addressSelectionBtn(_ sender: Any) {
        openGooglePlaceView()

    }
    
    @IBAction func saveAction(_ sender: Any) {
        
        if titleTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter title" ,controller:self)
        }
        else if desTxt.text == ""{
            showErrorAlertWithMsg(msg: "Please enter description" ,controller:self)
        }
        else if donationTxt.text == ""{
            showErrorAlertWithMsg(msg: "Please select donate type" ,controller:self)
        }
        else if amountTxt.text == ""{
            showErrorAlertWithMsg(msg: "Please enter amount" ,controller:self)
        }
        else if addressTxt.text == ""{
            showErrorAlertWithMsg(msg: "Please add address" ,controller:self)
        }
        else if endDateTxt.text == ""{
            showErrorAlertWithMsg(msg: "Please select date picker" ,controller:self)
        }
        else
        {
            let amountValue = Float(amountTxt.text ?? "")
            
            if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                let decoder = JSONDecoder()
                if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                    //                    let para:[String:Any] = ["title":self.titleTxt.text ?? "", "description":desTxt.text ?? "", "address":"","city":"","type":donationTxt.text ?? "","country":"","zipcode":"","lat":"","long":"","amount":amountValue ?? "","start_date":"\(Date.getCurrentDate())","last_date":self.endDateTxt.text ?? "","campaign_for":"","status":1,]
                    var para:[String:Any] = [:]
                    if isEdit == true
                    {
                        //                        para = ["title":self.titleTxt.text ?? "", "description":desTxt.text ?? "", "address":"","city":"","country":"","zipcode":"","lat":"","long":"","amount":amountValue ?? "","start_date":"\(Date.getCurrentDate())","last_date":self.endDateTxt.text ?? "","_method":"PUT"]
                        
                        para = ["title": self.titleTxt.text ?? "",
                                "description": desTxt.text ?? "",
                                "address": addressTxt.text ?? "",
                                "city": "",
                                "type": donationTxt.text ?? "",
                                "country": "","zipcode":"",
                                "lat": "",
                                "long": "",
                                "amount": amountTxt.text ?? "",
                                "start_date": "\(Date.getCurrentDate())",
                                "last_date": self.endDateTxt.text ?? "",
                                "campaign_for": "",
                                "status": 1,
                                "_method": "PUT"]
                    }
                    else
                    {
                        para = ["title": self.titleTxt.text ?? "",
                                "description":desTxt.text ?? "",
                                "address": addressTxt.text ?? "",
                                "city":"",
                                "type":donationTxt.text ?? "",
                                "country":"",
                                "zipcode":"",
                                "lat":"",
                                "long":"",
                                "amount":amountTxt.text ?? "",
                                "start_date":"\(Date.getCurrentDate())",
                                "last_date":self.endDateTxt.text ?? "",
                                "campaign_for":"","status":1,]
                    }
                    print("para ::",para)
                    addCampaignMethod(para: para, token: userData.data?.token)
                }
            }
        }
        
    }
    
    @IBAction func nextAction(_ sender: Any) {
        if UserDefaults.standard.bool(forKey: "is_guest") == true {
            let defaults = UserDefaults.standard
            defaults.set("", forKey: "save_On_Login_Register")
            let storyBaord = UIStoryboard(name: "Main", bundle: nil)
            let cont = storyBaord.instantiateViewController(withIdentifier: "WelcomeVC") as! WelcomeVC
            let nav = UINavigationController(rootViewController: cont)
            UIApplication.shared.windows.first?.rootViewController = nav
        }
        else
        {
            let alertController = UIAlertController(title: "Nexter", message: "Are you sure you want to logout?", preferredStyle:.alert)
            alertController.addAction(UIAlertAction(title: "Logout", style: .default)
                                      { action -> Void in
                // Put your code here
                if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                    let decoder = JSONDecoder()
                    if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                        self.logoutAPIMethod([:], token: userData.data?.token)
                    }
                }
            })
            alertController.addAction(UIAlertAction(title: "Cancel", style: .cancel)
                                      { action -> Void in
                // Put your code here
            })
            self.present(alertController, animated: true, completion: nil)
        }
    }
    func logoutAPIMethod(_ para:[String:Any],token:String?)
    {
        APIManager.shared.logoutMethod(parameters: para, ApiUrl: API.BASE_URL + (API.logout), token: token) { respone in
            let getResponse = respone as? Profile
            DispatchQueue.main.async {
                self.showErrorAlertWithMsg(msg: getResponse?.message ?? "" ,controller:self)
                let defaults = UserDefaults.standard
                defaults.set("", forKey: "save_On_Login_Register")
                let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                let cont = storyBaord.instantiateViewController(withIdentifier: "WelcomeVC") as! WelcomeVC
                let nav = UINavigationController(rootViewController: cont)
                UIApplication.shared.windows.first?.rootViewController = nav
            }
        }
    }
    func addCampaignMethod(para:[String:Any],token:String?)
    {
        var imageData = Data()
        var apiurl:String?
        if ((selectedImage?.pngData()) != nil) {
            imageData  = (selectedImage?.pngData())!
        }
        else
        {
            imageData = Data()
        }
        
        if isEdit == true
        {
            apiurl = API.BASE_URL + API.campaign + "/\(getUserCamp?.id ?? 0)"
        }
        else
        {
            apiurl = API.BASE_URL + API.campaign
        }
        
        APIManager.shared.addCampaignMethod(parameters: para, ApiUrl: apiurl ?? "", imageData: imageData, token: token) { response in
            let getResponse = response as? AddCampaign
            if getResponse?.status == "success"
            {
                let alert = UIAlertController(title: "Nexter", message: getResponse?.message ?? "", preferredStyle: .alert)
                let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in
                    
                    guard let vc = self.navigationController?.viewControllers else { return }
                    for controller in vc {
                        if controller.isKind(of: TabBarContollerVC.self) {
                            let tabVC = controller as! TabBarContollerVC
                            if self.isEdit == true
                            {
                                tabVC.selectedIndex = 3
                            }
                            else
                            {
                                tabVC.selectedIndex = 1
                            }
                            self.navigationController?.popToViewController(tabVC, animated: true)
                            
                        }
                    }
                    
                }
                alert.addAction(okAction)
                self.present(alert, animated: true, completion: nil)
            }
            
        }
    }
    func showDatePicker(){
        //Formate Date
        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .wheels
        //ToolBar
        let toolbar = UIToolbar();
        toolbar.sizeToFit()
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(donedatePicker));
        let spaceButton = UIBarButtonItem(barButtonSystemItem: UIBarButtonItem.SystemItem.flexibleSpace, target: nil, action: nil)
        let cancelButton = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(cancelDatePicker));
        toolbar.setItems([cancelButton,spaceButton,doneButton], animated: false)
        endDateTxt.inputAccessoryView = toolbar
        endDateTxt.inputView = datePicker
        
    }
    
    @objc func donedatePicker(){
        
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/dd/yyyy"
        endDateTxt.text = formatter.string(from: datePicker.date)
        self.view.endEditing(true)
    }
    
    @objc func cancelDatePicker(){
        self.view.endEditing(true)
    }
}
extension FillCampaignVC: ImagePickerDelegate {
    func didSelect(image: UIImage?) {
        if image == nil{
            //            self.userImg.image = UIImage(named: "add-photo")
        }else{
            self.docImg.image = image
            self.selectedImage = resizeImage(image: self.docImg.image!, size: CGSize(width: 200.0, height: 200.0))
        }
    }
}


extension FillCampaignVC : GMSAutocompleteViewControllerDelegate
{
    
    //MARK: - Select google location
    
    func openGooglePlaceView() {
        
        let autocompleteController = GMSAutocompleteViewController()
        autocompleteController.delegate = self
        //        autocompleteController.tintColor = helper.Color_theme_black
        
        //        UINavigationBar.appearance().barTintColor =  helper.Color_theme_black
        //        UINavigationBar.appearance().tintColor = helper.Color_theme_black
        UISearchBar.appearance().setImage(UIImage(named: "searchBarImg"), for: .search, state: .normal)
        
        let searchBarTextAttributes = [
            //            NSAttributedString.Key.foregroundColor: helper.Color_theme_black,
            NSAttributedString.Key.font: UIFont.systemFont(ofSize: UIFont.systemFontSize)
            
        ]
        
        UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).defaultTextAttributes = searchBarTextAttributes as [NSAttributedString.Key : Any]
        
        // Color of the placeholder text in the search bar prior to text entry.
        let placeholderAttributes = [
            //            NSAttributedString.Key.foregroundColor: helper.Color_theme_black,
            NSAttributedString.Key.font: UIFont.systemFont(ofSize: UIFont.systemFontSize)
            
        ]
        
        let attributedPlaceholder = NSAttributedString(
            string: "Search Location",
            attributes: placeholderAttributes as [NSAttributedString.Key : Any])
        UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).attributedPlaceholder = attributedPlaceholder
        
        // Color of the in-progress spinner.
        //        UIActivityIndicatorView.appearance().color = helper.Color_theme_black
        
        // Specify the place data types to return.
        let _: GMSPlaceField = GMSPlaceField(rawValue: UInt64(UInt(GMSPlaceField.name.rawValue) |
                                                              UInt(GMSPlaceField.placeID.rawValue)))
        //        autocompleteController.placeFields = fields
        
        // Specify a filter.
        let filter = GMSAutocompleteFilter()
        filter.type = .noFilter
        autocompleteController.autocompleteFilter = filter
        //        autocompleteController.modalPresentationStyle = .fullScreen
        //        self.navigationController?.pushViewController(autocompleteController, animated: false)
        // Display the autocomplete view controller.
        present(autocompleteController, animated: true, completion: nil)
    }
    
    func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace) {
        // Update the user location label with the selected place name
        self.addressTxt.text = place.name
        
        // Update filter coordinates if needed
//        mdictFilter["lat"] = JSON("\(place.coordinate.latitude)")
//        mdictFilter["long"] = JSON("\(place.coordinate.longitude)")
        
        // Optionally, you can initiate a search for properties in the new location
        // self.getPropertiesSearch()
        
        // Dismiss the autocomplete view controller
        self.dismiss(animated: true, completion: nil)
    }
    
    func viewController(_ viewController: GMSAutocompleteViewController, didFailAutocompleteWithError error: Error) {
        print("Error: ", error.localizedDescription)
    }
    
    func wasCancelled(_ viewController: GMSAutocompleteViewController) {
        dismiss(animated: true, completion: nil)
    }
}
