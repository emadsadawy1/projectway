//
//  HomeView.swift
//  ProjectWayApp
//

import SwiftUI

struct HomeView: View {
    @Binding var selectedTab: Int
    @EnvironmentObject var vm: BookingViewModel
    @State private var showQuickBookingSheet = false
    @State private var selectedServiceForForm: Service? = nil

    let primaryColor = Color(red: 11/255, green: 77/255, blue: 245/255)
    let navyColor = Color(red: 28/255, green: 37/255, blue: 57/255)

    var body: some View {
        NavigationView {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // MARK: Hero Section
                    ZStack(alignment: .bottomLeading) {
                        LinearGradient(
                            gradient: Gradient(colors: [navyColor, primaryColor.opacity(0.85)]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: 220)
                        .cornerRadius(20)

                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Image(systemName: "building.2.crop.circle.fill")
                                    .font(.title)
                                    .foregroundColor(.white)
                                Text("شركة مسار المشاريع")
                                    .font(.system(size: 22, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                Spacer()
                                Button(action: {
                                    if let url = URL(string: "https://wa.me/966533975554") {
                                        UIApplication.shared.open(url)
                                    }
                                }) {
                                    HStack(spacing: 4) {
                                        Image(systemName: "message.fill")
                                        Text("واتساب")
                                    }
                                    .font(.caption.bold())
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(Color.green)
                                    .foregroundColor(.white)
                                    .cornerRadius(12)
                                }
                            }

                            Text("نُبدع في رسم ملامح الفخامة، ونصنع مساحات تعكس ذوقكم الرفيع بالرياض")
                                .font(.subheadline)
                                .foregroundColor(Color.white.opacity(0.9))
                                .fixedSize(horizontal: false, vertical: true)

                            HStack {
                                Button(action: {
                                    selectedServiceForForm = vm.services.first
                                    showQuickBookingSheet = true
                                }) {
                                    HStack {
                                        Image(systemName: "calendar.badge.plus")
                                        Text("احجز موعد معاينة الآن")
                                    }
                                    .font(.system(size: 15, weight: .bold))
                                    .foregroundColor(navyColor)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 10)
                                    .background(Color.white)
                                    .cornerRadius(12)
                                    .shadow(color: Color.black.opacity(0.15), radius: 5, x: 0, y: 3)
                                }

                                Button(action: {
                                    selectedTab = 1
                                }) {
                                    Text("استكشف خدماتنا")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 10)
                                        .background(Color.white.opacity(0.2))
                                        .cornerRadius(12)
                                }
                            }
                            .padding(.top, 6)
                        }
                        .padding(20)
                    }
                    .padding(.horizontal)

                    // MARK: Quick Stats Banner
                    HStack(spacing: 12) {
                        StatCard(title: "+150", subtitle: "مشروع منفذ")
                        StatCard(title: "100%", subtitle: "مطابقة لكود البناء")
                        StatCard(title: "الرياض", subtitle: "تغطية كاملة")
                    }
                    .padding(.horizontal)

                    // MARK: Featured Services Horizontal Carousel
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("خدماتنا الرئيسية")
                                .font(.title3.bold())
                                .foregroundColor(navyColor)
                            Spacer()
                            Button("عرض الكل") {
                                selectedTab = 1
                            }
                            .font(.subheadline.bold())
                            .foregroundColor(primaryColor)
                        }
                        .padding(.horizontal)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(vm.services) { service in
                                    ServiceCardCompact(service: service) {
                                        selectedServiceForForm = service
                                        showQuickBookingSheet = true
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }

                    // MARK: Latest Projects
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("أبرز أعمالنا بالرياض")
                                .font(.title3.bold())
                                .foregroundColor(navyColor)
                            Spacer()
                            Button("عرض معرض الأعمال") {
                                selectedTab = 3
                            }
                            .font(.subheadline.bold())
                            .foregroundColor(primaryColor)
                        }
                        .padding(.horizontal)

                        ForEach(vm.projects.prefix(2)) { proj in
                            ProjectRowCard(project: proj)
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("مسار المشاريع")
            .sheet(isPresented: $showQuickBookingSheet) {
                if let service = selectedServiceForForm {
                    BookingFormView(service: service)
                        .environmentObject(vm)
                }
            }
        }
    }
}

struct StatCard: View {
    let title: String
    let subtitle: String

    var body: some View {
        VStack(spacing: 4) {
            Text(title)
                .font(.headline.bold())
                .foregroundColor(Color(red: 11/255, green: 77/255, blue: 245/255))
            Text(subtitle)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Color(UIColor.systemGray6))
        .cornerRadius(12)
    }
}

struct ServiceCardCompact: View {
    let service: Service
    let onBookAction: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: service.iconName)
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(10)
                    .background(Color(red: 11/255, green: 77/255, blue: 245/255))
                    .clipShape(Circle())
                Spacer()
            }

            Text(service.title)
                .font(.headline)
                .foregroundColor(Color(red: 28/255, green: 37/255, blue: 57/255))
                .lineLimit(2)

            Text(service.subtitle)
                .font(.caption)
                .foregroundColor(.gray)
                .lineLimit(2)

            Spacer()

            Button(action: onBookAction) {
                HStack {
                    Text("حجز موعد")
                    Image(systemName: "chevron.left")
                }
                .font(.caption.bold())
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(Color(red: 28/255, green: 37/255, blue: 57/255))
                .cornerRadius(8)
            }
        }
        .padding(14)
        .frame(width: 220, height: 220)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
    }
}

struct ProjectRowCard: View {
    let project: ProjectItem

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: "building.2.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)
                .padding()
                .background(Color(red: 11/255, green: 77/255, blue: 245/255).opacity(0.1))
                .foregroundColor(Color(red: 11/255, green: 77/255, blue: 245/255))
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 6) {
                Text(project.title)
                    .font(.headline)
                    .foregroundColor(Color(red: 28/255, green: 37/255, blue: 57/255))
                
                HStack {
                    Label(project.category, systemImage: "tag.fill")
                    Spacer()
                    Label(project.location, systemImage: "mappin.and.ellipse")
                }
                .font(.caption)
                .foregroundColor(.gray)
            }
        }
        .padding(12)
        .background(Color.white)
        .cornerRadius(14)
        .shadow(color: Color.black.opacity(0.04), radius: 5, x: 0, y: 2)
    }
}
