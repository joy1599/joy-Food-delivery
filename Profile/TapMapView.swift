import SwiftUI
import MapKit
import CoreLocation
import Contacts

struct TapMapView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var selectedAddressData: String 
    @State private var selectedAddress = "Tap on map to get location"
    @State private var selectedCoord: CLLocationCoordinate2D? = nil

    @State private var cameraPosition: MapCameraPosition = .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 13.052192, longitude:
    80.212051),
                span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
            )
        )
    

    private let geocoder = CLGeocoder()

    var body: some View {
        VStack {
            MapReader { proxy in
                Map(position: $cameraPosition) {
                    if let coord = selectedCoord {
                        Annotation("Pin", coordinate: coord) {
                            Circle().fill(Color.red).frame(width: 12, height: 12)
                        }
                    }
                }
                .onTapGesture { point in
                    if let coord = proxy.convert(point, from: .local) {
                        selectedCoord = coord
                        reverseGeocode(coord)
                    }
                }
            }
            VStack(spacing: 16) {
                Text(selectedAddress)
                    .font(.headline)
                    .padding()
                Button {
                    if let coord = selectedCoord {
                        reverseGeocode(coord)
                        selectedAddressData = selectedAddress 
                        dismiss()
                    } else {
                        selectedAddress = "Please select a location first"
                    }
                } label: {
                    Text("Set Address Here")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(selectedCoord == nil ? Color.gray : Color.orange)
                        .cornerRadius(12)
                        .padding(.horizontal)
                }
                .disabled(selectedCoord == nil)

            }
//            Text(selectedAddress)
//                .font(.headline)
//                .padding()
        }
    }

    func reverseGeocode(_ coord: CLLocationCoordinate2D) {
        let location = CLLocation(latitude: coord.latitude, longitude: coord.longitude)
        geocoder.reverseGeocodeLocation(location) { placemarks, error in
            if let place = placemarks?.first {
                selectedAddress = [
                    place.name,
                    place.subLocality,
                    place.locality,
                    place.administrativeArea,
                    place.country
                ]
                .compactMap { $0 }
                .joined(separator: ", ")
                selectedAddressData = selectedAddress
            } else {
                selectedAddress = "No address found"
                selectedAddressData = selectedAddress

            }
        }
    }
}

//#Preview {
//    TapMapView(selected)
//}
