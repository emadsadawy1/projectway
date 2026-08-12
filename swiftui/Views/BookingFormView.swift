//
//  BookingFormView.swift
//  ProjectWayApp
//

import SwiftUI

struct BookingFormView: View {
    let service: Service
    @EnvironmentObject var vm: BookingViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var clientName: String = ""
    @State private var clientPhone: String = ""
    @State private var clientEmail: String = ""
    @State private var cityDistrict: String = ""
    @State private var propertyType: String = "سكني (فيلا / شقة)"
    @State private var areaM2: String = ""
    @State private var preferredDate: Date = Date().addingTimeInterval(86400)
    @State private var timeSlot: String = "09:00 صباحاً - 11:00 صباحاً"
    @State private var notes: String = ""
    @State private var showAlertError = false
    @State private var errorMessage = ""

    let propertyTypes = ["سكني (فيلا / شقة)", "مكتب إداري", "محل تجاري / مطعم", "مرفق عام / مبنى كامل"]
    let timeSlots = [
        "09:00 صباحاً - 11:00 صباحاً",
        "11:00 صباحاً - 01:00 ظهراً",
        "04:00 عصراً - 06:00 مساءً",
        "06:00 مساءً - 08:00 مساءً"
    ]

    let primaryColor = Color(red: 11/255, green: 77/255, blue: 245/255)
    let navyColor = Color(red: 28/255, green: 37/255, blue: 57/255)

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("الخدمة المحددة").bold()) {
                    HStack {
                        Image(systemName: service.iconName)
                            .foregroundColor(primaryColor)
                        Text(service.title)
                            .font(.headline)
                            .foregroundColor(navyColor)
                    }
                }

                Section(header: Text("بيانات العميل بالرياض").bold()) {
                    TextField("الاسم الكامل", text: $clientName)
                    TextField("رقم الجوال (مثال: 0551234567)", text: $clientPhone)
                        .keyboardType(.phonePad)
                    TextField("البريد الإلكتروني", text: $clientEmail)
                        .keyboardType(.emailAddress)
                    TextField("الحي / المنطقة بالرياض (مثال: حي الملقا)", text: $cityDistrict)
                }

                Section(header: Text("تفاصيل العقار والمشروع").bold()) {
                    Picker("نوع العقار", selection: $propertyType) {
                        ForEach(propertyTypes, id: \.self) { type in
                            Text(type)
                        }
                    }

                    TextField("المساحة التقريبية (م²)", text: $areaM2)
                        .keyboardType(.numberPad)
                }

                Section(header: Text("تحديد موعد المعاينة / الاستشارة").bold()) {
                    DatePicker("تاريخ الموعد", selection: $preferredDate, in: Date()..., displayedComponents: .date)
                        .environment(\.locale, Locale(identifier: "ar_SA"))

                    Picker("الوقت المناسب", selection: $timeSlot) {
                        ForEach(timeSlots, id: \.self) { slot in
                            Text(slot)
                        }
                    }
                }

                Section(header: Text("ملاحظات إضافية / وصف طلبك").bold()) {
                    TextEditor(text: $notes)
                        .frame(height: 80)
                }

                Section {
                    Button(action: submitBooking) {
                        HStack {
                            Spacer()
                            Image(systemName: "checkmark.circle.fill")
                            Text("تأكيد حجز الموعد")
                                .font(.headline.bold())
                            Spacer()
                        }
                        .foregroundColor(.white)
                        .padding(.vertical, 8)
                    }
                    .listRowBackground(primaryColor)
                }
            }
            .navigationTitle("حجز موعد استشارة")
            .navigationBarItems(leading: Button("إلغاء") {
                dismiss()
            })
            .alert(isPresented: $showAlertError) {
                Alert(title: Text("تنبيه"), message: Text(errorMessage), dismissButton: .default(Text("حسناً")))
            }
        }
    }

    private func submitBooking() {
        guard !clientName.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "يرجى كتابة الاسم الكامل"
            showAlertError = true
            return
        }
        guard !clientPhone.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "يرجى كتابة رقم الجوال للتواصل"
            showAlertError = true
            return
        }

        let _ = vm.createBooking(
            service: service,
            name: clientName,
            phone: clientPhone,
            email: clientEmail,
            district: cityDistrict.isEmpty ? "الرياض" : cityDistrict,
            propertyType: propertyType,
            areaM2: areaM2.isEmpty ? "غير محددة" : "\(areaM2) م²",
            date: preferredDate,
            timeSlot: timeSlot,
            notes: notes
        )

        dismiss()
    }
}
