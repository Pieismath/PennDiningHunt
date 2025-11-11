//
//  DiningHallScreen.swift
//  PennDiningHunt
//
//  Created by Jason Fang on 11/2/25.
//
import SwiftUI
import CoreMotion
import CoreLocation

struct DiningHallScreen: View {
    @Environment(DiningHallViewModel.self) private var vm
    let hall: DiningHall

    @State private var status: String = "Checking..."
    @State private var motionManager = CMMotionManager()

    var body: some View {
        VStack(spacing: 20) {
            Text(hall.name)
                .font(.largeTitle)
                .padding(.top)

            Text(status)
                .foregroundStyle(.secondary)

            Button("Recheck Distance") {
                checkDistance()
            }
            .buttonStyle(.borderedProminent)

            // 🔹 Add this fallback button for the simulator
            Button("Force Collect (Simulator)") {
                attemptCollect()
            }
            .buttonStyle(.bordered)
            .tint(.orange)
        }
        .onAppear {
            vm.requestLocationPermission()
            // Give location a moment to update before checking
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                checkDistance()
            }
            setupMotion()
        }
    }

    // MARK: - Location Checking
    func checkDistance() {
        guard let userLoc = vm.userLocation else {
            status = "Unable to get location."
            return
        }
        let distance = userLoc.distance(from: hall.location)
        if distance <= 50 {
            status = "You're within 50m! Shake to collect."
        } else {
            status = "Too far (\(Int(distance))m away)."
        }
    }

    // MARK: - Motion Setup
    func setupMotion() {
        guard motionManager.isAccelerometerAvailable else { return }
        motionManager.accelerometerUpdateInterval = 0.1
        motionManager.startAccelerometerUpdates(to: .main) { data, _ in
            guard let a = data?.acceleration else { return }
            let mag = sqrt(a.x*a.x + a.y*a.y + a.z*a.z)
            if mag > 2.2 {
                attemptCollect()
            }
        }
    }

    // MARK: - Collection Logic
    func attemptCollect() {
        guard let userLoc = vm.userLocation else { return }
        if userLoc.distance(from: hall.location) <= 50 {
            vm.collect(hall)
            status = "✅ Collected \(hall.name)!"
        } else {
            status = "❌ Too far to collect!"
        }
    }
}
