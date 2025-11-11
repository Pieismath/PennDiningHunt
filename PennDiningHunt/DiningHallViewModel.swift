//
//  DiningHallViewModel.swift
//  PennDiningHunt
//
//  Created by Jason Fang on 11/2/25.
//
import SwiftUI
import CoreLocation

@Observable
class DiningHallViewModel: NSObject, CLLocationManagerDelegate {
    // MARK: - State
    var collected: Set<String> = []
    var userLocation: CLLocation?
    var showingPermissionSheet = true  // for the permission priming sheet
    private let manager = CLLocationManager()

    // MARK: - Init
    override init() {
        super.init()
        manager.delegate = self
    }

    // MARK: - Location Permission
    func requestLocationPermission() {
        manager.requestWhenInUseAuthorization()
        manager.startUpdatingLocation()
    }

    // MARK: - CLLocationManagerDelegate
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        userLocation = locations.last
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Location error:", error.localizedDescription)
    }

    // MARK: - Collection
    func isCollected(_ hall: DiningHall) -> Bool { collected.contains(hall.name) }
    func collect(_ hall: DiningHall) { collected.insert(hall.name) }
}
