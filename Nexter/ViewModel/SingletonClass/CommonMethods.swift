//
//  CommonMethods.swift
//  INTELLIPARKS
//
//  Created by Kindlebit on 25/04/22.
//

import Foundation
import UIKit
import AVFoundation
//import Toaster

class CommonMethods
{
    class func getTrimedString(_ strTemp:String)->String
    {
        return strTemp.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
    }
    class func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: email)
    }
    
    class func isValidPassword(_ password: String) -> Bool {
        let passwordRegex = "^(?=.{6,})(?=.*[0-9])(?=.*[a-zA-Z])([@!#*$%^&=a-zA-Z0-9_-]+)$"
        return NSPredicate(format: "SELF MATCHES %@", passwordRegex).evaluate(with: password)
    }
    class func isValidUrl(_ url: String) -> Bool {
        let urlRegEx = "^(https?://)?(www\\.)?([-a-z0-9]{1,63}\\.)*?[a-z0-9][-a-z0-9]{0,61}[a-z0-9]\\.[a-z]{2,6}(/[-\\w@\\+\\.~#\\?&/=%]*)?$"
        let urlTest = NSPredicate(format:"SELF MATCHES %@", urlRegEx)
        let result = urlTest.evaluate(with: url)
        return result
    }
    class func showAlert(title: String, msg: String, vc: UIViewController){
        let alertController = UIAlertController(title: title, message: msg, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "Ok", style: UIAlertAction.Style.default) {
            UIAlertAction in
            NSLog("OK Pressed")
        }
        alertController.addAction(okAction)
        vc.present(alertController, animated: true, completion: nil)
    }
   
