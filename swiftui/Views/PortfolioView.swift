//
//  PortfolioView.swift
//  ProjectWayApp
//

import SwiftUI

struct PortfolioView: View {
    @EnvironmentObject var vm: BookingViewModel
    @State private var selectedCategory = "الكل"

    let categories = ["الكل", "تأثيث مكتبي", "تصميم داخلي", "تشطيبات", "أنظمة سلامة"]

    let primaryColor = Color(red: 11/255, green: 77/255, blue: 245/255)
    let navyColor = Color(red: 28/255, green: 37/255, blue: 57/255)

    var filteredProjects: [ProjectItem] {
        if selectedCategory == "الكل" {
            return vm.projects
        } else {
            return vm.projects.filter { $0.category == selectedCategory }
        }
    }

    var body: some View {
        NavigationView {
            VStack {
                // Category Filter Bar
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(categories, id: \.self) { cat in
                            Button(action: {
                                selectedCategory = cat
                            }) {
                                Text(cat)
                                    .font(.subheadline.bold())
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(selectedCategory == cat ? primaryColor : Color(UIColor.systemGray6))
                                    .foregroundColor(selectedCategory == cat ? .white : navyColor)
                                    .cornerRadius(20)
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                }

                // Projects List
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(filteredProjects) { project in
                            ProjectCardDetailed(project: project)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("معرض المشاريع المنفذة")
        }
    }
}

struct ProjectCardDetailed: View {
    let project: ProjectItem

    let primaryColor = Color(red: 11/255, green: 77/255, blue: 245/255)
    let navyColor = Color(red: 28/255, green: 37/255, blue: 57/255)

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: 14)
                    .fill(navyColor)
                    .frame(height: 180)
                    .overlay(
                        VStack {
                            Image(systemName: "building.2.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80, height: 80)
                                .foregroundColor(.white.opacity(0.8))
                            Text(project.title)
                                .font(.headline)
                                .foregroundColor(.white)
                        }
                    )

                Text(project.category)
                    .font(.caption.bold())
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(primaryColor)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                    .padding(12)
            }

            Text(project.title)
                .font(.title3.bold())
                .foregroundColor(navyColor)

            HStack {
                Label(project.location, systemImage: "mappin.and.ellipse")
                Spacer()
                Label("سنة التنفيذ: \(project.completionYear)", systemImage: "calendar")
            }
            .font(.caption)
            .foregroundColor(.gray)

            Text(project.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(3)
        }
        .padding(14)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.06), radius: 6, x: 0, y: 3)
    }
}
