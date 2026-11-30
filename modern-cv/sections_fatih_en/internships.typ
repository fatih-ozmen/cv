#import "@preview/modern-cv:0.10.0": *
#import "../theme.typ": *

= Internships

#show: set text(size: 9.7pt, weight: "medium", fill: theme-text-color, hyphenate: false) // ATS: kelimeler bölünmesin

#resume-entry(
  title: "Backend Developer Intern",
  location: "Ankara, Türkiye",
  date: "Sep 2024 – Dec 2024",
  description: "Türkiye Ulusal Ajansı",
)

#resume-item[
  - Developed REST APIs with C\#, ASP.NET Core, Entity Framework Core and MSSQL in a layered service / repository structure, using AutoMapper, FluentValidation and Swagger.
  - Wrote a reflection-based mechanism that automatically registers service and repository implementations in the DI container.
]

#resume-entry(
  title: "Python Developer Intern",
  location: "Ankara, Türkiye",
  date: "Jul 2024 – Aug 2024",
  description: "Smart Maple",
)

#resume-item[
  - Found and fixed bugs in existing Python web scrapers.
]

#resume-entry(
  title: "Flutter Developer Intern (Long-Term)",
  location: "Kocaeli, Türkiye",
  date: "Oct 2023 – Jan 2024",
  description: "Qualsem",
)

#resume-item[
  - Built Flutter app features with Firebase (Authentication, Firestore, Storage) and Google Maps, including device location tracking, route history and markers that rotate with the direction of movement.
  - Set up and evaluated Keycloak as an authentication solution with Docker and on Linux.
]
