/* ==========================================
   Project Way Co iOS Application Logic (JS)
   ========================================== */

// Services Data from Project Way Co
const servicesData = [
    {
        id: "interior-design",
        title: "التصميم الداخلي والمعماري",
        subtitle: "تصاميم 3D وهندسية فاخرة بالرياض",
        desc: "دراسات فراغية ومخططات معمارية وتنفيذية متكاملة للمباني السكنية والتجارية والمكتبية مع استغلال أمثل للمساحات.",
        icon: "fa-paint-roller",
        tags: ["مخططات 3D", "تصميم تنفيذي", "تنسيق ألوان وخامات"]
    },
    {
        id: "finishes-fitout",
        title: "التشطيبات والأعمال المتخصصة (Fit-out)",
        subtitle: "تنفيذ تسليم مفتاح مع الضمان",
        desc: "أعمال الجبس بورد والإنارة المخفية، توريد وتركيب الرخام والبورسلين الفاخر، والواجهات وفق كود البناء السعودي.",
        icon: "fa-hammer",
        tags: ["أسقف وجبسيات", "رخام فاخر", "عزل حراري ومائي"]
    },
    {
        id: "office-furniture",
        title: "التأثيث المكتبي والتجاري",
        subtitle: "حلول تأثيث فاخرة لقطاع الأعمال",
        desc: "توريد وتفصيل مكاتب الإدارة العليا، كراسي مريحة Ergo، قاعات الاجتماعات وطاولات المؤتمرات بتصاميم استثنائية.",
        icon: "fa-chair",
        tags: ["مكاتب مدراء", "كراسي طبية", "قاعات اجتماعات"]
    },
    {
        id: "commercial-construction",
        title: "الإنشاءات التجارية والمرافق العامة",
        subtitle: "بناء وتجهيز المجمعات والمحلات",
        desc: "بناء وتجهيز المطاعم والمقاهي والمحلات التجارية والمكاتب الإدارية مع تحضير كافة المواصفات والأنظمة.",
        icon: "fa-building-shield",
        tags: ["هياكل خرسانية ومعدنية", "تكييف مركزي", "تشغيل وتسليم مفتاح"]
    },
    {
        id: "engineering-supervision",
        title: "التنفيذ والإشراف الهندسي",
        subtitle: "إشراف ميداني ومتابعة استلام",
        desc: "فريق هندسي متخصص للإشراف الميداني لضمان مطابقة التنفيذ مع المخططات وكود البناء والجودة العالية.",
        icon: "fa-clipboard-check",
        tags: ["تقارير هندسية", "استلام مراحل", "مطابقة الكود"]
    },
    {
        id: "fire-fighting",
        title: "أنظمة مكافحة الحريق والسلامة",
        subtitle: "شبكات سلامة وتراخيص الدفاع المدني",
        desc: "توريد وتركيب شبكات الرش الآلي والإنذار المبكر واستخراج وتجديد تراخيص السلامة المعتمدة.",
        icon: "fa-fire-extinguisher",
        tags: ["رش آلي", "إنذار مبكر", "اعتماد دفاع مدني"]
    }
];

// Projects Portfolio Data
const projectsData = [
    {
        id: "p1",
        title: "تأثيث وتجهيز مقر شركة استثمارية",
        category: "تأثيث مكتبي",
        location: "حي العليا، الرياض",
        desc: "تجهيز مكاتب إدارية وقاعات اجتماعات فاخرة بمساحة 1,200 م²."
    },
    {
        id: "p2",
        title: "تشطيب Fit-Out مطعم مأكولات راقية",
        category: "تشطيبات فاخرة",
        location: "طريق الملك فهد، الرياض",
        desc: "ديكورات زجاجية، رخام، وإضاءات مخفية عصرية."
    },
    {
        id: "p3",
        title: "تصميم وتنفيذ فيلا سكنية",
        category: "تصميم داخلي",
        location: "حي حطين، الرياض",
        desc: "استغلال ذكي للمساحات مع استخدام خشب الجوز والرخام."
    }
];

