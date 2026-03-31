import Combine
import CoreLocation

final class LocationUpdateManager : ObservableObject {
    
    @Published var location: CLLocation?
    @Published var heading: CLHeading? //note no heading support, only here for View compatability
    @Published private(set) var isUpdating = false

    func start() async {
        isUpdating = true
        
        let updates: CLLocationUpdate.Updates = CLLocationUpdate.liveUpdates() //is AsyncSequence
        
        do {
            for try await update in updates {
                location = update.location
                if (!isUpdating) {
                    break
                }
            }
        } catch {
            isUpdating = false
        }
    }
    
    func stop() {
        isUpdating = false
    }

}

