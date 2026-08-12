//
//  Service.swift
//  ProjectWayApp
//

import Foundation

struct Service: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
    let description: String
    let iconName: String
    let imageUrl: String
    let features: [String]
    let estimatedTime: String
}

extension Service {
    static let sampleServices: [Service] = [
        Service(
            id: "interior-design",
            title: "التصميم الداخلي والمعماري",
            subtitle: "تصاميم 3D وهندسية فاخرة تعكس الذوق الرفيع",
            description: "نقدم دراسات فراغية ومخططات معمارية وتنفيذية متكاملة للمباني السكنية والتجارية والمكتبية برؤية عصرية واستغلال أمثل للمساحات.",
            iconName: "paintpalette.fill",
            imageUrl: "https://projectwayco.com/wp-content/uploads/2022/10/243535-300x300.jpg",
            features: [
                "مخططات معماريات ثلاثية الأبعاد (3D Rendering)",
                "مخططات التنفيذ والكهرباء والسباكة",
                "اختيار وتنسيق الخامات والألوان",
                "استغلال الذكي للمساحات والممرات"
            ],
            estimatedTime: "2 - 4 أسابيع"
        ),
        Service(
            id: "finishes-fitout",
            title: "التشطيبات والأعمال المتخصصة (Fit-out)",
            subtitle: "تنفيذ عالي الجودة بنظام تسليم مفتاح",
            description: "تنفيذ كافة أعمال الدهانات، الأسقف الجبسية، الأرضيات الرخامية والخشبية، والواجهات الإينوفاتيف مع الالتزام بأعلى معايير كود البناء السعودي.",
            iconName: "hammer.fill",
            imageUrl: "https://projectwayco.com/wp-content/uploads/2022/10/12414124-1-300x300.jpeg",
            features: [
                "أعمال أسقف جبس بورد وإنارة مخفية",
                "تركيب وتوريد أفخم أنواع الرخام والبورسلين",
                "عزل مائي وحراري متكامل",
                "تشطيب واجهات تجارية وسكنية"
            ],
            estimatedTime: "حسب مساحة المشروع"
        ),
        Service(
            id: "office-furniture",
            title: "التأثيث المكتبي والتجاري",
            subtitle: "حلول تأثيث فاخرة ومريحة لقطاع الأعمال",
            description: "نحن وجهتكم الأولى لتوريد وتفصيل الأثاث المكتبي الإداري، مكاتب المدراء، قاعات الاجتماعات، والكراسي الفاخرة ذات التصميم المريح Ergo.",
            iconName: "chair.lounge.fill",
            imageUrl: "https://projectwayco.com/wp-content/uploads/2022/10/Signify-33-1536x864-1-300x300.jpg",
            features: [
                "مكاتب إدارية وتجهيز قاعات الاجتماعات",
                "كراسي طبية ومريحة ذات جودة عالية",
                "حلول التخزين الخشبية والحديدية",
                "تفصيل أثاث مخصص للمشاريع"
            ],
            estimatedTime: "1 - 3 أسابيع"
        ),
        Service(
            id: "commercial-construction",
            title: "الإنشاءات التجارية والمرافق العامة",
            subtitle: "بناء وتشييد المراكز والمحلات التجارية",
            description: "بناء وتجهيز المجمعات التجارية، المطاعم، المقاهي والمكاتب الإدارية مع تحضير البنية التحتية والموافقات الرسمية.",
            iconName: "building.2.fill",
            imageUrl: "https://projectwayco.com/wp-content/uploads/2022/10/DSC_0253-768x513-1-300x300.jpg",
            features: [
                "تأسيس وبناء الهياكل الخرسانية والمعدنية",
                "تجهيز المحلات والمطاعم حسب الاشتراطات البلدية",
                "تركيب أنظمة التهوية والتكييف Central HVAC",
                "تسليم مفتاح جاهز للتشغيل"
            ],
            estimatedTime: "حسب نطاق العمل"
        ),
        Service(
            id: "engineering-supervision",
            title: "التنفيذ والإشراف الهندسي",
            subtitle: "متابعة دقيقة وجودة تطبيق للمواصفات",
            description: "فريق هندسي متخصص للإشراف الميداني على جميع مراحل البناء والتشطيب لضمان الجودة، السلامة والتطابق مع المخططات المعمارية.",
            iconName: "clipboard.fill",
            imageUrl: "https://projectwayco.com/wp-content/uploads/2022/10/Health-Sector-300x300.jpeg",
            features: [
                "إشراف هندسي دوري للموقع",
                "تقارير فنية واستلام مراحل البناء",
                "متابعة جداول التوريد والتنفيذ",
                "تطبيق معايير كود البناء السعودي"
            ],
            estimatedTime: "مستمر طوال فترة المشروع"
        ),
        Service(
            id: "fire-fighting",
            title: "أنظمة مكافحة الحريق والسلامة",
            subtitle: "تركيب واختبار شبكات السلامة المعتمدة",
            description: "توريد وتركيب وصيانة أنظمة الإنذار المبكر ومكافحة الحريق والرش الآلي وتوفير شهادات السلامة المعتمدة من الدفاع المدني.",
            iconName: "flame.fill",
            imageUrl: "https://projectwayco.com/wp-content/uploads/2022/10/upscalemedia-transformed-300x300.png",
            features: [
                "تركيب شبكات الرش الآلي Sprinklers",
                "أنظمة الإنذار المبكر والكواشف الحساسة",
                "استخراج وتجديد تراخيص السلامة والدفاع المدني",
                "عقود صيانة دورية معتمدة"
            ],
            estimatedTime: "3 - 10 أيام"
        )
    ]
}
