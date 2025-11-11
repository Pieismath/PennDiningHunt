//
//  HomeScreen.swift
//  PennDiningHunt
//
//  Created by Jason Fang on 11/2/25.
//
import SwiftUI

struct HomeScreen: View {
    @Environment(DiningHallViewModel.self) private var vm

    var body: some View {
        NavigationStack {
            List(Locations.all) { hall in
                NavigationLink(value: hall) {
                    HStack {
                        Text(hall.name)
                        Spacer()
                        if vm.isCollected(hall) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.green)
                        }
                    }
                }
            }
            .navigationTitle("Penn Dining Hunt")
            .navigationDestination(for: DiningHall.self) { hall in
                DiningHallScreen(hall: hall)
            }
        }
    }
}