// LocalStorage Bookings Key
const STORAGE_KEY = "pw_ios_bookings_data";

// Initialize App
document.addEventListener("DOMContentLoaded", () => {
    updateClock();
    setInterval(updateClock, 1000);

    renderHomeServices();
    renderHomeProjects();
    renderFullServices();
    renderFullPortfolio();
    populateServicesSelect();

    // Set Default Date to Tomorrow in datepicker
    const dateInput = document.getElementById("book-date");
    if (dateInput) {
        const tomorrow = new Date();
        tomorrow.setDate(tomorrow.getDate() + 1);
        dateInput.valueAsDate = tomorrow;
    }

    renderMyBookings();
});

// Update Status Bar Clock
function updateClock() {
    const clock = document.getElementById("clock-time");
    if (clock) {
        const now = new Date();
        const hrs = String(now.getHours()).padStart(2, '0');
        const mins = String(now.getMinutes()).padStart(2, '0');
        clock.textContent = `${hrs}:${mins}`;
    }
}

// Tab Switcher Logic
function switchTab(tabId) {
    const views = document.querySelectorAll(".tab-view");
    views.forEach(v => v.classList.remove("active"));

    const targetView = document.getElementById(`view-${tabId}`);
    if (targetView) {
        targetView.classList.add("active");
    }

    const tabBtns = document.querySelectorAll(".tab-item");
    tabBtns.forEach(b => b.classList.remove("active"));

    const activeBtn = document.getElementById(`tab-btn-${tabId}`);
    if (activeBtn) {
        activeBtn.classList.add("active");
    }
}

// Render Home Services
function renderHomeServices() {
    const container = document.getElementById("home-services-list");
    if (!container) return;

    container.innerHTML = servicesData.slice(0, 4).map(s => `
        <div class="service-card-mini">
            <div class="service-icon-box">
                <i class="fa-solid ${s.icon}"></i>
            </div>
            <h4>${s.title}</h4>
            <p>${s.subtitle}</p>
            <button class="btn-mini-book" onclick="selectServiceAndBook('${s.id}')">
                حجز موعد <i class="fa-solid fa-chevron-left"></i>
            </button>
        </div>
    `).join("");
}

// Render Home Projects
function renderHomeProjects() {
    const container = document.getElementById("home-projects-list");
    if (!container) return;

    container.innerHTML = projectsData.slice(0, 2).map(p => `
        <div class="service-card-mini" style="margin-bottom: 8px;">
            <div style="display: flex; justify-content: space-between; align-items: center;">
                <strong style="font-size: 13px; color: var(--navy);">${p.title}</strong>
                <span style="font-size: 10px; background: rgba(11, 77, 245, 0.1); color: var(--primary); padding: 2px 6px; border-radius: 4px;">${p.category}</span>
            </div>
            <p style="font-size: 11px; color: var(--text-muted);">${p.location}</p>
        </div>
    `).join("");
}

// Render Full Services Page
function renderFullServices() {
    const container = document.getElementById("full-services-container");
    if (!container) return;

    container.innerHTML = servicesData.map(s => `
        <div class="service-card-full">
            <div class="header">
                <div class="service-icon-box">
                    <i class="fa-solid ${s.icon}"></i>
                </div>
                <div>
                    <h4>${s.title}</h4>
                    <span class="sub">${s.subtitle}</span>
                </div>
            </div>
            <p class="desc">${s.desc}</p>
            <div class="features-mini-tags">
                ${s.tags.map(t => `<span class="feat-tag"><i class="fa-solid fa-check"></i> ${t}</span>`).join("")}
            </div>
            <button class="btn-card-action" onclick="selectServiceAndBook('${s.id}')">
                <i class="fa-solid fa-calendar-check"></i> احجز موعد لمعاينة هذه الخدمة
            </button>
        </div>
    `).join("");
}

