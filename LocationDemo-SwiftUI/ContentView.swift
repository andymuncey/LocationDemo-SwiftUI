
import SwiftUI
import CoreLocation

struct ContentView: View {
    
    @StateObject var locationManager = LocationManager() //LocationUpdateManager()
    @State var updatingLocation = false
    @State var updatingCourse = false
    
    var body: some View {
        VStack {
            Button(locationManager.isUpdating ?
                   "Stop monitoring location" : "Start monitoring location"){
                if locationManager.isUpdating {
                    locationManager.stop()
                } else {
                   // Task { await locationManager.start() } //for LocationUpdateManager
                     locationManager.start() //for LocationManager
                }
            }
            
            if let location = locationManager.location{
                VStack{
                    Text("Latitude: \(location.coordinate.latitude)")
                    Text("Longitude: \(location.coordinate.longitude)")
                    Text(String(format: "Altitude: %.0fm", location.altitude))
                    Text(String(format: "Course: %.0fº", location.course))
                    Text(String(format: "Speed: %.1fm/s", location.speed))
                    Text(String(format: "Distance from UoC: %.1f miles", location.distance(from: CLLocation(latitude: 53.2, longitude: -2.9))/1609))
                }
            } else {
                Text("Location unavailable")
            }
            if let heading = locationManager.heading {
                HStack{
                    Text("Course")
                    Text(String(format: "%.2fº", heading.trueHeading))
                }
            } else {
                Text("Heading unavailable")
            }
        }.padding()
    }
}

#Preview {
    ContentView()
}
