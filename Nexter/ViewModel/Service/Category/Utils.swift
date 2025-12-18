//
//  Utils.swift
//
//
//  Created by on 11/12/15.
//  Copyright © 2015 Bitcot. All rights reserved.
//

import Foundation
import ImageIO
import UIKit
import CoreTelephony

extension Int {
    func toBool () ->Bool? {
        
        switch self {
        case 0:
            return false
        case 1:
            return true
        default:
            return nil
        }
    }
}

func isAnyNil(optionals: Optional<Any> ...) -> Bool {
    return optionals.contains { $0 == nil }
}

public func generateStateWithLength (len : Int) -> NSString {
    let letters : NSString = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let randomString : NSMutableString = NSMutableString(capacity: len)
    for _ in 0 ..< len{
        let length = UInt32 (letters.length)
        let rand = arc4random_uniform(length)
        randomString.appendFormat("%C", letters.character(at: Int(rand)))
    }
    return randomString
}

//MARK: - User Default Helpers

public func setUserDefault(key: String, value: AnyObject) {
    let userDefaults = UserDefaults.standard
    userDefaults.setValue(value, forKey: key)
    userDefaults.synchronize()
}


public func setUserDefault(key: String, forBoolValue value: Bool) {
    let userDefaults = UserDefaults.standard
    userDefaults.set(value, forKey: key)
    userDefaults.synchronize()
}

public func getUserDefault(key: String) -> AnyObject? {
    let userDefaults = UserDefaults.standard
    return userDefaults.value(forKey: key) as AnyObject?
}


public func checkForKey(key: String) -> Bool {
    let userDefaults = UserDefaults.standard
    return userDefaults.bool(forKey: key)
}

public func remove(key: String) {
    let userDefaults = UserDefaults.standard
    userDefaults.removeObject(forKey: key)
    userDefaults.synchronize()
}

public func appModeChange() -> UIColor {
    
    let flag = getUserDefault(key: "mode") as? String
    if flag == "light" {
        return .white
    }
    else
    {
      
        return UIColor.init(named: "ThemeColor") ??  #colorLiteral(red: 0.06274510175, green: 0, blue: 0.1921568662, alpha: 1)
    }
}
public func changeTitleColor() -> UIColor {
    
    let flag = getUserDefault(key: "mode") as? String
    if flag == "light" {
        return .black
    }
    else
    {
       
        return .white

    }
}
public func appnavColor() -> UIColor {
    
    let flag = getUserDefault(key: "mode") as? String
    if flag == "light" {
        return UIColor.init(named: "PurpleColor") ??  #colorLiteral(red: 0.937254902, green: 0.4039215686, blue: 0.2156862745, alpha: 1)
    }
    else
    {
       
        return .black
    }
}

public func menuCellBackgroubd() -> UIColor {
    
    let flag = getUserDefault(key: "mode") as? String
    if flag == "light" {
        return .white
    }
    else
    {
       
        return .darkGray
    }
}


// MARK: - UIImage Helpers

public func resizeImage(image: UIImage, size: CGSize) -> UIImage? {
    var returnImage: UIImage?
    
    var scaleFactor: CGFloat = 1.0
    var scaledWidth = size.width
    var scaledHeight = size.height
    var thumbnailPoint = CGPoint(x: 0, y: 0)
    
    if !image.size.equalTo(size) {
        let widthFactor = size.width / image.size.width
        let heightFactor = size.height / image.size.height
        
        if widthFactor > heightFactor {
            scaleFactor = widthFactor
        } else {
            scaleFactor = heightFactor
        }
        
        scaledWidth = image.size.width * scaleFactor
        scaledHeight = image.size.height * scaleFactor
        
        if widthFactor > heightFactor {
            thumbnailPoint.y = (size.height - scaledHeight) * 0.5
        } else if widthFactor < heightFactor {
            thumbnailPoint.x = (size.width - scaledWidth) * 0.5
        }
    }
    
    UIGraphicsBeginImageContextWithOptions(size, true, 0)
    
    var thumbnailRect = CGRect.zero
    thumbnailRect.origin = thumbnailPoint
    thumbnailRect.size.width = scaledWidth
    thumbnailRect.size.height = scaledHeight
    
    image.draw(in: thumbnailRect)
    
    returnImage = UIGraphicsGetImageFromCurrentImageContext()
    
    UIGraphicsEndImageContext()
    
    
    //    let imageData = UIImagePNGRepresentation(image)
    //
    //    if let imageSource = CGImageSourceCreateWithData(imageData!, nil) {
    //        let options: [NSString: NSObject] = [
    ////            kCGImageSourceThumbnailMaxPixelSize: max(size.width, size.height) / 2.0,
    //            kCGImageSourceThumbnailMaxPixelSize: max(size.width, size.height),
    //            kCGImageSourceCreateThumbnailFromImageAlways: true
    //        ]
    //
    //        returnImage = CGImageSourceCreateThumbnailAtIndex(imageSource, 0, options).flatMap { UIImage(CGImage: $0) }
    //    }
    
    return returnImage
}

