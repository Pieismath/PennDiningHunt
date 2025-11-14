# PennDiningHunt

PennDiningHunt is a SwiftUI app that helps Penn students find nearby dining halls using location data and device motion.  
The app lets users view each dining hall, check their distance from it, and refresh that distance in real time.

## Features
- List of Penn dining halls with names and coordinates  
- A detail screen showing the selected dining hall  
- Real-time distance checking using CoreLocation  
- Optional motion-based updates using CoreMotion  
- Clean SwiftUI architecture with a simple view model

## Tech Stack
- SwiftUI  
- CoreLocation  
- CoreMotion  
- MVVM structure  
- Xcode 15+

## Project Structure
- **Models** – DiningHall model with coordinates and identifiers  
- **ViewModel** – Handles distance calculations and location updates  
- **Views** – Dining hall list screen and detail screen  
- **Utilities** – Motion manager and location helpers

## Requirements
- iOS device or simulator running iOS 17+  
- Location permission enabled for accurate distance readings  
