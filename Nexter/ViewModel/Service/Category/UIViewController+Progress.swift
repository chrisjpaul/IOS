//
//  UIViewController+Progress.swift
//  NimbusCard
//
//  Created by Bitcot Inc on 17/12/15.
//  Copyright © 2015 Bitcot. All rights reserved.
//

import UIKit
import Social
import MessageUI
import SVProgressHUD

extension UIViewController:CustomNavigationBarProtocol,MFMailComposeViewControllerDelegate{
    var isModal: Bool {
        return self.presentingViewController?.presentedViewController == self
            || (self.navigationController != nil && self.navigationController?.presentingViewController?.presentedViewController == self.navigationController)
            || self.tabBarController?.presentingViewController is UITabBarController
    }
    
    //        MARK: progress bar functionality
    func showProgress(message: String?) {
        self.setUp()
        if let msg = message {
            SVProgressHUD.show(withStatus: msg)
        } else {
            SVProgressHUD.show()
        }
    }
    
    func showProgressForCompletion(completed: Float) {
        self.setUp()
        SVProgressHUD.showProgress(completed)
    }
    
    func hideProgress() {
        SVProgressHUD.dismiss()
    }
    
    func hideProgressWithSuccess(message: String?) {
        setUp()
        SVProgressHUD.showSuccess(withStatus: message)
    }
    
    func hideProgressWithFailure(message: String?) {
        setUp()
        SVProgressHUD.showError(withStatus: message)
    }
    
    private func setUp() {
        SVProgressHUD.setDefaultMaskType(.black)
        SVProgressHUD.setDefaultStyle(.custom)
        // SVProgressHUD.setSuccessImage(UIImage(named: "Checkmark")!)
        SVProgressHUD.setBackgroundColor(UIColor.black.withAlphaComponent(0.85))
        SVProgressHUD.setForegroundColor(UIColor.white)
    }
    
    //MARK: alert functionality
//    func showErrorAlertWithMsg(msg:String){
//        showAlert(target: self, message: msg, title: "Oops...", buttonTitle: "OK")
//    }

    public func showErrorAlertWithMsg(msg: String, controller: UIViewController) {
        let toastContainer = UIView(frame: CGRect())
//        toastContainer.backgroundColor = UIColor.darkGray.withAlphaComponent(0.6)
        toastContainer.backgroundColor = UIColor.init(named: "DarkGray")
        toastContainer.alpha = 0.0
        toastContainer.layer.cornerRadius = 25;
        toastContainer.clipsToBounds  =  true

        let toastLabel = UILabel(frame: CGRect())
        toastLabel.textColor = UIColor.white
        toastLabel.textAlignment = .center;
        toastLabel.font.withSize(12.0)
        toastLabel.text = msg
        toastLabel.clipsToBounds  =  true
        toastLabel.numberOfLines = 0

        toastContainer.addSubview(toastLabel)
        controller.view.addSubview(toastContainer)

        toastLabel.translatesAutoresizingMaskIntoConstraints = false
        toastContainer.translatesAutoresizingMaskIntoConstraints = false

        let a1 = NSLayoutConstraint(item: toastLabel, attribute: .leading, relatedBy: .equal, toItem: toastContainer, attribute: .leading, multiplier: 1, constant: 15)
        let a2 = NSLayoutConstraint(item: toastLabel, attribute: .trailing, relatedBy: .equal, toItem: toastContainer, attribute: .trailing, multiplier: 1, constant: -15)
        let a3 = NSLayoutConstraint(item: toastLabel, attribute: .bottom, relatedBy: .equal, toItem: toastContainer, attribute: .bottom, multiplier: 1, constant: -15)
        let a4 = NSLayoutConstraint(item: toastLabel, attribute: .top, relatedBy: .equal, toItem: toastContainer, attribute: .top, multiplier: 1, constant: 15)
        toastContainer.addConstraints([a1, a2, a3, a4])

        let c1 = NSLayoutConstraint(item: toastContainer, attribute: .leading, relatedBy: .equal, toItem: controller.view, attribute: .leading, multiplier: 1, constant: 65)
        let c2 = NSLayoutConstraint(item: toastContainer, attribute: .trailing, relatedBy: .equal, toItem: controller.view, attribute: .trailing, multiplier: 1, constant: -65)
        let c3 = NSLayoutConstraint(item: toastContainer, attribute: .bottom, relatedBy: .equal, toItem: controller.view, attribute: .bottom, multiplier: 1, constant: -75)
        controller.view.addConstraints([c1, c2, c3])

        UIView.animate(withDuration: 0.5, delay: 0.0, options: .curveEaseIn, animations: {
            toastContainer.alpha = 1.0
        }, completion: { _ in
            UIView.animate(withDuration: 0.5, delay: 1.5, options: .curveEaseOut, animations: {
                toastContainer.alpha = 0.0
            }, completion: {_ in
                toastContainer.removeFromSuperview()
            })
        })
    }


    
    func showLocationNotAllowedAlert(){
        var msg:String = ""
        showAlert(target: self, message: msg, title: "No Location Access", buttonTitle: "Got it!", buttonTitle2: "Settings", completionBlock: {
            index in
            if index == 2{
                UIApplication.shared.open(URL(string:UIApplication.openSettingsURLString)!, options: [:], completionHandler: nil)
            }
        })
    }
    