//MARK:CustomBarButton

public  func customBarButtonDesign(_ iconName:String,title:String) -> UIButton{
    let btn = UIButton(type: .custom)
    btn.setImage(UIImage(named: iconName), for: .normal)
    //btn2.imageEdgeInsets = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 25)
    btn.setTitle(title, for: .normal)
    btn.frame = CGRect(x: 0, y: 0, width: 65, height: 65)
    return btn
    
}
//Mark:end

//MARK:date & time

func addDaysToDate(date:Date) -> Date{
   let calendar = Calendar.current
    // return calendar.dateByAddingUnit(.Day, value: 7, toDate: NSDate(), options: [])!
    return calendar.date(byAdding: .day, value: 7, to: NSDate() as Date)!
}

func getWeekDatesForDate(date:Date) -> [Date]{
    let calendar = Calendar.current
    var startOfTheWeek = Date()
    var endOfWeek: Date?
    var interval = TimeInterval(0)
    let currentDate = date
    
   // calendar.rangeOfUnit(.WeekOfMonth, startDate: &startOfTheWeek, interval: &interval, forDate: currentDate)
   // func range(of unit: NSCalendar.Unit,start datep: AutoreleasingUnsafeMutablePointer<NSDate?>?,
              // interval tip: UnsafeMutablePointer<TimeInterval>?,
              // for date: Date)

    calendar.dateInterval(of: .weekOfMonth, start: &startOfTheWeek, interval: &interval, for: currentDate)
    endOfWeek = startOfTheWeek.addingTimeInterval(interval - 1)
    //let thisWeekDates = fetchDatesBetween(toDate: startOfTheWeek!, fromDate: endOfWeek)
    let thisWeekDates = fetchDatesBetween(toDate: startOfTheWeek, fromDate: endOfWeek!)
    return thisWeekDates
}

func getMonthDatesForDate(date:Date) -> [Date]{
    let calendar = Calendar.current
    var startOfTheWeek = Date()
    var endOfWeek: Date!
    var interval = TimeInterval(0)
    let currentDate = date
    //calendar.rangeOfUnit(.Month, startDate: &startOfTheWeek, interval: &interval, forDate: currentDate)
    calendar.dateInterval(of: .month, start: &startOfTheWeek, interval: &interval, for: currentDate)
    endOfWeek = startOfTheWeek.addingTimeInterval(interval - 1)
    let thisWeekDates = fetchDatesBetween(toDate: startOfTheWeek, fromDate: endOfWeek)
    return thisWeekDates
}

func getMonthsStartAndEndDate(date:Date) -> (Date,Date){
    let calendar = Calendar.current
    var startOfTheMonth = Date()
    var endOfMonth: Date!
    var interval = TimeInterval(0)
    let currentDate = date
   // calendar.rangeOfUnit(.Month, startDate: &startOfTheMonth, interval: &interval, forDate: currentDate)
    calendar.dateInterval(of: .month, start: &startOfTheMonth, interval: &interval, for: currentDate)
    endOfMonth = startOfTheMonth.addingTimeInterval(interval - 1)
    return (startOfTheMonth,endOfMonth!)
}

func getDateMilliSecFromString(date:String) -> NSDate{ //2013-03-29T15:27:00Z to 2013-03-29 15:27:00 +0000
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
    return dateFormatter.date(from: date)! as NSDate
}

func getEpoch() -> TimeInterval{
    let epoc = NSDate().timeIntervalSince1970
    return epoc
}

func getThisWeekDates() -> [Date]{
    let calendar = Calendar.current
    var startOfTheWeek = Date()
    var endOfWeek: Date!
    var interval = TimeInterval(0)
    let currentDate = Date()
   // calendar.rangeOfUnit(.WeekOfMonth, startDate: &startOfTheWeek, interval: &interval, forDate: currentDate)
    calendar.dateInterval(of: .weekOfMonth, start: &startOfTheWeek, interval: &interval, for:currentDate)
    endOfWeek = startOfTheWeek.addingTimeInterval(interval - 1)
    let thisWeekDates = fetchDatesBetween(toDate: startOfTheWeek , fromDate: endOfWeek )
    return thisWeekDates
}

