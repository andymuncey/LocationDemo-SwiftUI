import CoreLocation
import Combine

final class LocationManager : NSObject, CLLocationManagerDelegate, ObservableObject {
    
    private let manager = CLLocationManager()
    
    @Published var location: CLLocation?
    @Published var heading: CLHeading?
    @Published private(set) var isUpdating = false
    
    override init(){
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBestForNavigation
        manager.requestWhenInUseAuthorization()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        location = locations.first
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateHeading newHeading: CLHeading) {
        heading = newHeading
    }
    
    func start(){
        manager.startUpdatingLocation()
        manager.startUpdatingHeading()
        isUpdating = true
    }
    
    func stop(){
        manager.stopUpdatingLocation()
        manager.stopUpdatingHeading()
        isUpdating = false
    }
    
}


