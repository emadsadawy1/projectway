//
//  MainTabView.swift
//  ProjectWayApp
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    @EnvironmentObject var vm: BookingViewModel

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(selectedTab: $selectedTab)
                .tabItem {
                    Label("الرئيسية", systemImage: "house.fill")
                }
                .tag(0)

            ServicesView()
                .tabItem {
                    Label("خدماتنا", systemImage: "square.grid.2x2.fill")
                }
                .tag(1)

            MyBookingsView()
                .tabItem {
                    Label("حجوزاتي", systemImage: "calendar.badge.clock")
                }
                .badge(vm.myBookings.filter { $0.status == .pending || $0.status == .confirmed }.count)
                .tag(2)

            PortfolioView()
                .tabItem {
                    Label("مشاريعنا", systemImage: "photo.stack.fill")
                }
                .tag(3)

            ContactView()
                .tabItem {
                    Label("تواصل معنا", systemImage: "phone.bubble.left.fill")
                }
                .tag(4)
        }
        .accentColor(Color(red: 11/255, green: 77/255, blue: 245/255)) // Royal Blue #0B4DF5
    }
}

struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
            .environmentObject(BookingViewModel())
            .environment(\.layoutDirection, .rightToLeft)
    }
}