    // MARK: default protocol optional functions
    
    @objc  func didTapOnLeftNavigationButton(customNavigationBar:CustomNavigationBar){
        
    }
    
    @objc  func didTapOnRightNavigationButton(customNavigationBar:CustomNavigationBar){
        
    }
    
    @objc  func didTapOnSearchButton(customNavigationBar:CustomNavigationBar){
        
    }
    
    @objc  func didTapOnMenuButton(customNavigationBar:CustomNavigationBar){
        
    }
    
    
    //    MARK:
    func addProgressLoadingToView(view:UIView){
        
    }
    
    func navigateWithSuccessfulMsg(msg:String,title:String, isPresented:Bool){
        let alert = showAlert(message: msg, title: title)
        let action = UIAlertAction(title: "OK", style:UIAlertAction.Style.default, handler: {(action:UIAlertAction) in
            if isPresented{
                self.dismiss(animated: true, completion: nil)
            }
            else{
                self.navigationController?.popViewController(animated: true)
            }
        })
        alert.addAction(action)
        alert.view.tintColor = UIColor.black
        _ = UIApplication.shared.keyWindow?.rootViewController
        self.present(alert, animated: true, completion: {
            //            if isPresented{
            //                self.dismissViewControllerAnimated(true, completion: nil)
            //            }
            //            else{
            //                self.navigationController?.popViewControllerAnimated(true)
            //            }
        })
    }
    
    func navigateAfterShowingPrompt(msg:String,title:String, isPresented:Bool){
        let alert = showAlert(message: msg, title: title)
        let action = UIAlertAction(title: "OK", style:UIAlertAction.Style.default, handler: {(action:UIAlertAction) in
            if isPresented{
                self.dismiss(animated: true, completion: nil)
            }
            else{
                let _ = self.navigationController?.popViewController(animated: true)
            }
        })
        alert.addAction(action)
        self.present(alert, animated: true, completion: {
        })
    }
    
    func loadViewControllerWithTabTitle(title:String!,image:UIImage){
        tabBarItem = UITabBarItem(title: title, image: image, tag: 0)
    }
    
    func addBGImageToView(view:UIView, image:UIImage){
        UIGraphicsBeginImageContext(view.frame.size)
        image.draw(in: view.bounds)
        let image: UIImage = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        view.backgroundColor = UIColor(patternImage: image)
    }
    
    func currentScreenshot() -> UIImage{
        //Create the UIImage
        UIGraphicsBeginImageContext(view.frame.size)
        view.layer.render(in: UIGraphicsGetCurrentContext()!)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return image!
        //        UIImageWriteToSavedPhotosAlbum(image, nil, nil, nil)
    }
    
    //Age
    func getAge(birthDate:Date) -> Int {
        let calendar = NSCalendar.current
        //let ageComponents = calendar.components(.Year,fromDate: birthDate,toDate: NSDate(),options: [])
        let ageComponents = calendar.dateComponents([.year], from: birthDate, to: Date())
        return ageComponents.year!
    }
    func isValidEmail(testStr:String) -> Bool {
        let emailRegEx = "^[\\w\\.-]+@([\\w\\-]+\\.)+[A-Z]{1,4}$"
        let emailTest = NSPredicate(format:"SELF MATCHES[c] %@", emailRegEx)
        return emailTest.evaluate(with: testStr)
    }
}
