//
//  BookingViewModel.swift
//  ProjectWayApp
//

import Foundation
import Combine

class BookingViewModel: ObservableObject {
    @Published var services: [Service] = Service.sampleServices
    @Published var projects: [ProjectItem] = ProjectItem.sampleProjects
    @Published var myBookings: [Booking] = []
    
    @Published var selectedServiceForBooking: Service? = nil
    @Published var showBookingSuccessSheet: Bool = false
    @Published var lastConfirmedBooking: Booking? = nil

    init() {
        loadSampleBookings()
    }
    
    private func loadSampleBookings() {
        let sample = Booking(
            id: UUID().uuidString,
            referenceNumber: "PW-98241",
            serviceId: "interior-design",
            serviceTitle: "التصميم الداخلي والمعماري",
            clientName: "عبدالرحمن الشمري",
            clientPhone: "0551234567",
            clientEmail: "a.shammari@example.com",
            cityDistrict: "حي الملقا، الرياض",
            propertyType: "فيلا سكنية",
            projectAreaM2: "450 م²",
            preferredDate: Date().addingTimeInterval(86400 * 2),
            preferredTimeSlot: "10:00 صباحاً - 12:00 ظهراً",
            notes: "معاينة واستشارة تصميم الصالة المفتوحة والدور الأرضي.",
            status: .confirmed,
            createdAt: Date().addingTimeInterval(-86400)
        )
        myBookings.append(sample)
    }
    
    func createBooking(
        service: Service,
        name: String,
        phone: String,
        email: String,
        district: String,
        propertyType: String,
        areaM2: String,
        date: Date,
        timeSlot: String,
        notes: String
    ) -> Booking {
        let randomNum = Int.random(in: 10000...99999)
        let ref = "PW-\(randomNum)"
        
        let newBooking = Booking(
            id: UUID().uuidString,
            referenceNumber: ref,
            serviceId: service.id,
            serviceTitle: service.title,
            clientName: name,
            clientPhone: phone,
            clientEmail: email,
            cityDistrict: district,
            propertyType: propertyType,
            projectAreaM2: areaM2,
            preferredDate: date,
            preferredTimeSlot: timeSlot,
            notes: notes,
            status: .pending,
            createdAt: Date()
        )
        
        myBookings.insert(newBooking, at: 0)
        lastConfirmedBooking = newBooking
        showBookingSuccessSheet = true
        return newBooking
    }
    
    func cancelBooking(id: String) {
        if let idx = myBookings.firstIndex(where: { $0.id == id }) {
            myBookings[idx].status = .cancelled
        }
    }
}