// Populate Services Select in Form
function populateServicesSelect() {
    const select = document.getElementById("book-service-select");
    if (!select) return;

    select.innerHTML = servicesData.map(s => `
        <option value="${s.id}">${s.title}</option>
    `).join("");
}

// Select Service and switch to booking form
function selectServiceAndBook(serviceId) {
    const select = document.getElementById("book-service-select");
    if (select) {
        select.value = serviceId;
    }
    switchTab("booking");
}

// Render Full Portfolio Grid
function renderFullPortfolio() {
    const container = document.getElementById("full-portfolio-container");
    if (!container) return;

    container.innerHTML = projectsData.map(p => `
        <div class="project-card">
            <div class="project-card-header">
                <i class="fa-solid fa-building"></i>
            </div>
            <div class="project-card-body">
                <h4>${p.title}</h4>
                <p>${p.desc}</p>
                <div class="project-tags">
                    <span><i class="fa-solid fa-location-dot"></i> ${p.location}</span>
                    <span><i class="fa-solid fa-tag"></i> ${p.category}</span>
                </div>
            </div>
        </div>
    `).join("");
}

// Handle Form Submission
function handleBookingSubmit(e) {
    e.preventDefault();

    const serviceId = document.getElementById("book-service-select").value;
    const name = document.getElementById("book-name").value.trim();
    const phone = document.getElementById("book-phone").value.trim();
    const district = document.getElementById("book-district").value.trim();
    const propType = document.getElementById("book-property-type").value;
    const area = document.getElementById("book-area").value.trim() || "غير محددة";
    const date = document.getElementById("book-date").value;
    const timeSlot = document.getElementById("book-timeslot").value;
    const notes = document.getElementById("book-notes").value.trim();

    if (!name || !phone) {
        alert("يرجى إدخال الاسم ورقم الجوال للتواصل");
        return;
    }

    const matchedService = servicesData.find(s => s.id === serviceId);
    const refNum = `PW-${Math.floor(10000 + Math.random() * 90000)}`;

    const newBooking = {
        id: Date.now().toString(),
        ref: refNum,
        serviceId: serviceId,
        serviceTitle: matchedService ? matchedService.title : "استشارة عامة",
        clientName: name,
        clientPhone: phone,
        district: district || "الرياض",
        propertyType: propType,
        area: area,
        date: date,
        timeSlot: timeSlot,
        notes: notes,
        status: "مؤكد",
        createdAt: new Date().toLocaleDateString('ar-SA')
    };

    // Save to LocalStorage
    const existing = getStoredBookings();
    existing.unshift(newBooking);
    localStorage.setItem(STORAGE_KEY, JSON.stringify(existing));

    // Reset Form
    document.getElementById("booking-form").reset();

    // Refresh Bookings View
    renderMyBookings();

    // Show Ticket Modal
    openTicketModal(newBooking);
}

// Get Bookings from LocalStorage
function getStoredBookings() {
    try {
        const data = localStorage.getItem(STORAGE_KEY);
        return data ? JSON.parse(data) : getSampleInitialBooking();
    } catch {
        return getSampleInitialBooking();
    }
}

function getSampleInitialBooking() {
    return [
        {
            id: "sample-1",
            ref: "PW-98241",
            serviceId: "interior-design",
            serviceTitle: "التصميم الداخلي والمعماري",
            clientName: "عبدالرحمن الشمري",
            clientPhone: "0551234567",
            district: "حي الملقا، الرياض",
            propertyType: "فيلا سكنية",
            area: "450 م²",
            date: "2026-08-15",
            timeSlot: "10:00 صباحاً - 12:00 ظهراً",
            notes: "استشارة وتنفيذ تصميم الدور الأرضي.",
            status: "مؤكد",
            createdAt: "2026-08-12"
        }
    ];
}