//    class func showLogoutAlert(title: String, msg: String, vc: UIViewController){
//        let alertController = UIAlertController(title: title, message: msg, preferredStyle: .alert)
//        let okAction = UIAlertAction(title: "Logout", style: UIAlertAction.Style.default) {
//            UIAlertAction in
//            NSLog("OK Pressed")
//            UserSaveData.userId = 0
//            UserSaveData.userName = ""
//            UserSaveData.siteId = 0
//            guard let cont = UIStoryboard.init(name: "Main", bundle: Bundle.main).instantiateViewController(withIdentifier: "LoginController") as? LoginController else { return  }
//            let appDelegate = UIApplication.shared.delegate as! AppDelegate
//            appDelegate.window?.rootViewController = cont
//
//        }
//        alertController.addAction(okAction)
//        
//        let cancel = UIAlertAction(title: "Cancel", style: UIAlertAction.Style.default) {
//            UIAlertAction in
//            NSLog("Cancel")
//        }
//        alertController.addAction(cancel)
//
//        vc.present(alertController, animated: true, completion: nil)
//    }
    
    
//    class func presentCustomAlert(_ title:String, message:String, buttons:[String], delegate:CustomAlertDelegate?,onVC:UIViewController)
//    {
//        let storyBoard = UIStoryboard.init(name: "Main", bundle: Bundle.main)
//        let objVC = storyBoard.instantiateViewController(withIdentifier: "CustomAlertVC") as! CustomAlertVC
//        objVC.modalPresentationStyle = .overCurrentContext
//        objVC.modalTransitionStyle = .crossDissolve
//
//        objVC.alertDelegate = delegate
//        objVC.message = message
//        objVC.strTitle = title
//        objVC.arrButtons = buttons
//
//        //        AppDelegate.sharedDelegate().window?.rootViewController?.present(objVC, animated: false, completion: nil)
//        onVC.present(objVC, animated: false, completion: nil)
//
//    }
//    class func presentCustomMediaAlert(_ delegate:CustomMediaAlertDelegate)
//    {
//        let storyBoard = UIStoryboard.init(name: "Main", bundle: Bundle.main)
//        let objVC = storyBoard.instantiateViewController(withIdentifier: "CustomAlertVC") as! CustomAlertVC
//        objVC.modalPresentationStyle = .overCurrentContext
//        objVC.modalTransitionStyle = .crossDissolve
//
//        objVC.mediaAlertDelegate = delegate
//
//
//        //        AppDelegate.sharedDelegate()!.window?.rootViewController?.present(objVC, animated: true, completion: nil)
//
//    }
//    class func presentCustomDefaultImageAlert(_ strMessage:String, delegate:CustomSetImageDefaultDelegate?,onVC:UIViewController)
//    {
//        let storyBoard = UIStoryboard.init(name: "Main", bundle: Bundle.main)
//        let objVC = storyBoard.instantiateViewController(withIdentifier: "CustomAlertVC") as! CustomAlertVC
//        objVC.modalPresentationStyle = .overCurrentContext
//        objVC.modalTransitionStyle = .crossDissolve
//
//        objVC.imageDelegate = delegate
//        objVC.message = strMessage
//
//        onVC.present(objVC, animated: false, completion: nil)
//
//    }
//    class func presentCustomPermissionAlert(_ strMessage:String, delegate:CustomStaffPermissionDelegate?,onVC:UIViewController)
//    {
//        let storyBoard = UIStoryboard.init(name: "Main", bundle: Bundle.main)
//        let objVC = storyBoard.instantiateViewController(withIdentifier: "CustomAlertVC") as! CustomAlertVC
//        objVC.modalPresentationStyle = .overCurrentContext
//        objVC.modalTransitionStyle = .crossDissolve
//
//        objVC.permissionDelegate = delegate
//        objVC.message = strMessage
//
//        onVC.present(objVC, animated: false, completion: nil)
//
//    }
//    class func presentCustomStaffRemoveAlert(_ delegate:CustomStaffDelegate?,onVC:UIViewController)
//    {
//        let storyBoard = UIStoryboard.init(name: "Main", bundle: Bundle.main)
//        let objVC = storyBoard.instantiateViewController(withIdentifier: "CustomAlertVC") as! CustomAlertVC
//        objVC.modalPresentationStyle = .overCurrentContext
//        objVC.modalTransitionStyle = .crossDissolve
//
//        objVC.staffDelegate = delegate
////        objVC.message = strMessage
//
//        onVC.present(objVC, animated: false, completion: nil)
//
//    }
//    class func presentCustomTimeAlert(_ arrSubSlot:NSArray, delegate:CustomTimeDelegate?,onVC:UIViewController)
//    {
//        let storyBoard = UIStoryboard.init(name: "Main", bundle: Bundle.main)
//        let objVC = storyBoard.instantiateViewController(withIdentifier: "CustomAlertVC") as! CustomAlertVC
//        objVC.modalPresentationStyle = .overCurrentContext
//        objVC.modalTransitionStyle = .crossDissolve
//
//        objVC.timeDelegate = delegate
//        objVC.arrTime = arrSubSlot
//
//        onVC.present(objVC, animated: false, completion: nil)
//
//    }
//    class func presentCustomBusinessInfoAlert(_ isUserInfo:Bool,otherInfo:DetailInfo?, delegate:CustomBusinessInfoDelegate?,onVC:UIViewController)
//    {
//        let storyBoard = UIStoryboard.init(name: "Main", bundle: Bundle.main)
//        let objVC = storyBoard.instantiateViewController(withIdentifier: "CustomAlertVC") as! CustomAlertVC
//        objVC.modalPresentationStyle = .overCurrentContext
//        objVC.modalTransitionStyle = .crossDissolve
//
//        objVC.busiInfoDelegate = delegate
//        objVC.isUserInfo = isUserInfo
//        objVC.otherInfo = otherInfo
//
//        onVC.present(objVC, animated: false, completion: nil)
//
//    }
//    class func presentCustomMarkDayAlert(_ strSelectedDate:String, message:String, delegate:CustomMarkDayDelegate?,onVC:UIViewController)
//    {
//        let storyBoard = UIStoryboard.init(name: "Main", bundle: Bundle.main)
//        let objVC = storyBoard.instantiateViewController(withIdentifier: "CustomAlertVC") as! CustomAlertVC
//        objVC.modalPresentationStyle = .overCurrentContext
//        objVC.modalTransitionStyle = .crossDissolve
//
//        objVC.strTitle = strSelectedDate
//        objVC.message = message
//        objVC.dayDelegate = delegate
//
//        onVC.present(objVC, animated: false, completion: nil)
//
//    }
//
//    class func presentMannualBookingAlert(_ delegate:CustomMannualBookingDelegate?,onVC:UIViewController)
//    {
//        let storyBoard = UIStoryboard.init(name: "Main", bundle: Bundle.main)
//        let objVC = storyBoard.instantiateViewController(withIdentifier: "CustomAlertVC") as! CustomAlertVC
//        objVC.modalPresentationStyle = .overCurrentContext
//        objVC.modalTransitionStyle = .crossDissolve
//
//
//        objVC.bookingDelgate = delegate
//
//        onVC.present(objVC, animated: false, completion: nil)
//
//    }
    class func getCountryList()->Array<NSDictionary>?
    {
        if let path = Bundle.main.path(forResource: "countries", ofType: "json") {
            do {
                let data = try Data(contentsOf: URL(fileURLWithPath: path), options: .mappedIfSafe)
                let jsonResult = try JSONSerialization.jsonObject(with: data, options: .mutableLeaves)
                if let jsonResult = jsonResult as? [NSDictionary] {
                    return jsonResult
                }
            } catch {
                // handle error
            }
        }
        return nil
    }
    class func setFlagImage(code:String) -> UIImage?
    {
        return UIImage(named: "SwiftCountryPicker.bundle/Images/\((code ).uppercased())", in: Bundle.main, compatibleWith: nil)
    }
    class func getGradientLayer(_ sender:UIButton)->CAGradientLayer
    {
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = sender.bounds
        //        gradientLayer.colors = [DARK_GREEN_COLOR.cgColor,LIGHT_GREEN_COLOR.cgColor]
        
        gradientLayer.startPoint = CGPoint(x: 0.7, y: 0.2)
        gradientLayer.endPoint = CGPoint(x: 0.2, y: 0.2)
        gradientLayer.locations = [0.0, 0.5]
        
        return gradientLayer
    }
    class func getCurrentDateTimeWithGivenFormat(_ strFormat:String)->String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = strFormat//"yyyy-MM-dd hh:mm:ss"
        return dateFormatter.string(from: Date())
        
    }
    class func hasInternetConnection()->Bool
    {
        if (!NetworkReachabilityManager()!.isReachable)
        {
            return false
        }
        return true
    }

    class func getLastFourDigitOfCard(_ strTemp:String)->String
    {
        return String(strTemp.suffix(4))
    }
    class func getCountryCodeFromUserMobile(_ strTemp:String)->String
    {
        return String(strTemp.prefix(strTemp.count-10))
    }
    
    class func resizeImage(image: UIImage, targetSize: CGSize) -> UIImage {
        let size = image.size
        
        let widthRatio  = targetSize.width  / size.width
        let heightRatio = targetSize.height / size.height
        
        // Figure out what our orientation is, and use that to form the rectangle
        var newSize: CGSize
        if(widthRatio > heightRatio) {
            newSize = CGSize(width: size.width * heightRatio, height: size.height * heightRatio)
        } else {
            newSize = CGSize(width: size.width * widthRatio,  height: size.height * widthRatio)
        }
        
        // This is the rect that we've calculated out and this is what is actually used below
        let rect = CGRect(x: 0, y: 0, width: newSize.width, height: newSize.height)
        
        // Actually do the resizing to the rect using the ImageContext stuff
        UIGraphicsBeginImageContextWithOptions(newSize, false, 1.0)
        image.draw(in: rect)
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return newImage!
    }
    
    class func getTimeDifference(_ strDate:String)->String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        let date = dateFormatter.date(from: strDate)//605271476.0
        
        let date1 = Date()
        
        let diff = Int(date1.timeIntervalSince1970 - date!.timeIntervalSince1970)
        
        let hours = diff / 3600
        let day = hours/24
        let minutes = (diff - hours * 3600) / 60
        let second = ((diff - hours * 3600) - minutes * 60)
        
        //        var strTempTime = ""
        if day > 0
        {
            return "\(day) Day"
        }
        else if hours > 0
        {
            return "\(hours) hr"
        }
        else if minutes > 0
        {
            return "\(minutes) min"
        }
        else
        {
            return "\(second) sec"
        }
        
        //        print("\(hours),\(minutes)")
        //        return "\(hours),\(minutes)"
        
    }
    class func getDateInStringInGivenFormat(_ strDate:String, strFormat:String)->String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        let date = dateFormatter.date(from: strDate)//605271476.0
        
        let dateFormatter2 = DateFormatter()
        dateFormatter2.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter2.dateFormat = strFormat
        return dateFormatter2.string(from: date!)
    }
    
    class func getChatDateInStringInGivenFormat(_ strDate:String, strFormat:String)->String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = "yyyy-MM-dd hh:mm:ss"
        let date = dateFormatter.date(from: strDate)//605271476.0
        
        let dateFormatter2 = DateFormatter()
        dateFormatter2.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter2.dateFormat = strFormat
        return dateFormatter2.string(from: date!)
    }
    class func getDateFromCalendarInGivenFormat(_ strDate:String, strFormat:String)->String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = "yyyy-MM-dd"
        let date = dateFormatter.date(from: strDate)//605271476.0
        
        let dateFormatter2 = DateFormatter()
        dateFormatter2.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter2.dateFormat = strFormat
        return dateFormatter2.string(from: date!)
    }
    class func getTimeSlotBetweenTwoTime(_ strStartDate:String,strEndDate:String)->[String]
    {
        var array: [String] = []
        
        let formatter = DateFormatter()
        formatter.dateFormat = "hh:mm a"
        
        let formatter2 = DateFormatter()
        formatter2.dateFormat = "hh:mm a"
        
        let startDate = strStartDate
        let endDate = strEndDate
        
        let date1 = formatter.date(from: startDate)
        let date2 = formatter.date(from: endDate)
        
        array.append(strStartDate)
        
        var i = 1
        while true {
            let date = date1?.addingTimeInterval(TimeInterval(i*15*60))
            if date == nil
            {
                break
            }
            let string = formatter2.string(from: date!)
            
            if date! >= date2! {
                break;
            }
            
            i += 1
            array.append(string.uppercased())
            
        }
        array.append(strEndDate)
        print(array)
        return array
    }
    class func openMailComposer(_ message:String,strEmail:String)
    {
        if let url = URL(string: "mailto:\(strEmail)") {
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url)
            } else {
                UIApplication.shared.openURL(url)
            }
        }
        
    }
    class func openCallComposer(_ strMobile:String)
    {
        if let url = URL(string: "tel://\(strMobile)") {
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url)
            } else {
                UIApplication.shared.openURL(url)
            }
        }
        
    }//
    class func openMessageComposer(_ strMobile:String)
    {
        if let url = URL(string: "sms://\(strMobile)") {
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url)
            } else {
                UIApplication.shared.openURL(url)
            }
        }
        
    }//
    class func setRightImageInTextField(_ tfTemp:UITextField)
    {
        let view = UIImageView.init(frame: CGRect.init(x: 0, y: 0, width: 30, height: 50))
        view.image = UIImage.init(named: "dropdown")
        view.contentMode = .center
        tfTemp.rightView = view
        tfTemp.rightViewMode = .always
        
    }
    
    
    class func clearUserDefault()
    {

        UserDefaults.standard.removePersistentDomain(forName: Bundle.main.bundleIdentifier!)
        UserDefaults.standard.synchronize()
    }
    
    class func getThumbnailImage(forUrl url: URL) -> UIImage? {
        let asset: AVAsset = AVAsset(url: url)
        let imageGenerator = AVAssetImageGenerator(asset: asset)
        imageGenerator.appliesPreferredTrackTransform = true //for getting thumnail in portrait

        do {
            let thumbnailImage = try imageGenerator.copyCGImage(at: CMTimeMake(value: 1, timescale: 60) , actualTime: nil)
            return UIImage(cgImage: thumbnailImage)
        } catch let error {
            print(error)
        }

        return nil
    }
    class func eventStringToDate(stringDate: String) -> Date? {
            
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd hh:mm a"
            dateFormatter.timeZone = TimeZone.current
           // dateFormatter.timeZone = TimeZone(abbreviation: "UTC")!
            let date = dateFormatter.date(from: stringDate)
            
            if let dateObject = date {
                return dateObject // return the date if date is not equal to null
            }
            
            return date
        }
}
//func displayToast(_ message : String)
//{
//    Toast.init(text: message).show()
//}
extension Date {
 static func getCurrentDate() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd/MM/yyyy"
        return dateFormatter.string(from: Date())

    }
}
