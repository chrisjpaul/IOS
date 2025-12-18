//
//  AppDelegate.swift
//  Nexter
//
//  Created by Shailendra Yadav on 04/01/23.
//

import UIKit
import CoreData
import IQKeyboardManager
import SVProgressHUD
import Firebase
import Stripe
import CoreLocation
import GooglePlaces

@main
class AppDelegate: UIResponder, UIApplicationDelegate,UNUserNotificationCenterDelegate,MessagingDelegate {
    
    var window: UIWindow?
    var restrictRotation:UIInterfaceOrientationMask = .portrait
    var sharedDelegate = UIApplication.shared.delegate as? AppDelegate
    
    static var standard: AppDelegate {
           return UIApplication.shared.delegate as! AppDelegate
       }

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        IQKeyboardManager.shared().isEnabled = true
        //UITabBar.appearance().tintColor = UIColor(red: 255/255.0, green: 255/255.0, blue: 255/255.0, alpha: 1.0)
        FirebaseApp.configure()
        GMSPlacesClient.provideAPIKey("AIzaSyBaON7U16VfvT1RGON4giNwsZqY5ezDD1E")  // Replace with your API key

        Messaging.messaging().delegate = self
        
        if #available(iOS 10.0, *) {
          // For iOS 10 display notification (sent via APNS)
          UNUserNotificationCenter.current().delegate = self
          let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
          UNUserNotificationCenter.current().requestAuthorization(
            options: authOptions,
            completionHandler: {_, _ in })
        } else {
          let settings: UIUserNotificationSettings =
          UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
          application.registerUserNotificationSettings(settings)
        }
        application.registerForRemoteNotifications()
        
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                if userData.data?.user?.id != nil {
                    let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                    let cont = storyBaord.instantiateViewController(withIdentifier: "TabBarContollerVC") as! TabBarContollerVC
                    let nav = UINavigationController(rootViewController: cont)
                    UIApplication.shared.windows.first?.rootViewController = nav
                }
                else
                {
                    let storyBaord = UIStoryboard(name: "Main", bundle: nil)
                    let cont = storyBaord.instantiateViewController(withIdentifier: "WelcomeVC") as! WelcomeVC
                    let nav = UINavigationController(rootViewController: cont)
                    UIApplication.shared.windows.first?.rootViewController = nav
        
                }
                
            }
        }
        
//        STPAPIClient.shared.publishableKey = "pk_test_51KSByWBQEL2fQtFgluhxNGT62YDCidRAV3EawrPwF5VJZiIx559G74TgccUvO1BKkIkX20nhWxlImWtfZC2BcypE00eXIGgdh5"
        STPAPIClient.shared.publishableKey = "pk_live_51KSByWBQEL2fQtFg8DA35SgxF7TNWVuRxRw7J1rYLQ55nRDetlabSfXEQTtn66DFQafEwQ1A1THyNwp7lFdc5cYQ00IdqqQVqt"
        
        return true
    }
    // MARK: UISceneSession Lifecycle
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }
    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }

    // MARK: - Core Data stack

    lazy var persistentContainer: NSPersistentContainer = {
        /*
         The persistent container for the application. This implementation
         creates and returns a container, having loaded the store for the
         application to it. This property is optional since there are legitimate
         error conditions that could cause the creation of the store to fail.
        */
        let container = NSPersistentContainer(name: "Nexter")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                 
                /*
                 Typical reasons for an error here include:
                 * The parent directory does not exist, cannot be created, or disallows writing.
                 * The persistent store is not accessible, due to permissions or data protection when the device is locked.
                 * The device is out of space.
                 * The store could not be migrated to the current model version.
                 Check the error message to determine what the actual problem was.
                 */
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()

    // MARK: - Core Data Saving support

    func saveContext () {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nserror = error as NSError
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }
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
     func setUp() {
        SVProgressHUD.setDefaultMaskType(.black)
        SVProgressHUD.setDefaultStyle(.custom)
        //SVProgressHUD.setSuccessImage(UIImage(named: "Checkmark")!)
        SVProgressHUD.setBackgroundColor(UIColor.black.withAlphaComponent(0.85))
        SVProgressHUD.setForegroundColor(UIColor.white)
         SVProgressHUD.setContainerView(self.window)
    }
    
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
          Messaging.messaging().apnsToken = deviceToken
//        if let refreshedToken = InstanceID.instanceID().token() {
//            print("InstanceID token: \(refreshedToken)")
//        }
    }
    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask
      {
          return self.restrictRotation
      }
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        print("Firebase registration token: \(String(describing: fcmToken))")
        if let getFCMToken = fcmToken
        {
        UserDefaults.standard.set("\(getFCMToken))", forKey: "fcm_token")
        }
      let dataDict: [String: String] = ["token": fcmToken ?? ""]
      NotificationCenter.default.post(
        name: Notification.Name("FCMToken"),
        object: nil,
        userInfo: dataDict
      )
      // TODO: If necessary send token to application server.
      // Note: This callback is fired at each app startup and whenever a new token is generated.
    }
}
