//
//  ProjectWayApp.swift
//  ProjectWayApp - شركة مسار المشاريع
//
//  Created for Project Way Co iOS Application
//

import SwiftUI

@main
struct ProjectWayApp: App {
    @StateObject private var bookingViewModel = BookingViewModel()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(bookingViewModel)
                .environment(\.layoutDirection, .rightToLeft)
                .preferredColorScheme(.light)
        }
    }
}
