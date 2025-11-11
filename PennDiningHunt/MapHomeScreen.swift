//
//  MapHomeScreen.swift
//  PennDiningHunt
//
//  Created by Jason Fang on 11/2/25.
//
import SwiftUI
import MapKit

struct MapHomeScreen: View {
    @Environment(DiningHallViewModel.self) private var vm
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 39.9522, longitude: -75.1932),
            span: MKCoordinateSpan(latitudeDelta: 0.005, longitudeDelta: 0.005)
        )
    )

    var body: some View {
        NavigationStack {
            Map(position: $cameraPosition) {
        
                UserAnnotation()

                // Use the new Annotation syntax
                ForEach(Locations.all) { hall in
                    Annotation(hall.name, coordinate: hall.location.coordinate) {
                        NavigationLink(value: hall) {
                            VStack(spacing: 4) {
                                Image(systemName: vm.isCollected(hall) ? "checkmark.circle.fill" : "mappin.circle.fill")
                                    .foregroundStyle(vm.isCollected(hall) ? .green : .red)
                                    .font(.title)
                                Text(hall.name)
                                    .font(.caption2)
                                    .multilineTextAlignment(.center)
                                    .frame(width: 80)
                            }
                        }
                    }
                }
            }
            .mapControls {
                MapUserLocationButton() // shows a “locate me” icon
            }
            .navigationTitle("Penn Dining Map")
            .navigationDestination(for: DiningHall.self) { hall in
                DiningHallScreen(hall: hall)
            }
        }
    }
}
