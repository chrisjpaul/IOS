//
//  AddStoryPopupVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 15/01/23.
//

import UIKit

class AddStoryPopupVC: UIViewController,UITextViewDelegate {
    var storyGet:getStory?
    
    @IBOutlet weak var storyTxt: UITextView!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        storyTxt.text = "Please enter story"
        storyTxt.delegate = self
        storyTxt.textColor = UIColor.lightGray
        self.storyTxt.text = storyGet?.message

    }
    @IBAction func cancelAct(_ sender: Any) {
        self.dismiss(animated: true)
    }
    @IBAction func updateAction(_ sender: Any) {
        if storyTxt.text == "" {
            showErrorAlertWithMsg(msg: "Please enter story" ,controller:self)
        }
        else{
            if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
                let decoder = JSONDecoder()
                if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                    uploadStory(para: ["message":storyTxt.text ?? ""], token: userData.data?.token)
                }
            }
        }
    }
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.text == "Please enter story" {
            if textView.textColor == UIColor.lightGray {
                textView.text = nil
                textView.textColor = UIColor.black
            }
        }
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
            textView.text = "Please enter story"
            textView.textColor = UIColor.lightGray
        }
    }
    func uploadStory(para:[String:Any],token:String?)
    {
        APIManager.shared.storyUpload(parameters: para, ApiUrl: API.BASE_URL + (API.stories), token: token) { response in
            let getResponse = response as? EditProfile
            if getResponse?.status == "success"
            {
                let alert = UIAlertController(title: "Nexter", message: getResponse?.message ?? "", preferredStyle: .alert)
                let okAction = UIAlertAction(title: "OK", style: .default) { (action) -> Void in
                    self.dismiss(animated: true)
                }
                alert.addAction(okAction)
                self.present(alert, animated: true, completion: nil)
            }
        }
    }
}
