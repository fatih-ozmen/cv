// Örnek kişisel bilgi dosyası (public).
// Yerelde: bu dosyayı personal/personal.typ adıyla kopyalayıp gerçek bilgileri girin.
// personal/ klasörü .gitignore'dadır; CI bu örnekle derler, bu yüzden public PDF'lerde gerçek bilgi bulunmaz.
#let personal = (
  phone: "+90 5XX XXX XX XX",
  email: "email@example.com",
  linkedin_user: "your-profile", // şablon başlığı linkedin.com/in/<kullanıcı-adı> linkini bundan kurar
  location: "Ankara, Türkiye",
  photo: none,
)
