#import "@preview/modern-cv:0.10.0": *
#import "@preview/fontawesome:0.6.0": *
#import "theme.typ": *
#import "personal/personal.typ": personal // 🔒 gizli; yoksa personal.example.typ kopyalanır

// Fatih Özmen - English CV (international version, no photo)
// Build (repo kökünden): typst compile modern-cv/fatih_ozmen_cv_en.typ --font-path fonts/

// Hide template default centered header to use our custom left-aligned header
#show text.where(size: 32pt): none

#show: resume.with(
  author: (
    firstname: "Fatih",
    lastname: "Özmen",
    positions: (),
  ),
  keywords: (
    "Backend Developer",
    "Software Engineer",
    "Python",
    "FastAPI",
    "Go",
    "PostgreSQL",
    "REST API",
  ),
  description: "Fatih Özmen - Resume",
  profile-picture: none,
  date: datetime.today().display(),
  language: "en",
  accent-color: theme-accent-color,
  colored-headers: true,
  show-footer: false,
  show-address-icon: false,
  paper-size: "a4",
  font: "Source Sans 3",
  header-font: "Roboto",
)

// Header
#block(width: 100%, below: 1.2em)[
  #text(size: 26pt, weight: "bold", fill: theme-name-color)[
    Fatih Özmen
  ] \
  #v(4.5pt)
  #text(theme-accent-color, size: 9.5pt, weight: "bold")[
    BACKEND DEVELOPER #h(3pt) · #h(3pt) PYTHON (FASTAPI) & GO
  ] \
  #v(4.5pt)
  #set text(size: 9pt, fill: theme-text-color)
  #box[#link(personal.phone_link)[#text(fill: theme-text-color)[#fa-icon("phone", fill: theme-accent-color)#h(3pt)#personal.phone]]] #h(6pt)|#h(6pt)
  #box[#link("mailto:" + personal.email)[#text(fill: theme-text-color)[#fa-icon("envelope", fill: theme-accent-color)#h(3pt)#personal.email]]] #h(6pt)|#h(6pt)
  #box[#link(personal.linkedin_url)[#text(fill: theme-text-color)[#fa-icon("linkedin", fill: theme-accent-color)#h(3pt)#personal.linkedin_label]]] #h(6pt)|#h(6pt)
  #box[#fa-icon("location-dot", fill: theme-accent-color)#h(3pt)#personal.location]
]

#include "sections_fatih_en/summary.typ"
#include "sections_fatih_en/skills.typ"
// #include "sections_fatih_en/experience.typ"   // 2b - yazılacak
// #include "sections_fatih_en/internships.typ"  // 2c - yazılacak
// #include "sections_fatih_en/projects.typ"     // 2d - yazılacak
#include "sections_fatih_en/education.typ"
