//
//  CommuniyMapVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 15/01/23.
//

import UIKit
import MapKit
import CoreLocation

class CommuniyMapVC: UIViewController,CLLocationManagerDelegate {
    
    @IBOutlet weak var viewList: UIView!
    @IBOutlet weak var mapView: MKMapView!
    var locationManager:CLLocationManager!
    var currentLocationStr = ""
    var getUserCompaignDetail:[UserCompaignDetail]?
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.navigationBar.isHidden = true
    }
    private func presentModal() {
        let detailViewController = BottomSheetVC()
        detailViewController.getCompaignDetail = self.getUserCompaignDetail
        let nav = UINavigationController(rootViewController: detailViewController)
        nav.modalPresentationStyle = .pageSheet
        if let sheet = nav.sheetPresentationController {
            sheet.detents = [.medium(), .large()]
        }
        present(nav, animated: true, completion: nil)
    }
    
    override func viewWillLayoutSubviews() {
        viewList.layer.cornerRadius = viewList.layer.frame.height / 2
        viewList.clipsToBounds = true
    }
    
    @IBAction func backAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func btnShowList(_ sender: Any) {
        
        self.presentModal()
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        determineCurrentLocation()
    }
    //MARK:- CLLocationManagerDelegate Methods
func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Error - locationManager: \(error.localizedDescription)")
    }
//MARK:- Intance Methods

func determineCurrentLocation() {
    locationManager = CLLocationManager()
    locationManager.delegate = self
    locationManager.desiredAccuracy = kCLLocationAccuracyBest
    locationManager.requestAlwaysAuthorization()
    DispatchQueue.main.async {
        if CLLocationManager.locationServicesEnabled() {
            self.locationManager.startUpdatingLocation()
        }
    
        if let savedPerson = UserDefaults.standard.object(forKey: "save_On_Login_Register") as? Data {
            let decoder = JSONDecoder()
            if let userData = try? decoder.decode(Login.self, from: savedPerson) {
                self.getNearByMethod(para:[:] , token: userData.data?.token, lat: "\(self.locationManager.location?.coordinate.latitude ?? 30.7333)", long: "\(self.locationManager.location?.coordinate.longitude ?? 76.7794)")

            }
        }
    }
}
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        let mUserLocation:CLLocation = locations[0] as CLLocation
        
        print("user latitude = \(mUserLocation.coordinate.latitude)")
           print("user longitude = \(mUserLocation.coordinate.longitude)")

        let center = CLLocationCoordinate2D(latitude: mUserLocation.coordinate.latitude, longitude: mUserLocation.coordinate.longitude)
        let mRegion = MKCoordinateRegion(center: center, span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01))
        mapView.setRegion(mRegion, animated: true)
        // Get user's Current Location and Drop a pin
       let mkAnnotation: MKPointAnnotation = MKPointAnnotation()
        mkAnnotation.coordinate = CLLocationCoordinate2DMake(mUserLocation.coordinate.latitude, mUserLocation.coordinate.longitude)
        mkAnnotation.title = self.setUsersClosestLocation(mLattitude: mUserLocation.coordinate.latitude, mLongitude: mUserLocation.coordinate.longitude)
        mapView.addAnnotation(mkAnnotation)
    }
    //MARK:- Intance Methods
    func setUsersClosestLocation(mLattitude: CLLocationDegrees, mLongitude: CLLocationDegrees) -> String {
        let geoCoder = CLGeocoder()
        let location = CLLocation(latitude: mLattitude, longitude: mLongitude)
        geoCoder.reverseGeocodeLocation(location) {
            (placemarks, error) -> Void in
            if let mPlacemark = placemarks{
                if let dict = mPlacemark[0].addressDictionary as? [String: Any]{
                    if let Name = dict["Name"] as? String{
                        if let City = dict["City"] as? String{
                            self.currentLocationStr = Name + ", " + City

                        }
                    }
                }
            }
        }
        return currentLocationStr
    }
    func getNearByMethod(para:[String:Any], token:String?, lat:String?, long:String?)
    {
        APIManager.shared.getNearByCommunityAPIMethod(parameters: para, ApiUrl: API.BASE_URL + (API.nearbycommunity) + (lat ?? "") + ("/") + (long ?? ""), token: token,isloadMore: false) { respone in
            let getResponse = respone as? NearBy
            if getResponse?.success == true
            {
                DispatchQueue.main.async {
                    self.getUserCompaignDetail = getResponse?.userCompaigns
                    self.presentModal()
                    
                }
            }
        }
    }
}
