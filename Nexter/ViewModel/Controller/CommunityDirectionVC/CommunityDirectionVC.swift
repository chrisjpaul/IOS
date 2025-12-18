//
//  CommunityDirectionVC.swift
//  Nexter
//
//  Created by Shailendra Yadav on 15/01/23.
//

import UIKit
import MapKit

class CommunityDirectionVC: UIViewController,MKMapViewDelegate {
    @IBOutlet weak var img: UIImageView!
    
    @IBOutlet weak var detailLbl: UILabel!
    @IBOutlet weak var streetLbl: UILabel!
    @IBOutlet weak var mapView: MKMapView!
    @IBOutlet weak var titleLbl: UILabel!
    var getUserCampaign:UserCompaignDetail?
    var locationManager:CLLocationManager!
    var currentLocationStr = ""
    var annotationView = MKAnnotationView()
    var getLat = Double()
    var getLong = Double()


    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        self.titleLbl.text = getUserCampaign?.title
        self.detailLbl.text = getUserCampaign?.description
        self.streetLbl.text = getUserCampaign?.address
        mapView.delegate = self
        guard let getLat = Double(getUserCampaign?.lat ?? "0.0") else { return  }
        guard let getLong = Double(getUserCampaign?.long ?? "0.0") else { return  }
        let annotation = MyAnnotationD(title: getUserCampaign?.title ?? "", subtitle: "", coordinate: CLLocationCoordinate2D(latitude: getLat, longitude: getLong))
        annotation.image = UIImage.init(named: "pin")
        self.mapView.addAnnotation(annotation)

        guard let getLat = Double(getUserCampaign?.lat ?? "0.0") else { return  }
        guard let getLong = Double(getUserCampaign?.long ?? "0.0") else { return  }
        let myLocation = CLLocationCoordinate2D(latitude: getLat, longitude: getLong)
        let region = MKCoordinateRegion( center: myLocation, latitudinalMeters: CLLocationDistance(exactly: 5000)!, longitudinalMeters: CLLocationDistance(exactly: 5000)!)
        mapView.setRegion(mapView.regionThatFits(region), animated: true)
    }
    
    override func viewWillAppear(_ animated: Bool) {
         super.viewWillAppear(animated)
    
      }
    override func viewDidAppear(_ animated: Bool) {
        determineCurrentLocation()
    }
    @IBAction func backAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    @IBAction func getDirectionAction(_ sender: Any) {
        guard let getLat = Double(getUserCampaign?.lat ?? "0.0") else { return  }
        guard let getLong = Double(getUserCampaign?.long ?? "0.0") else { return  }
        let source = MKMapItem(placemark: MKPlacemark(coordinate: CLLocationCoordinate2D(latitude:  self.getLat, longitude: self.getLong)))
        source.name = currentLocationStr
        let destination = MKMapItem(placemark: MKPlacemark(coordinate: CLLocationCoordinate2D(latitude: getLat, longitude: getLong)))
        destination.name = getUserCampaign?.title
                
        MKMapItem.openMaps(
          with: [source, destination],
          launchOptions: [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeDriving]
        )
    }
    func determineCurrentLocation() {
        locationManager = CLLocationManager()
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.requestAlwaysAuthorization()
        DispatchQueue.main.async {
//            AppDelegate().sharedDelegate?.showProgress(message: "Loading")
            if CLLocationManager.locationServicesEnabled() {
                self.locationManager.startUpdatingLocation()
            }
            self.getLat = self.locationManager?.location?.coordinate.latitude ?? 0.0
            self.getLong = self.locationManager?.location?.coordinate.longitude ?? 0.0

        }
    }
    func updateMapForCoordinate(coordinate: CLLocationCoordinate2D) {
        let center = coordinate;
        mapView.setCenter(center, animated: true)
    }
    @IBAction func closeAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        if let annotation = annotation as? MyAnnotationD {
            let identifier = "identifier"
            annotationView = MKAnnotationView(annotation: annotation, reuseIdentifier: identifier)
            annotationView.image = annotation.image //add this
            annotationView.canShowCallout = true
            annotationView.calloutOffset = CGPoint(x: -5, y: 5)
            annotationView.rightCalloutAccessoryView = UIButton(type: .detailDisclosure) as UIView
            return annotationView
        }
        return nil
    }
}
extension CommunityDirectionVC:CLLocationManagerDelegate{
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
            print("Error - locationManager: \(error.localizedDescription)")
    }
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        let mUserLocation:CLLocation = locations[0] as CLLocation
        currentLocationStr = self.setUsersClosestLocation(mLattitude: mUserLocation.coordinate.latitude, mLongitude: mUserLocation.coordinate.longitude)
//        mapView.addAnnotation(mkAnnotation)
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
                            AppDelegate().sharedDelegate?.hideProgress()
                            self.currentLocationStr = Name + ", " + City
                        }
                    }
                }
            }
        }
        return currentLocationStr
    }
}
extension MKMapItem {
  convenience init(coordinate: CLLocationCoordinate2D, name: String) {
    self.init(placemark: .init(coordinate: coordinate))
    self.name = name
  }
}