// Render My Bookings List
function renderMyBookings() {
    const list = getStoredBookings();
    const container = document.getElementById("my-bookings-list");
    const badge = document.getElementById("bookings-count-badge");

    if (badge) {
        badge.textContent = list.length;
    }

    if (!container) return;

    if (list.length === 0) {
        container.innerHTML = `
            <div style="text-align: center; padding: 40px 10px; color: var(--text-muted);">
                <i class="fa-solid fa-calendar-xmark" style="font-size: 40px; margin-bottom: 10px;"></i>
                <p>لا يوجد لديك مواعيد محجوزة حالياً.</p>
            </div>
        `;
        return;
    }

    container.innerHTML = list.map(b => `
        <div class="booking-card">
            <div class="booking-card-header">
                <span class="ref-no">${b.ref}</span>
                <span class="status-badge confirmed">${b.status}</span>
            </div>
            <h4>${b.serviceTitle}</h4>
            <div class="booking-meta">
                <span><i class="fa-solid fa-calendar"></i> ${b.date}</span>
                <span><i class="fa-solid fa-clock"></i> ${b.timeSlot}</span>
            </div>
            <button class="btn-view-ticket" onclick='openTicketModalById("${b.id}")'>
                عرض تذكرة الموعد <i class="fa-solid fa-qrcode"></i>
            </button>
        </div>
    `).join("");
}

// Active Ticket Object for WhatsApp Share
let currentActiveTicket = null;

function openTicketModalById(id) {
    const list = getStoredBookings();
    const booking = list.find(b => b.id === id);
    if (booking) {
        openTicketModal(booking);
    }
}

function openTicketModal(booking) {
    currentActiveTicket = booking;
    const modal = document.getElementById("ticket-modal");
    const refDisplay = document.getElementById("modal-ref-number");
    const bodyDisplay = document.getElementById("modal-ticket-body");

    if (refDisplay) refDisplay.textContent = booking.ref;
    if (bodyDisplay) {
        bodyDisplay.innerHTML = `
            <div><strong>الخدمة:</strong> ${booking.serviceTitle}</div>
            <div><strong>الاسم:</strong> ${booking.clientName}</div>
            <div><strong>الجوال:</strong> ${booking.clientPhone}</div>
            <div><strong>التاريخ والوقت:</strong> ${booking.date} (${booking.timeSlot})</div>
            <div><strong>الموقع:</strong> ${booking.district}</div>
            <div><strong>العقار والمساحة:</strong> ${booking.propertyType} (${booking.area})</div>
            ${booking.notes ? `<div><strong>ملاحظات:</strong> ${booking.notes}</div>` : ''}
        `;
    }

    if (modal) modal.classList.add("active");
}

function closeTicketModal() {
    const modal = document.getElementById("ticket-modal");
    if (modal) modal.classList.remove("active");
}

// Direct WhatsApp Redirect
function openWhatsAppDirect() {
    const phone = "966533975554";
    const text = encodeURIComponent("مرحباً شركة مسار المشاريع، استفسار بخصوص خدمات وحجوزات التطبيق بالرياض.");
    window.open(`https://wa.me/${phone}?text=${text}`, '_blank');
}

// Share Ticket details via WhatsApp
function shareTicketToWhatsApp() {
    if (!currentActiveTicket) return;
    const phone = "966533975554";
    const msg = `مرحباً مسار المشاريع، تم حجز موعد عبر التطبيق:
• رقم المرجعية: ${currentActiveTicket.ref}
• الخدمة: ${currentActiveTicket.serviceTitle}
• الاسم: ${currentActiveTicket.clientName}
• الجوال: ${currentActiveTicket.clientPhone}
• التاريخ: ${currentActiveTicket.date} (${currentActiveTicket.timeSlot})
• الحي بالرياض: ${currentActiveTicket.district}`;

    window.open(`https://wa.me/${phone}?text=${encodeURIComponent(msg)}`, '_blank');
}
