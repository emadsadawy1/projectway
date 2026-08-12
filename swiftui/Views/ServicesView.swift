//
//  ServicesView.swift
//  ProjectWayApp
//

import SwiftUI

struct ServicesView: View {
    @EnvironmentObject var vm: BookingViewModel
    @State private var selectedServiceForBooking: Service? = nil

    var body: some View {
        NavigationView {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(vm.services) { service in
                        ServiceCardFull(service: service) {
                            selectedServiceForBooking = service
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("خدمات مسار المشاريع")
            .sheet(item: $selectedServiceForBooking) { service in
                BookingFormView(service: service)
                    .environmentObject(vm)
            }
        }
    }
}

struct ServiceCardFull: View {
    let service: Service
    let onSelectBooking: () -> Void

    let primaryColor = Color(red: 11/255, green: 77/255, blue: 245/255)
    let navyColor = Color(red: 28/255, green: 37/255, blue: 57/255)

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 14) {
                Image(systemName: service.iconName)
                    .font(.title)
                    .foregroundColor(primaryColor)
                    .padding(14)
                    .background(primaryColor.opacity(0.12))
                    .cornerRadius(14)

                VStack(alignment: .leading, spacing: 4) {
                    Text(service.title)
                        .font(.title3.bold())
                        .foregroundColor(navyColor)

                    Text(service.subtitle)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
            }

            Text(service.description)
                .font(.body)
                .foregroundColor(Color.primary.opacity(0.8))
                .lineSpacing(4)

            VStack(alignment: .leading, spacing: 6) {
                Text("مميزات الخدمة:")
                    .font(.footnote.bold())
                    .foregroundColor(navyColor)

                ForEach(service.features, id: \.self) { feature in
                    HStack(spacing: 6) {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundColor(primaryColor)
                            .font(.caption)
                        Text(feature)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .padding(10)
            .background(Color(UIColor.systemGray6))
            .cornerRadius(10)

            HStack {
                Label("مدة التقدير: \(service.estimatedTime)", systemImage: "clock.fill")
                    .font(.caption)
                    .foregroundColor(.gray)

                Spacer()

                Button(action: onSelectBooking) {
                    HStack {
                        Image(systemName: "calendar.badge.plus")
                        Text("حجز موعد استشارة")
                    }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(primaryColor)
                    .cornerRadius(10)
                }
            }
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(18)
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 3)
    }
}
