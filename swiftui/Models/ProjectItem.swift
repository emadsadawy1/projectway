//
//  ProjectItem.swift
//  ProjectWayApp
//

import Foundation

struct ProjectItem: Identifiable, Hashable {
    let id: String
    let title: String
    let category: String // مقاولات / تصميم / تأثيث / تشطيبات
    let location: String
    let imageUrl: String
    let completionYear: String
    let description: String
}

extension ProjectItem {
    static let sampleProjects: [ProjectItem] = [
        ProjectItem(
            id: "proj-1",
            title: "تجهيز وتأثيث مقر شركة استثمارية",
            category: "تأثيث مكتبي",
            location: "حي العليا، الرياض",
            imageUrl: "https://projectwayco.com/wp-content/uploads/2022/10/243535-300x300.jpg",
            completionYear: "2024",
            description: "تنفيذ وتأثيث مكاتب إدارية فاخرة بمساحة 1,200 م² تشمل قاعات الاجتماعات الرئيسية ومكاتب الإدارة العليا."
        ),
        ProjectItem(
            id: "proj-2",
            title: "تشطيب Fit-Out مطعم مأكولات راقية",
            category: "تشطيبات",
            location: "طريق الملك فهد، الرياض",
            imageUrl: "https://projectwayco.com/wp-content/uploads/2022/10/12414124-1-300x300.jpeg",
            completionYear: "2024",
            description: "أعمال تشطيب بدقة عالية للواجهات الزجاجية والديكورات الداخلية والإضاءة المخفية."
        ),
        ProjectItem(
            id: "proj-3",
            title: "تصميم وتنفيذ فيلا سكنية فاخرة",
            category: "تصميم داخلي",
            location: "حي حطين، الرياض",
            imageUrl: "https://projectwayco.com/wp-content/uploads/2022/10/DSC_0253-768x513-1-300x300.jpg",
            completionYear: "2023",
            description: "تصميم داخلي عصري مع استخدام الرخام الطبيعي والخشب الجوز وتوزيع ذكي للإضاءة."
        ),
        ProjectItem(
            id: "proj-4",
            title: "تركيب شبكة سلامة ومكافحة حريق لمجمع تجاري",
            category: "أنظمة سلامة",
            location: "حي الزهراء، الرياض",
            imageUrl: "https://projectwayco.com/wp-content/uploads/2022/10/upscalemedia-transformed-300x300.png",
            completionYear: "2024",
            description: "توريد واختبار شبكة الرش الآلي والإنذار المبكر وفق اشتراطات الدفاع المدني بنسبة 100%."
        )
    ]
}
