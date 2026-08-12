//
//  ContactView.swift
//  ProjectWayApp
//

import SwiftUI

struct ContactView: View {
    let primaryColor = Color(red: 11/255, green: 77/255, blue: 245/255)
    let navyColor = Color(red: 28/255, green: 37/255, blue: 57/255)

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    
                    // Header Logo Card
                    VStack(spacing: 12) {
                        Image(systemName: "building.2.crop.circle.fill")
                            .font(.system(size: 60))
                            .foregroundColor(primaryColor)

                        Text("شركة مسار المشاريع")
                            .font(.title.bold())
                            .foregroundColor(navyColor)

                        Text("لخدمات المقاولات العامة والتصميم والتأثيث المكتبي بالرياض")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 20)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .cornerRadius(18)
                    .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 3)
                    .padding(.horizontal)

                    // Contact Info Cards
                    VStack(spacing: 12) {
                        ContactButtonRow(
                            icon: "phone.fill",
                            title: "الاتصال الهاتفي المباشر",
                            value: "0533975554 / +966533975554",
                            buttonTitle: "اتصل الآن",
                            color: primaryColor
                        ) {
                            if let url = URL(string: "tel://0533975554") {
                                UIApplication.shared.open(url)
                            }
                        }

                        ContactButtonRow(
                            icon: "message.fill",
                            title: "محادثة الواتساب المباشرة",
                            value: "خدمة العملاء والاستفسارات السريعة",
                            buttonTitle: "محادثة واتساب",
                            color: Color.green
                        ) {
                            if let url = URL(string: "https://wa.me/966533975554") {
                                UIApplication.shared.open(url)
                            }
                        }

                        ContactButtonRow(
                            icon: "envelope.fill",
                            title: "البريد الإلكتروني",
                            value: "info@projectwayco.com",
                            buttonTitle: "إرسال بريد",
                            color: navyColor
                        ) {
                            if let url = URL(string: "mailto:info@projectwayco.com") {
                                UIApplication.shared.open(url)
                            }
                        }

                        ContactButtonRow(
                            icon: "map.fill",
                            title: "المقر الرئيسي في الرياض",
                            value: "طريق عمر بن عبد العزيز الفرعي، حي الزهراء، الرياض 12812",
                            buttonTitle: "فتح الخريطة",
                            color: Color.orange
                        ) {
                            if let url = URL(string: "https://maps.app.goo.gl/uiA1dgB39g61mruG9") {
                                UIApplication.shared.open(url)
                            }
                        }
                    }
                    .padding(.horizontal)

                    // Working Hours
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Image(systemName: "clock.fill")
                                .foregroundColor(primaryColor)
                            Text("أوقات العمل الرسمية:")
                                .font(.headline.bold())
                                .foregroundColor(navyColor)
                        }

                        Text("• الأحد - الخميس: 08:00 صباحاً - 05:00 مساءً")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        Text("• الجمعة والسبت: عطلة أسبوعية (استقبال المواعيد عبر التطبيق متوفر 24/7)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(UIColor.systemGray6))
                    .cornerRadius(14)
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
                .padding(.top)
            }
            .navigationTitle("تواصل معنا")
        }
    }
}

struct ContactButtonRow: View {
    let icon: String
    let title: String
    let value: String
    let buttonTitle: String
    let color: Color
    let action: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
                .padding(12)
                .background(color.opacity(0.12))
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(Color(red: 28/255, green: 37/255, blue: 57/255))
                Text(value)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            Button(action: action) {
                Text(buttonTitle)
                    .font(.caption.bold())
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(color)
                    .cornerRadius(8)
            }
        }
        .padding(12)
        .background(Color.white)
        .cornerRadius(14)
        .shadow(color: Color.black.opacity(0.04), radius: 5, x: 0, y: 2)
    }
}
