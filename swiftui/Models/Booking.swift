//
//  Booking.swift
//  ProjectWayApp
//

import Foundation

enum BookingStatus: String, Codable, CaseIterable {
    case pending = "بانتظار التأكيد"
    case confirmed = "مؤكد"
    case inspecting = "قيد المعاينة"
    case completed = "مكتمل"
    case cancelled = "ملغى"
    
    var colorName: String {
        switch self {
        case .pending: return "orange"
        case .confirmed: return "blue"
        case .inspecting: return "purple"
        case .completed: return "green"
        case .cancelled: return "red"
        }
    }
}

struct Booking: Identifiable, Codable, Hashable {
    let id: String
    let referenceNumber: String
    let serviceId: String
    let serviceTitle: String
    let clientName: String
    let clientPhone: String
    let clientEmail: String
    let cityDistrict: String
    let propertyType: String // سكني / تجاري / مكتبي
    let projectAreaM2: String
    let preferredDate: Date
    let preferredTimeSlot: String
    let notes: String
    var status: BookingStatus
    let createdAt: Date
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ar_SA")
        formatter.dateStyle = .full
        return formatter.string(from: preferredDate)
    }
}
