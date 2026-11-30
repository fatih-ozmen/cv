#import "@preview/modern-cv:0.10.0": *
#import "@preview/fontawesome:0.6.0": *
#import "theme.typ": *
#import "lib/cv.typ": *
#import "personal/personal.typ": personal // 🔒 gizli; yoksa personal.example.typ kopyalanır

// Fatih Özmen - Türkçe CV (fotoğrafsız)
// Build (repo kökünden): typst compile modern-cv/fatih_ozmen_cv_tr.typ --font-path fonts/

// Başlık: şablonun ortalanmış başlığı (eski örnek CV'nin ilk sürümündeki gibi, AGENTS.md 3.7).
// İletişim bilgileri gizli personal.typ'den gelir.
// Şablon adı "thin" ağırlıkla yazıyor (çok ince); eski örnek CV'deki gibi normal ağırlığa çekilir.
#show text.where(weight: "thin"): set text(weight: "regular")
#show: resume.with(
  author: (
    firstname: "Fatih",
    lastname: "Özmen",
    email: personal.email,
    phone: personal.phone,
    linkedin: personal.linkedin_user,
    address: personal.location,
    positions: (
      "Bilgisayar Mühendisi",
      "Backend Developer",
      "Python (FastAPI) & Go",
    ),
  ),
  keywords: (
    "Bilgisayar Mühendisi",
    "Yazılım Mühendisi",
    "Backend Developer",
    "Backend Geliştirici",
    "Python",
    "FastAPI",
    "Go",
    "PostgreSQL",
    "REST API",
  ),
  description: "Fatih Özmen - Özgeçmiş",
  profile-picture: none,
  date: datetime.today().display(),
  language: "tr",
  accent-color: theme-accent-color,
  colored-headers: true,
  show-footer: false,
  show-address-icon: false,
  paper-size: "a4",
  contact-items-separator: box[#h(3pt)#text("|")#h(3pt)],
  font: "Source Sans 3",
  header-font: "Roboto",
)

// PDF metadata: şablon başlığı "Résumé" yapıyor, burada eziliyor
#set document(title: "Fatih Özmen – Backend Developer Özgeçmiş")

// İçerik modern-cv/data/*.yaml dosyalarında, çizim lib/cv.typ içinde.
// Sayfa 1: Özet, Yetkinlikler, İş Deneyimi (Sonay) | Sayfa 2: Smart Maple, Stajlar, Projeler, Eğitim, Diller
// Sayfa sonu Sonay ile Smart Maple arasında (AGENTS.md 3.8)
#let lang = "tr"
#summary-section(lang)
#skills-section(lang)
// Sayfa 2 taşmasın diye "Client Requests" çıkarıldı (AGENTS.md 3.8, 2026-11-30); metni YAML'da duruyor
#entries-section("experience", lang, pagebreak-after: "sonay", exclude: ("smart-maple.client-requests",))
#entries-section("internships", lang)
#entries-section("projects", lang)
#education-section(lang)

