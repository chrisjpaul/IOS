////
////  APIManager.swift
////  Doctor Online
////
////  Created by Kindlebit on 29/06/22.
////
//
import Foundation
import UIKit
import SystemConfiguration
import Alamofire

struct API
{
    
//    static let BASE_URL = "http://18.246.71.89/api/"
    static let BASE_URL = "https://nexterapp.nexterforall.com/api/"
    static let BASE_URL_image = "https://nexterapp.nexterforall.com/"
 //   static let BASE_URL_image = "http://18.246.71.89/"
    static let register = "register"
    static let login = "login"
    static let forgot_password = "forgot-password"
    static let verifypin = "verify/pin"
    static let reset_password = "reset-password"
    static let profile = "profile"
    static let communities = "communities"
    static let communitiesDeat = "communities/"
    static let campaign = "campaign"
    static let searchCampaign = "searchCampaign"
    static let postPaymentStripe = "postPaymentStripe"
    static let posts = "posts"
    static let profile_edit = "profile_edit"
    static let deleteacocunt = "delete-account"
    static let stories = "stories"
    static let usercampaigns = "usercampaigns"
    static let logout = "logout"
    static let nearbycommunity = "nearbycommunity/"
    static let post_comment_list = "post_comment_list/"
    static let post_comment = "post_comment"
    static let change_password = "change-password"
    static let guestlogin = "guestlogin"
    static let save_stripe_id = "save_stripe_id"
    static let reportCampaign = "campaign_report"

    

}
public class APIManager {
    