func getNextWeekDates() -> [Date]{
    let calendar = Calendar.current
    var startOfTheWeek = Date()
    var endOfWeek: Date!
    var interval = TimeInterval(0)
    let currentDate = addDaysToDate(date: Date())
    
    //calendar.rangeOfUnit(.WeekOfMonth, startDate: &startOfTheWeek, interval: &interval, forDate: currentDate)
    calendar.dateInterval(of: .weekOfMonth, start: &startOfTheWeek, interval: &interval, for: currentDate)
    endOfWeek = startOfTheWeek.addingTimeInterval(interval - 1)
    let nextWeekDates = fetchDatesBetween(toDate: startOfTheWeek , fromDate: endOfWeek)
    return nextWeekDates as [Date]
}
 

func fetchDatesBetween(toDate:Date, fromDate:Date) -> [Date]{
    let calendar = Calendar.current
    
    // Formatter for printing the date, adjust it according to your needs:
    let fmt = DateFormatter()
    fmt.dateFormat = "dd/MM/yyyy"
    var dates = [Date]()
    // While date <= endDate ...
    var startDate = toDate
    while startDate.compare(fromDate as Date) != .orderedDescending {
        //        print(fmt.stringFromDate(toDate))
        // Advance by one day:
        dates.append(startDate)
       // startDate = calendar.dateByAddingUnit(.Day, value: 1, toDate: startDate, options: [])!
        startDate = calendar.date(byAdding: .day, value: 1, to: startDate)!
    }
    return dates
}


func fetchDayAndDate(date:Date) -> (String,String){
    let fmt = DateFormatter()
    fmt.dateFormat = "EEEE"
    let day = fmt.string(from: date)
    fmt.dateFormat = "MM/dd"
    let date = fmt.string(from: date)
    return (day,date)
}

func fetchShortDayAndDate(date:Date) -> (String,String){
    let fmt = DateFormatter()
    fmt.dateFormat = "EE"
    let day = fmt.string(from: date)
    fmt.dateFormat = "MM/dd"
    let date = fmt.string(from: date)
    return (day,date)
}

func formattedTime(startTime:Date, duration:Int) ->String{
    let timePassed = abs(startTime.timeIntervalSinceNow)
    let durationInSec = duration * 60
    let timeRemaining = durationInSec - Int(timePassed)
    if timeRemaining > 0{
        let hours = timeRemaining/(60*60)
        let minutes = (timeRemaining%(60*60))/60
        let seconds = (timeRemaining%(60*60))%60
        return String(format: "%02d:%02d:%02d", hours,minutes,seconds)
    }
    return "00:00:00"
}

func formattedTime(durationInSec:TimeInterval) ->String{
    let duration = Int(durationInSec)
    if duration > 0{
        let minutes = (duration%(60*60))/60
        let seconds = (duration%(60*60))%60
        return String(format: "%02d:%02d",minutes,seconds)
    }
    return "00:00"
}

func getDateFromTZString(date:String) -> Date{ //2013-03-29T15:27:00Z to 2013-03-29 15:27:00 +0000
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
    return dateFormatter.date(from: date)!
}

func convertStringToDate(date:String) -> Date{ //2013-03-29T15:27:00Z to 2013-03-29 15:27:00 +0000
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd"
    return dateFormatter.date(from: date)!
}

func getDateFromTZStringWithoutMS(date:String) -> Date{ //2013-03-29T15:27:00Z to
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ"
    return dateFormatter.date(from: date)!
}

func dateWithoutTime(string:String) -> Date{ //2013-03-29T15:27:00Z to 2013-03-29 15:27:00 +0000
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd"
    return dateFormatter.date(from: string)!
}

func getTimeFromDate(date:Date) -> String{ //2013-03-29T15:27:00Z to 2013-03-29 15:27:00 +0000
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "h:mm aa"
    return dateFormatter.string(from: date)
}

func fetchDateFromString(string:String) -> Date{ // 2013-03-29 15:27:00
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "yyyy-MM-dd"
    return dateFormatter.date(from: string)!
}

func getStringFromDate(date:Date) -> String{ //24 January 2017
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "dd MMMM yyyy"
    return dateFormatter.string(from: date)
}

func dateInddmmyy(date:Date) -> String{
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "MM/dd/yy"
    return dateFormatter.string(from: date)
}


func getTimeStringFromDate(date:Date) -> String{ // inputDate: 2013-03-29 15:27:00 +0000
    let dateFormatter = DateFormatter()
    //dateFormatter.dateFormat = "HH:mm aa"
    dateFormatter.dateFormat = "HH:mm"
    return dateFormatter.string(from: date)
}

func localTimeZoneName() -> String{
    let timeZone = NSTimeZone.local;
    return timeZone.identifier
}

func fetchDateTimeZoneString(date:Date) -> String{
    let time = getStringFromDate(date: date)
    let timeZone = localTimeZoneName()
    return "\(time) \(timeZone)"
}

//MARK: - Directory Functions

