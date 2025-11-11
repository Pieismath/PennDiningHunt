//
//  PennDiningHuntApp.swift
//  PennDiningHunt
//
//  Created by Jason Fang on 11/2/25.
//
import SwiftUI

@main
struct PennDiningHuntApp: App {
    @State private var vm = DiningHallViewModel()

    var body: some Scene {
        WindowGroup {
            MapHomeScreen()
                .environment(vm)
                .sheet(isPresented: $vm.showingPermissionSheet) {
                    VStack(spacing: 25) {
                        Text("We use your location to check how close you are to each dining hall!")
                            .multilineTextAlignment(.center)
                            .font(.headline)
                            .padding()

                        Button("Continue") {
                            vm.showingPermissionSheet = false
                            vm.requestLocationPermission()
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.blue)
                    }
                    .presentationDetents([.fraction(0.35)])
                }
        }
    }
}
