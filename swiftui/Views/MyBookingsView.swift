//
//  MyBookingsView.swift
//  ProjectWayApp
//

import SwiftUI

struct MyBookingsView: View {
    @EnvironmentObject var vm: BookingViewModel
    @State private var selectedBookingForTicket: Booking? = nil

    let primaryColor = Color(red: 11/255, green: 77/255, blue: 245/255)
    let navyColor = Color(red: 28/255, green: 37/255, blue: 57/255)

    var body: some View {
        NavigationView {
            VStack {
                if vm.myBookings.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "calendar.badge.exclamationmark")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)

                        Text("لا يوجد لديك مواعيد محجوزة حالياً")
                            .font(.headline)
                            .foregroundColor(navyColor)

                        Text("يمكنك التوجه لصفحة خدماتنا لاختيار الخدمة والتاريخ المناسبين")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 30)
                    }
                    .padding()
                } else {
                    List {
                        ForEach(vm.myBookings) { booking in
                            BookingRowCard(booking: booking)
                                .contentShape(Rectangle())
                                .onTapGesture {
                                    selectedBookingForTicket = booking
                                }
                        }
                    }
                    .listStyle(PlainListStyle())
                }
            }
            .navigationTitle("حجوزاتي ومواعيدي")
            .sheet(item: $selectedBookingForTicket) { booking in
                BookingTicketView(booking: booking)
            }
        }
    }
}

struct BookingRowCard: View {
    let booking: Booking

    var statusColor: Color {
        switch booking.status {
        case .pending: return .orange
        case .confirmed: return .blue
        case .inspecting: return .purple
        case .completed: return .green
        case .cancelled: return .red
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(booking.referenceNumber)
                    .font(.caption.bold())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color(UIColor.systemGray5))
                    .cornerRadius(6)

                Spacer()

                Text(booking.status.rawValue)
                    .font(.caption.bold())
                    .foregroundColor(statusColor)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(statusColor.opacity(0.12))
                    .cornerRadius(12)
            }

            Text(booking.serviceTitle)
                .font(.headline)
                .foregroundColor(Color(red: 28/255, green: 37/255, blue: 57/255))

            HStack {
                Label(booking.formattedDate, systemImage: "calendar")
                Spacer()
                Label(booking.preferredTimeSlot, systemImage: "clock")
            }
            .font(.caption)
            .foregroundColor(.gray)

            HStack {
                Label(booking.cityDistrict, systemImage: "mappin")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Spacer()
                Text("تذكرة التفاصيل >")
                    .font(.caption.bold())
                    .foregroundColor(Color(red: 11/255, green: 77/255, blue: 245/255))
            }
        }
        .padding(14)
        .background(Color.white)
        .cornerRadius(14)
        .shadow(color: Color.black.opacity(0.04), radius: 4, x: 0, y: 2)
        .padding(.vertical, 4)
    }
}

struct BookingTicketView: View {
    let booking: Booking
    @Environment(\.dismiss) private var dismiss

    let primaryColor = Color(red: 11/255, green: 77/255, blue: 245/255)
    let navyColor = Color(red: 28/255, green: 37/255, blue: 57/255)

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Ticket Card Header
                    VStack(spacing: 12) {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 50))
                            .foregroundColor(primaryColor)

                        Text("تذكرة حجز الموعد والمعاينة")
                            .font(.title2.bold())
                            .foregroundColor(navyColor)

                        Text("رقم المرجعية: \(booking.referenceNumber)")
                            .font(.headline)
                            .foregroundColor(.gray)
                    }
                    .padding(.top)

                    // Ticket Details
                    VStack(alignment: .leading, spacing: 14) {
                        DetailRow(icon: "briefcase.fill", label: "الخدمة المطلوبة", value: booking.serviceTitle)
                        DetailRow(icon: "person.fill", label: "اسم العميل", value: booking.clientName)
                        DetailRow(icon: "phone.fill", label: "رقم التواصل", value: booking.clientPhone)
                        DetailRow(icon: "calendar", label: "التاريخ المحدد", value: booking.formattedDate)
                        DetailRow(icon: "clock.fill", label: "الوقت المحدد", value: booking.preferredTimeSlot)
                        DetailRow(icon: "mappin.circle.fill", label: "المنطقة / الحي", value: booking.cityDistrict)
                        DetailRow(icon: "building.fill", label: "نوع العقار والمساحة", value: "\(booking.propertyType) - \(booking.projectAreaM2)")
                        if !booking.notes.isEmpty {
                            DetailRow(icon: "note.text", label: "ملاحظات", value: booking.notes)
                        }
                    }
                    .padding(20)
                    .background(Color(UIColor.systemGray6))
                    .cornerRadius(16)
                    .padding(.horizontal)

                    // Dummy QR Code Card
                    VStack(spacing: 10) {
                        Image(systemName: "qrcode")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 140, height: 140)
                            .foregroundColor(navyColor)

                        Text("امسح الرمز للتأكيد في الموقع الميداني بالرياض")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)

                    // Action Buttons
                    HStack(spacing: 14) {
                        Button(action: {
                            let text = "مرحباً مسار المشاريع، استفسار بخصوص موعدي برقم المرجعية \(booking.referenceNumber)"
                            if let url = URL(string: "https://wa.me/966533975554?text=\(text.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")") {
                                UIApplication.shared.open(url)
                            }
                        }) {
                            HStack {
                                Image(systemName: "message.fill")
                                Text("تواصل واتساب")
                            }
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(12)
                        }

                        Button(action: {
                            if let url = URL(string: "tel://0533975554") {
                                UIApplication.shared.open(url)
                            }
                        }) {
                            HStack {
                                Image(systemName: "phone.fill")
                                Text("اتصال هاتفي")
                            }
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(primaryColor)
                            .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
            }
            .navigationBarItems(trailing: Button("إغلاق") {
                dismiss()
            })
        }
    }
}

struct DetailRow: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon)
                .foregroundColor(Color(red: 11/255, green: 77/255, blue: 245/255))
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.caption)
                    .foregroundColor(.gray)
                Text(value)
                    .font(.subheadline.bold())
                    .foregroundColor(Color(red: 28/255, green: 37/255, blue: 57/255))
            }
            Spacer()
        }
    }
}
