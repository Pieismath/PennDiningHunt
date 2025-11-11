//
//  DiningHall.swift
//  PennDiningHunt
//
//  Created by Jason Fang on 11/2/25.
//
import Foundation
import CoreLocation

struct DiningHall: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let location: CLLocation
}