func getDocumentsDirectory() -> String {
    let paths = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)
    let documentsDirectory = paths[0]
    return documentsDirectory
}

//MARK: - Alert Functions

func showAlert(target: UIViewController, message: String?, title: String?, buttonTitle: String?) {
    let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
    
    let okAction = UIAlertAction(title: buttonTitle, style: .default) { (action) -> Void in
        alert.dismiss(animated: true, completion: nil)
    }
    
    alert.addAction(okAction)
    target.present(alert, animated: true, completion: nil)
    alert.view.tintColor = UIColor.black
}


func showActionSheetAlert(target: UIViewController, message: String?,title:String?, buttonTitle1:String?,buttonTitle2:String?,buttonTitle3:String, completionBlock:@escaping (Int) -> Void){
    let optionMenu = UIAlertController(title: title, message: message, preferredStyle: .actionSheet)
    
    let action1 = UIAlertAction(title: buttonTitle1, style: .default) { (action) in
        optionMenu.dismiss(animated: true, completion: nil)
        completionBlock(1)
    }
    
    let action2 = UIAlertAction(title: buttonTitle2, style: .default) { (action) in
        optionMenu.dismiss(animated: true, completion: nil)
        completionBlock(2)
    }
    
    let action3 = UIAlertAction(title: buttonTitle3, style: .cancel) { (action) in
        optionMenu.dismiss(animated: true, completion: nil)
        completionBlock(3)
    }
    optionMenu.addAction(action1)
    optionMenu.addAction(action2)
    optionMenu.addAction(action3)
    target.present(optionMenu, animated: true, completion: nil)
}

func showAlert(target: UIViewController, message: String?, title: String?, buttonTitle: String?, completionBlock:@escaping () -> Void) {
    let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
    
    let okAction = UIAlertAction(title: buttonTitle, style: .default) { (action) -> Void in
        alert.dismiss(animated: true, completion: nil)
        completionBlock()
    }
    
    alert.addAction(okAction)
    target.present(alert, animated: true, completion: nil)
    alert.view.tintColor = UIColor.black
}

func showAlert(target: UIViewController, message: String?, title: String?, buttonTitle: String?, buttonTitle2: String?, completionBlock:@escaping (Int) -> Void) {
    let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
    
    let action1 = UIAlertAction(title: buttonTitle, style: .default) { (action) -> Void in
        alert.dismiss(animated: true, completion: nil)
        completionBlock(1)
    }
    
    let action2 = UIAlertAction(title: buttonTitle2, style: .default) { (action) -> Void in
        alert.dismiss(animated: true, completion: nil)
        completionBlock(2)
    }
    alert.addAction(action1)
    alert.addAction(action2)
    target.present(alert, animated: true, completion: nil)
    alert.view.tintColor = UIColor.black
}


func showAlert(message: String?, title: String?) -> UIAlertController{
    let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
    return alert
}


extension Date {
    func timeAgoDisplay() -> String {
        let calendar = Calendar.current
        let minuteAgo = calendar.date(byAdding: .minute, value: -1, to: Date())!
        let hourAgo = calendar.date(byAdding: .hour, value: -1, to: Date())!
        let dayAgo = calendar.date(byAdding: .day, value: -1, to: Date())!
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: Date())!
        if minuteAgo < self {
            let diff = Calendar.current.dateComponents([.second], from: self, to: Date()).second ?? 0
            return "\(diff)s"
        } else if hourAgo < self {
            let diff = Calendar.current.dateComponents([.minute], from: self, to: Date()).minute ?? 0
            return "\(diff)m"
        } else if dayAgo < self {
            let diff = Calendar.current.dateComponents([.hour], from: self, to: Date()).hour ?? 0
            return "\(diff)h"
        } else if weekAgo < self {
            let diff = Calendar.current.dateComponents([.day], from: self, to: Date()).day ?? 0
            return "\(diff)d"
        }
        let diff = Calendar.current.dateComponents([.weekOfYear], from: self, to: Date()).weekOfYear ?? 0
        return "\(diff)w"
    }
}

extension String {
    func convertDateFormatter(format:String = "yyyy-MM-d",formatter:String = "MMM d, yyyy") -> String {
        let dateFormatter = DateFormatter()
        let gregorianCalendar = NSCalendar(calendarIdentifier: NSCalendar.Identifier.gregorian)!
        dateFormatter.calendar = gregorianCalendar as Calendar
        dateFormatter.dateFormat = format
        let convertedDate = dateFormatter.date(from: self)
        guard dateFormatter.date(from: self) != nil else {
            return ""
        }
        dateFormatter.dateFormat = formatter
        dateFormatter.timeZone = NSTimeZone.local
        dateFormatter.locale = Locale.current
        let timeStamp = dateFormatter.string(from: convertedDate!)
        return timeStamp
    }
}