    static let shared = APIManager()
    class func isConnectedToNetwork() -> Bool {
        var zeroAddress = sockaddr_in()
        zeroAddress.sin_len = UInt8(MemoryLayout.size(ofValue: zeroAddress))
        zeroAddress.sin_family = sa_family_t(AF_INET)
        let defaultRouteReachability = withUnsafePointer(to: &zeroAddress) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {zeroSockAddress in
                SCNetworkReachabilityCreateWithAddress(nil, zeroSockAddress)
            }
        }
        var flags = SCNetworkReachabilityFlags()
        if !SCNetworkReachabilityGetFlags(defaultRouteReachability!, &flags) {
            return false
        }
        let isReachable = (flags.rawValue & UInt32(kSCNetworkFlagsReachable)) != 0
        let needsConnection = (flags.rawValue & UInt32(kSCNetworkFlagsConnectionRequired)) != 0
        return (isReachable && !needsConnection)
    }
    func getJsonHeader() -> [String:String]{
        return ["Content-Type":"application/json", "Accept":"application/json"]
    }
    func getMultipartHeader() -> [String:String]{
        return ["Content-Type":"multipart/form-data", "Accept":"application/json"]
    }
    func toJson(_ dict:[String:Any]) -> String {
        let jsonData = try? JSONSerialization.data(withJSONObject: dict, options: [])
        let jsonString = String(data: jsonData!, encoding: .utf8)
        return jsonString!
    }
    func generateBoundaryString() -> String {
        return "Boundary-\(UUID().uuidString)"
    }
    func uploadImage(paramName: String, fileName: String, image: UIImage) {
        let url = URL(string: "http://api-host-name/v1/api/uploadfile/single")
        let boundary = UUID().uuidString
        let session = URLSession.shared
        var urlRequest = URLRequest(url: url!)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        var data = Data()
        data.append("\r\n--\(boundary)\r\n".data(using: .utf8)!)
        data.append("Content-Disposition: form-data; name=\"\(paramName)\"; filename=\"\(fileName)\"\r\n".data(using: .utf8)!)
        data.append("Content-Type: image/png\r\n\r\n".data(using: .utf8)!)
        data.append(image.pngData()!)
        data.append("\r\n--\(boundary)--\r\n".data(using: .utf8)!)
        session.uploadTask(with: urlRequest, from: data, completionHandler: { responseData, response, error in
            if error == nil {
                let jsonData = try? JSONSerialization.jsonObject(with: responseData!, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
            }
        }).resume()
    }
    
    func registerApiMethod(parameters:[String:Any],ApiUrl:String,isLogin:Bool?, completionHandler: @escaping (Any?) -> Swift.Void) {
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let headers: HTTPHeaders
        headers = ["Content-Type":"multipart/form-data", "Accept":"application/json"]
        AF.upload(multipartFormData: { (multipartFormData) in
            for (key, value) in parameters {
                multipartFormData.append((value as! String).data(using: String.Encoding.utf8)!, withName: key)
            }
            //            if imageData.count != 0{
            //                multipartFormData.append(imageData, withName: "prof_image", fileName: "image.png", mimeType: "image/png")
            //            }
        },to: URL.init(string: ApiUrl)!, usingThreshold: UInt64.init(),
                  method: .post,
                  headers: headers).response{ response in
            if response.data?.count ?? 0 > 0 {
                do {
                    AppDelegate().sharedDelegate?.hideProgress()
                    let jsonData = try? JSONSerialization.jsonObject(with: response.data!, options: .allowFragments)
                    
                    if let json = jsonData as? [String: Any] {
                        print(json)
                    }
                    if isLogin == true {
                        let gitData = try JSONDecoder().decode(Login.self, from: response.data!)
                        completionHandler(gitData)
                    }
                    else{
                        let gitData = try JSONDecoder().decode(Login.self, from: response.data!)
                        completionHandler(gitData)
                    }
                    
                } catch let err {
                    print("Err", err)
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            }
            else
            {
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }
    }
    func forgotPasswordMethod(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let headers: HTTPHeaders
        headers = ["Content-Type":"multipart/form-data", "Accept":"application/json"]
        AF.upload(multipartFormData: { (multipartFormData) in
            for (key, value) in parameters {
                multipartFormData.append((value as! String).data(using: String.Encoding.utf8)!, withName: key)
            }
        },to: URL.init(string: ApiUrl!)!, usingThreshold: UInt64.init(),
                  method: .post,
                  headers: headers).response{ response in
            if response.data?.count ?? 0 > 0 {
                do {
                    AppDelegate().sharedDelegate?.hideProgress()
                    let jsonData = try? JSONSerialization.jsonObject(with: response.data!, options: .allowFragments)
                    
                    if let json = jsonData as? [String: Any] {
                        print(json)
                    }
                    let gitData = try JSONDecoder().decode(Forgot.self, from: response.data!)
                    completionHandler(gitData)
                                    
                } catch let err {
                    print("Err", err)
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            }
            else
            {
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }
    }
    
    func resetPasswordMethod(parameters:[String:Any],ApiUrl:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let headers: HTTPHeaders
        headers = ["Content-Type":"multipart/form-data", "Accept":"application/json"]
        AF.upload(multipartFormData: { (multipartFormData) in
            for (key, value) in parameters {
                multipartFormData.append((value as! String).data(using: String.Encoding.utf8)!, withName: key)
            }
        },to: URL.init(string: ApiUrl!)!, usingThreshold: UInt64.init(),
                  method: .post,
                  headers: headers).response{ response in
            if response.data?.count ?? 0 > 0 {
                do {
                    AppDelegate().sharedDelegate?.hideProgress()
                    let jsonData = try? JSONSerialization.jsonObject(with: response.data!, options: .allowFragments)
                    
                    if let json = jsonData as? [String: Any] {
                        print(json)
                    }
                    let gitData = try JSONDecoder().decode(resetModel.self, from: response.data!)
                    completionHandler(gitData)
                                    
                } catch let err {
                    print("Err", err)
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            }
            else
            {
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }
    }
    func verifyOTP(parameters:[String:Any],ApiUrl:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let headers: HTTPHeaders
        headers = ["Content-Type":"multipart/form-data", "Accept":"application/json"]
        AF.upload(multipartFormData: { (multipartFormData) in
            for (key, value) in parameters {
                multipartFormData.append((value as! String).data(using: String.Encoding.utf8)!, withName: key)
            }
        },to: URL.init(string: ApiUrl!)!, usingThreshold: UInt64.init(),
                  method: .post,
                  headers: headers).response{ response in
            if response.data?.count ?? 0 > 0 {
                do {
                    AppDelegate().sharedDelegate?.hideProgress()
                    let jsonData = try? JSONSerialization.jsonObject(with: response.data!, options: .allowFragments)
                    
                    if let json = jsonData as? [String: Any] {
                        print(json)
                    }
                    let gitData = try JSONDecoder().decode(Forgot.self, from: response.data!)
                    completionHandler(gitData)
                                    
                } catch let err {
                    print("Err", err)
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            }
            else
            {
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }
    }
    func getCommunityAPIMethod(parameters:[String:Any],ApiUrl:String?,token:String?,isloadMore:Bool?, completionHandler: @escaping (Any?) -> Swift.Void) {
        if isloadMore == false {
            AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        }
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "GET"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(communityModel.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    func getCommunityDetailAPIMethod(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "GET"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(communityDetail.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    func getCompaignAPIMethod(parameters:[String:Any],ApiUrl:String?,token:String?,isload:Bool?, completionHandler: @escaping (Any?) -> Swift.Void) {
        if isload == false {
            AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        }
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "GET"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(compaignModel.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    func getsearchCompaignAPIMethod(parameters:[String:Any],ApiUrl:String?,token:String?,isload:Bool?, completionHandler: @escaping (Any?) -> Swift.Void) {
        if isload == false {
            AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        }
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "GET"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(searchcompaignModel.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    func getSigleCompaignAPIMethod(parameters:[String:Any],ApiUrl:String?,token:String?,isload:Bool?, completionHandler: @escaping (Any?) -> Swift.Void) {
        if isload == false {
            AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        }
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "GET"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(SingleCampaign.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    
    func stripPaymenet(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let headers: HTTPHeaders
        headers = ["Content-Type":"multipart/form-data", "Accept":"application/json","Authorization":"Bearer " + (token ?? "")]
        print("parameters::",parameters)
        AF.upload(multipartFormData: { (multipartFormData) in
            for (key, value) in parameters {
                multipartFormData.append((value as! String).data(using: String.Encoding.utf8)!, withName: key)
            }
        },to: URL.init(string: ApiUrl!)!, usingThreshold: UInt64.init(),
                  method: .post,
                  headers: headers).response{ response in
            if response.data?.count ?? 0 > 0 {
                do {
                    AppDelegate().sharedDelegate?.hideProgress()
                    let jsonData = try? JSONSerialization.jsonObject(with: response.data!, options: .allowFragments)
                    
                    if let json = jsonData as? [String: Any] {
                        print(json)
                    }
                    let gitData = try JSONDecoder().decode(StripeModel.self, from: response.data!)
                    completionHandler(gitData)
                                    
                } catch let err {
                    print("Err", err)
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            }
            else
            {
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.responseString { strRes in
            print("strRes ::",strRes)
        }
    }
    func addCampaignMethod(parameters:[String:Any],ApiUrl:String,imageData:Data,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let headers: HTTPHeaders
        headers = ["Content-Type":"multipart/form-data","Accept":"application/json","Authorization":"Bearer " + (token ?? "")]
        AF.upload(multipartFormData: { (multipartFormData) in
            for (key, value) in parameters {
                let gg = (value as? String)?.data(using: String.Encoding.utf8)
                multipartFormData.append(gg ?? Data() , withName: key)
            }
            if imageData.count != 0{
                multipartFormData.append(imageData, withName: "image", fileName: "image.png", mimeType: "image/png")
            }
        },to: URL.init(string: ApiUrl)!, usingThreshold: UInt64.init(),
                  method: .post,
                  headers: headers).response{ response in
            if response.data?.count ?? 0 > 0 {
                do {
                    AppDelegate().sharedDelegate?.hideProgress()
                    let jsonData = try? JSONSerialization.jsonObject(with: response.data!, options: .allowFragments)
                    
                    if let json = jsonData as? [String: Any] {
                        print(json)
                    }
                    let gitData = try JSONDecoder().decode(AddCampaign.self, from: response.data!)
                    completionHandler(gitData)
                
                    
                } catch let err {
                    print("Err", err)
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            }
            else
            {
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }
    }
    func getPostMethod(parameters:[String:Any],ApiUrl:String?,token:String?, isLoad:Bool?, completionHandler: @escaping (Any?) -> Swift.Void) {
        
        if isLoad == false
        {
            AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        }
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "GET"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(Post.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    func getProfileAPIMethod(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        
//        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "GET"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(Profile.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    
    func editProfileUpdate(parameters:[String:Any],ApiUrl:String,token:String?,imageData:Data, completionHandler: @escaping (Any?) -> Swift.Void) {
        
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let headers: HTTPHeaders
        headers = ["Content-Type":"multipart/form-data", "Accept":"application/json","Authorization":"Bearer " + (token ?? "")]
        AF.upload(multipartFormData: { (multipartFormData) in
            for (key, value) in parameters {
                let gg = (value as? String)?.data(using: String.Encoding.utf8)
                multipartFormData.append(gg ?? Data() , withName: key)
            }
            if imageData.count != 0{
                multipartFormData.append(imageData, withName: "image", fileName: "image.png", mimeType: "image/png")
            }
        },to: URL.init(string: ApiUrl)!, usingThreshold: UInt64.init(),
                  method: .post,
                  headers: headers).response{ response in
            if response.data?.count ?? 0 > 0 {
                do {
                    AppDelegate().sharedDelegate?.hideProgress()
                    let jsonData = try? JSONSerialization.jsonObject(with: response.data!, options: .allowFragments)
                    
                    if let json = jsonData as? [String: Any] {
                        print(json)
                    }
                    let gitData = try JSONDecoder().decode(EditProfile.self, from: response.data!)
                    completionHandler(gitData)
                    
                } catch let err {
                    print("Err", err)
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            }
            else
            {
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }
    }
    
    func storyUpload(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let headers: HTTPHeaders
        headers = ["Content-Type":"multipart/form-data", "Accept":"application/json","Authorization":"Bearer " + (token ?? "")]
        AF.upload(multipartFormData: { (multipartFormData) in
            for (key, value) in parameters {
                multipartFormData.append((value as! String).data(using: String.Encoding.utf8)!, withName: key)
            }
        },to: URL.init(string: ApiUrl!)!, usingThreshold: UInt64.init(),
                  method: .post,
                  headers: headers).response{ response in
            if response.data?.count ?? 0 > 0 {
                do {
                    AppDelegate().sharedDelegate?.hideProgress()
                    let jsonData = try? JSONSerialization.jsonObject(with: response.data!, options: .allowFragments)
                    
                    if let json = jsonData as? [String: Any] {
                        print(json)
                    }
                    let gitData = try JSONDecoder().decode(EditProfile.self, from: response.data!)
                    completionHandler(gitData)
                                    
                } catch let err {
                    print("Err", err)
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            }
            else
            {
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }
    }
    func getUserCompaignAPIMethod(parameters:[String:Any],ApiUrl:String?,isload:Bool?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        if isload == false
        {
//            AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        }
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "GET"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(userCampaign.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    func logoutMethod(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        
        request.httpBody = try! JSONSerialization.data(withJSONObject: parameters, options: [])
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(Profile.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    
    func reportCampaignPostMethod(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        print("ApiUrl ::",ApiUrl ?? "")
        print("parameters ::",parameters)
        print("token ::",token ?? "")
        
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        
        request.httpBody = try! JSONSerialization.data(withJSONObject: parameters, options: [])
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(EditProfile.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    
    func deleteAccountMethod(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        
        request.httpBody = try! JSONSerialization.data(withJSONObject: parameters, options: [])
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(DeleteAccount.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    func getNearByCommunityAPIMethod(parameters:[String:Any],ApiUrl:String?,token:String?,isloadMore:Bool?, completionHandler: @escaping (Any?) -> Swift.Void) {
        if isloadMore == false {
            AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        }
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "GET"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(NearBy.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    
    func getCommentMethod(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "GET"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(Comment.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    func AddpostComment(parameters:[String:Any],post_id:String?,name:String?,comment:String,commentable_id:String?,ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
//        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
//        let headers: HTTPHeaders
//        headers = ["Content-Type":"multipart/form-data", "Accept":"application/json","Authorization":"Bearer " + (token ?? "")]
//
//        AF.upload(multipartFormData: { (multipartFormData) in
//            for (key, value) in parameters {
//                let gg = (value as? String)?.data(using: String.Encoding.utf8)
//                multipartFormData.append(gg ?? Data() , withName: key)
//            }
//        },to: URL.init(string: ApiUrl!)!, usingThreshold: UInt64.init(),
//                  method: .post,
//                  headers: headers).response{ response in
//            if response.data?.count ?? 0 > 0 {
//                do {
//                    AppDelegate().sharedDelegate?.hideProgress()
//                    let jsonData = try? JSONSerialization.jsonObject(with: response.data!, options: .allowFragments)
//
//                    if let json = jsonData as? [String: Any] {
//                        print(json)
//                    }
//                    let gitData = try JSONDecoder().decode(AddCampaign.self, from: response.data!)
//                    completionHandler(gitData)
//
//                } catch let err {
//                    print("Err", err)
//                    AppDelegate().sharedDelegate?.hideProgress()
//                }
//            }
//            else
//            {
//                AppDelegate().sharedDelegate?.hideProgress()
//            }
//        }
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let parameters = [
          [
            "key": "post_id",
            "value": post_id ?? "",
            "type": "text"
          ],
          [
            "key": "name",
            "value": name ?? "",
            "type": "text"
          ],
          [
            "key": "comment",
            "value": comment ,
            "type": "text"
          ],
          [
            "key": "commentable_id",
            "value": commentable_id ?? "",
            "type": "text"
          ],
          [
            "key": "status",
            "value": "1",
            "type": "text"
          ]] as [[String : Any]]

        let boundary = "Boundary-\(UUID().uuidString)"
        var body = ""
        for param in parameters {
          if param["disabled"] == nil {
            let paramName = param["key"]!
            body += "--\(boundary)\r\n"
            body += "Content-Disposition:form-data; name=\"\(paramName)\""
            if param["contentType"] != nil {
              body += "\r\nContent-Type: \(param["contentType"] as! String)"
            }
            let paramType = param["type"] as! String
            if paramType == "text" {
              let paramValue = param["value"] as! String
              body += "\r\n\r\n\(paramValue)\r\n"
            } else {
              let paramSrc = param["src"] as! String
              let fileData = Data(paramSrc.utf8)

              let fileContent = String(data: fileData, encoding: .utf8)!
              body += "; filename=\"\(paramSrc)\"\r\n"
                + "Content-Type: \"content-type header\"\r\n\r\n\(fileContent)\r\n"
            }
          }
        }
        body += "--\(boundary)--\r\n";
        let postData = body.data(using: .utf8)
        var request = URLRequest(url: URL(string: "https://nexterapp.nexterforall.com/api/post_comment")!,timeoutInterval: Double.infinity)
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        request.addValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        request.httpBody = postData

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(Comment.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
          print(String(data: data, encoding: .utf8)!)
        }

        task.resume()
    }
    func oldPasswordMethod(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let headers: HTTPHeaders
        headers = ["Content-Type":"multipart/form-data", "Accept":"application/json","Authorization":"Bearer " + (token ?? "")]
        
        AF.upload(multipartFormData: { (multipartFormData) in
            for (key, value) in parameters {
                multipartFormData.append((value as! String).data(using: String.Encoding.utf8)!, withName: key)
            }
        },to: URL.init(string: ApiUrl!)!, usingThreshold: UInt64.init(),
                  method: .post,
                  headers: headers).response{ response in
            if response.data?.count ?? 0 > 0 {
                do {
                    AppDelegate().sharedDelegate?.hideProgress()
                    let jsonData = try? JSONSerialization.jsonObject(with: response.data!, options: .allowFragments)
                    
                    if let json = jsonData as? [String: Any] {
                        print(json)
                    }
                    let gitData = try JSONDecoder().decode(Forgot.self, from: response.data!)
                    completionHandler(gitData)
                                    
                } catch let err {
                    print("Err", err)
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            }
            else
            {
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }
    }
    func postGuestUserMethod(ApiUrl:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
   //     AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(Login.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    
    func saveStripeMethod(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let headers: HTTPHeaders
        headers = ["Content-Type":"multipart/form-data", "Accept":"application/json","Authorization":"Bearer " + (token ?? "")]
        AF.upload(multipartFormData: { (multipartFormData) in
            for (key, value) in parameters {
                multipartFormData.append((value as! String).data(using: String.Encoding.utf8)!, withName: key)
            }
        },to: URL.init(string: ApiUrl!)!, usingThreshold: UInt64.init(),
                  method: .post,
                  headers: headers).response{ response in
            if response.data?.count ?? 0 > 0 {
                do {
                    AppDelegate().sharedDelegate?.hideProgress()
                    let jsonData = try? JSONSerialization.jsonObject(with: response.data!, options: .allowFragments)
                    
                    if let json = jsonData as? [String: Any] {
                        print(json)
                    }
                    let gitData = try JSONDecoder().decode(Login.self, from: response.data!)
                    completionHandler(gitData)
                                    
                } catch let err {
                    print("Err", err)
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            }
            else
            {
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }
    }
    func getStoryAPIMethod(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
       
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "GET"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(Story.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
    func deleteCampaign(parameters:[String:Any],ApiUrl:String?,token:String?, completionHandler: @escaping (Any?) -> Swift.Void) {
        
        AppDelegate().sharedDelegate?.showProgress(message: "Loading")
        let request = NSMutableURLRequest(url: URL(string: ApiUrl ?? "")!)
        let session = URLSession.shared
        request.httpMethod = "DELETE"
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("Bearer " + (token ?? ""), forHTTPHeaderField: "Authorization")
        session.dataTask(with: request as URLRequest) { data, response, error in
            guard let data = data else {
                AppDelegate().sharedDelegate?.hideProgress()
                return
            }
            do {
                let jsonData = try? JSONSerialization.jsonObject(with: data, options: .allowFragments)
                if let json = jsonData as? [String: Any] {
                    print(json)
                }
                let gitData = try JSONDecoder().decode(Post.self, from: data)
                completionHandler(gitData)
                DispatchQueue.main.async {
                    AppDelegate().sharedDelegate?.hideProgress()
                }
            } catch let err {
                print("Err", err)
                AppDelegate().sharedDelegate?.hideProgress()
            }
        }.resume()
    }
}
