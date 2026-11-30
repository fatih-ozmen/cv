# Project Memory & Agent Guidelines (AGENTS.md)

Bu dosya, Fatih Özmen'in özgeçmiş (CV) deposunun mimarisini, tasarım kararlarını, içerik standartlarını ve geliştirme kurallarını belgeler.

> **🔒 Gizli Notlar:** `modern-cv/personal/NOTES.md` varsa önce onu oku; yapılacaklar `modern-cv/personal/TODO.md` dosyasında. İçinde doğrulanmış gerçekler, içerik sınırları ve ilerleme listesi var. `personal/` klasörünün tamamı `.gitignore` kapsamındadır, yani gizlidir. İçeriğini commit'e ya da public bir metne taşıma. Bu dosyayla çeliştiği yerde `NOTES.md` geçerlidir.

---

## 🎯 1. Proje Yapısı ve Çok Dilli Mimari

Proje, **Typst (`@preview/modern-cv:0.10.0`)** ile geliştirilmiş modüler bir Master CV altyapısıdır.

```
cv/
├── .github/
│   └── workflows/
│       └── release-cv.yml             # 🚀 GITHUB ACTIONS CI/CD RELEASE İŞ AKIŞI
├── .vscode/
│   └── tasks.json                     # 🖱️ TEK TIKLA DERLEME & GITHUB RELEASE GÖREVLERİ
├── fonts/                             # 🔤 PROJE FONT DEPOSU (Source Sans 3, Roboto, Font Awesome 7)
├── AGENTS.md                          # Bu kılavuz ve proje hafızası
├── CLAUDE.md -> AGENTS.md             # Sembolik link (Claude Code uyumluluğu)
├── modern-cv/
│   ├── theme.typ                      # 🎨 MERKEZİ TEMA & RENK YÖNETİMİ
│   ├── personal/                      # 🔒 GİZLİ KLASÖR (.gitignore'da, repoya gitmez)
│   │   ├── personal.typ               # Telefon, e-posta, LinkedIn, konum, fotoğraf yolu
│   │   ├── profile.png                # Fotoğraflı sürüm için profil fotoğrafı
│   │   ├── NOTES.md                   # Doğrulanmış gerçekler, sınırlar, ilerleme
│   │   └── sources/                   # Onaylı kaynak metinler (en/, tr/)
│   ├── personal.example.typ           # Public örnek (sahte değerler); CI bununla derler
│   ├── fatih_ozmen_cv_tr.typ          # Ana Türkçe Master CV (dil + başlık + bölüm sırası)
│   ├── fatih_ozmen_cv_en.typ          # Ana İngilizce Master CV (dil + başlık + bölüm sırası)
│   ├── lib/
│   │   └── cv.typ                     # 🖨️ RENDERER: YAML'ı şablonla çizer (görünüm burada)
│   └── data/                          # 📄 İÇERİK: tüm metinler, EN ve TR yan yana
│       ├── i18n.yaml                  # Bölüm başlıkları, etiketler, ay adları
│       ├── summary.yaml               # Özet
│       ├── skills.yaml                # Kategorili Teknik Yetkinlikler (strong / regular)
│       ├── experience.yaml            # İş Deneyimleri (Sonay Yatırım, Smart Maple)
│       ├── internships.yaml           # Stajlar
│       ├── projects.yaml              # İş dışı projeler (Case Study)
│       └── education.yaml             # Eğitim & Diller
```

### 1.1. Veri Katmanı (YAML)
- **İçerik yalnızca `modern-cv/data/*.yaml` dosyalarında değiştirilir.** `lib/cv.typ` görünümü, ana dosyalar dili ve bölüm sırasını belirler.
- Her kayıt ve madde kalıcı bir `id` ve `tags` taşır. Dile bağlı alanlar `{ en: ..., tr: ... }` biçimindedir; şirket adı, konum ve teknoloji listesi gibi düz değerler her dilde aynen kullanılır.
- Bir dilde metni olmayan madde o dilde derlenmez; derleme `'<id>' için '<dil>' metni eksik` hatasıyla durur. Böylece EN/TR senkronu (3.1) zorunlu hâle gelir.
- Metinlerde Typst biçimi geçerlidir: `` `kod` ``, `*kalın*`, `C\#` gibi kaçışlar. Uzun metinler `>-` blok skaleriyle yazılır.
- Tarihler `start: "2025-05"` / `end: "2026-09"` (yıl tek başına `"2020"`) biçiminde tutulur ve dile göre biçimlenir (`May 2025 – Sep 2026`).
- Sayfa sonu ana dosyada `entries-section("experience", lang, pagebreak-after: "sonay")` ile verilir. Bir maddeyi silmeden çıkarmak için `exclude: ("smart-maple.client-requests",)` kullanılır.

`resume.typ`, `coverletter*.typ` ve `sections/` dosyaları `modern-cv` şablonunun örnekleridir. Ön yazı hazırlarken referans olarak kullanılabilir.

---

## 🎨 2. Merkezi Tema ve Renk Yönetimi (`modern-cv/theme.typ`)

CV'nin renk paleti ve görsel stilleri tek bir yerden, `modern-cv/theme.typ` dosyasından yönetilir:
- **`theme-accent-color`:** Bölüm başlık çizgileri, alt unvanlar, iletişim ikonları ve vurgu rozetleri için ana renk. Varsayılan `#262F99` (koyu kurumsal lacivert).
- **`theme-name-color`:** Başlıktaki ad soyad rengi. Varsayılan `#1a1a1a` (koyu antrasit).
- **`theme-job-title-color`:** İş deneyimlerindeki rol ve unvan rengi. Varsayılan `#1a1a1a`.
- **`theme-company-color`:** Şirket ve kurum adı rengi. Varsayılan `#333333`.
- **`theme-text-color`:** Gövde ve iletişim metinleri. Varsayılan `#1a1a1a` (derin karbon, yüksek kontrast).
- **`theme-subtle-color`:** İtalik notlar ve alt açıklamalar. Varsayılan `#666666`.

> **💡 Tek Değişkenle Tema Güncelleme:**  
> `modern-cv/theme.typ` içindeki `theme-accent-color` veya başka bir renk değişkeni değiştirildiğinde Türkçe ve İngilizce belgelerin tüm başlıkları, çizgileri, şirket adları ve ikonları birlikte güncellenir.

---

## 🧠 3. Temel İlkeler ve Öğrenilen Dersler (Lessons Learned)

### 3.1. EN ve TR Versiyonlarının Senkronizasyonu
1. **İki Ayrı Müstakil Belge:** Türkçe ve İngilizce CV'ler asla aynı PDF'te birleştirilmez. Her biri en fazla 2 sayfalık bağımsız bir PDF olarak derlenir:
   - `fatih_ozmen_cv_tr.pdf` (Türkçe başvurular için)
   - `fatih_ozmen_cv_en.pdf` (global ve tech başvuruları için)
2. **Birebir Senkronizasyon:** Bir dilde yapılan her içerik ekleme, metrik güncellemesi veya teknoloji değişikliği **aynı derinlik ve yapıda diğer dile de hemen yansıtılmalıdır.**

### 3.2. Kıdem ve Üslup Dengesi ("No Over-Inflation / Grounded Seniority")
- Fatih Özmen **2024 mezunudur** ve yaklaşık 1,5 yıllık profesyonel backend tecrübesi vardır.
- "Derin tecrübe", "Baş Mimar", "Led", "Architected" gibi aşırı iddialı ifadeler kullanılmaz. Gerçekten yapılan işi anlatan, sade ve olgun bir mühendis dili kullanılır.
- Mimari etiketler (Hexagonal, modular-monolith, PBAC, distributed systems gibi) yerine somut tarif yazılır. Örnekler: "layered router / service / repository", "resource.action izinli RBAC", "sync.Mutex ile in-memory IP rate limiter".
- **Doğruluk:** Uydurma sayı ve abartı yoktur. Yalnızca mülakatta anlatılabilecek şeyler yazılır. Kişinin kendi yaptığı ya da katkı verdiği işler bullet'a girer. Sistemde var olan ve sadece kullanılan araçlar en fazla "Technologies" satırına girer.
- "AI destekli / AI-powered", "sıfırdan kurdum", "tek başıma yaptım" gibi ifadeler kullanılmaz.

### 3.3. Akademik Bilgi
- Gazi Üniversitesi Bilgisayar Mühendisliği lisansı (**2020 – 2024, GPA 3.10 / 4.00**) her iki dilde de Eğitim bölümünde belirtilir.

### 3.4. Anlatım Kipi (Active 1st Person)
- CV genelinde aktif ve özgüvenli **1. tekil şahıs** kullanılır: *"geliştirdim, kurdum, yazdım"* / *"developed, built, implemented"*. İngilizce bullet'larda özne yazılmaz, cümle doğrudan fiille başlar.

### 3.5. Tipografi ve Font Kalibrasyonu
- **Font Ailesi:** Gövde metinleri için **Source Sans 3**, başlıklar için **Roboto**, ikonlar için **Font Awesome 7**.
- **İş Deneyimi Okunurluğu:** 2. sayfada okunurluğu artırmak için gövde metinleri **`size: 9.7pt`**, **`weight: "medium"` (500)** ve **`#1a1a1a`** renginde yazılır.
- **Teknik Yetkinlikler Tablosu:**
  - **Kalın (`strong(...)`):** İleri seviye / doğrudan prodüksiyon deneyimi.
  - **Normal (`"..."`):** Orta seviye / çalışma yetkinliği.
  - **Sıralama Kuralı:** Önce kalın (ileri), sonra normal (orta) maddeler gelir.
  - Hangi maddenin kalın olacağı bir seviye iddiasıdır. Sadece kişinin onayladığı maddeler kalın yazılır.

### 3.6. Gizlilik ve Kurumsal Terminoloji Kuralları
- **Hassas Sektörler:** Hassas sektör terimleri doğrudan kullanılmaz, genel ifadelerle anlatılır.
- **Üçüncü Taraf Şirket/Proje İsimleri:** İzin alınmamış müşteri ve ürün adları yazılmaz. Proje, yaptığı işe göre tarif edilir: "Çok Oyunculu Mobil Oyun Platformu", "LLM ile Otomatik İçerik Üretimi Pipeline'ı" gibi. İşveren şirket adları (Sonay Yatırım, Smart Maple) yazılabilir.

### 3.7. Başlık ve Fotoğraf Politikası
- Başlık `modern-cv` şablonunun kendi **ortalanmış** başlığıdır (`resume.with(author: ...)`). Ad ince ve lacivert, soyad kalın ve koyu yazılır. Altında unvanlar (`positions`), ayrı satırda konum (`address`) ve `|` ile ayrılmış iletişim satırı yer alır. İletişim bilgileri **tıklanabilir link** olur (`tel:`, `mailto:`, LinkedIn). LinkedIn'de görünen metin ad soyaddır; link `personal.linkedin_user` alanından kurulur.
- PDF başlık metadata'sı (`Title`) ana dosyada `#set document(title: ...)` ile ayarlanır; şablonun varsayılanı "Résumé" yazdığı için bu satır kaldırılmaz.
- Global ATS uyumu için varsayılan sürüm **`profile-picture: none`** ile fotoğrafsızdır. Türkiye başvuruları için ayrıca fotoğraflı bir sürüm (`personal/profile.png`, `personal.photo` alanından) üretilebilir.

### 3.8. Sayfa Bütçesi
- Her iki dil sürümü de **en fazla 2 sayfa** olmalıdır. Sayfa 1'de başlık, özet (Summary), beceriler (Skills) ve en güncel iş deneyimi (Sonay Yatırım) yer alır. Sayfa 2'de Smart Maple, stajlar (Internships), projeler (Projects), eğitim (Education) ve diller (Languages) bulunur. References satırı yazılmaz. Sayfa sonu ana dosyada `pagebreak-after: "sonay"` ile Sonay ile Smart Maple kayıtlarının arasına konur. Sonay kaydı sayfa 1'e sığmazsa bölünmez; Sonay'ın en uzun maddeleri kısaltılır. Sayfa 2 taşarsa önce Smart Maple'daki "Client Requests" maddesi çıkarılır (2026-11-30'da TR taşması nedeniyle iki dilde `exclude` ile çıkarıldı), sonra en uzun maddeler kısaltılır. Sayfa 3'e taşmaya asla izin verilmez.
- Bir kayıt (iş, staj, proje) asla iki sayfaya bölünmez. 2. sayfa yarı boş kalmayacak şekilde dengelenir.

#### 3.8.1. Sayfa 1 Bütçesi ve Büyüme Kuralları
Sayfa 1 bilerek dolu tutulur. Bu yüzden her ekleme bir bedelle gelir:
- **Skills bütçesi:** En fazla **8 satır** olur ve her satır tek satıra sığar. Skills bir envanter değil, vitrindir: bilinen her şey değil, hedef ilanla ilgili olanlar yazılır. **Yeni bir şey eklenecekse bir şey çıkar.**
- **Ekleme öncesi kontrol:** Summary, Skills ya da en güncel işe ekleme yapmadan önce derle ve sayfa 1'deki boşluğu ölç. Ekleme taşmaya yol açıyorsa ne çıkarılacağını **Fatih'e sor**, kendiliğinden kesme.
- **Taşma olursa sırayla:**
  1. Skills'teki tekrarlar çıkarılır (Experience'ta zaten geçen teknolojiler, açık adı ve kısaltması iki satır yiyen girdiler gibi).
  2. En güncel işin en uzun maddesi kısaltılır. Mimari bilgiler en son kısaltılır.
  3. Son çare: Skills, Experience'ın altına taşınır. ATS sırayı önemsemez, ama İK en çok kullanılan teknolojileri ilk bakışta görmek ister. Bu yüzden bu adım son seçenektir.
- **Yeni iş eklendiğinde:** Yeni iş sayfa 1'e girer. Önceki en güncel iş (şu an Sonay) sayfa 2'ye geçer ve 4–5 maddeye iner, daha eski işler 2–3 maddeye düşer. Stajlar `personal/TODO.md` → "İleride" bölümündeki sırayla çıkarılır.
- **İlana özel sürüm:** Farklı bir alana (örneğin .NET) başvurulacaksa ana CV şişirilmez. `fatih_ozmen_cv_en_<alan>.typ` adıyla ayrı bir sürüm oluşturulur.

### 3.9. Kişisel Veri Gizliliği (Public Repo)
- Repo public'tir. Telefon, e-posta, LinkedIn, konum ve fotoğraf **asla** `.typ` ya da `data/*.yaml` dosyalarına doğrudan yazılmaz. Hepsi gizli `modern-cv/personal/personal.typ` dosyasından `personal.<alan>` olarak okunur.
- Gizli olan her şey (iletişim bilgileri, fotoğraf, notlar, kaynak metinler) `modern-cv/personal/` klasöründe durur. `.gitignore`'da yalnızca `personal/` satırı vardır, dosya adları listelenmez. Yeni bir alan eklenirse sahte değeriyle `personal.example.typ` dosyasına da eklenir.
- Fotoğraflı sürüm fotoğrafı `personal.photo` alanından alır. Bu alan örnek dosyada `none` olduğu için CI fotoğrafsız derler.
- CI her zaman örnek dosyayla derler. Release PDF'leri public olduğu için içlerinde gerçek iletişim bilgisi bulunmaz. Gerçek bilgili PDF yalnızca yerelde üretilir.
- Commit öncesi kontrol: `git status` çıktısında `personal/` altındaki hiçbir dosya görünmemelidir.

### 3.10. ATS Uyumu
- Tek sütun düzeni kullanılır. Logo ve tablo görseli konmaz. Bölüm başlıkları standarttır.
- Tarih formatı her yerde aynıdır: `Mar 2025 – May 2025` (boşluklu en-dash).
- Her derlemeden sonra `pdftotext` çıktısı kontrol edilir. Metin doğru sırada, tekrarsız ve kırılmasız çıkmalıdır.

---

## 🛠️ 4. Yerel Derleme Komutları

```bash
# İngilizce CV Derleme & Önizleme (fonts/ dizini ile sıfır uyarı)
typst compile modern-cv/fatih_ozmen_cv_en.typ modern-cv/fatih_ozmen_cv_en.pdf --font-path fonts/
pdftoppm -png -r 150 modern-cv/fatih_ozmen_cv_en.pdf modern-cv/preview_en_page

# Türkçe CV Derleme & Önizleme
typst compile modern-cv/fatih_ozmen_cv_tr.typ modern-cv/fatih_ozmen_cv_tr.pdf --font-path fonts/
pdftoppm -png -r 150 modern-cv/fatih_ozmen_cv_tr.pdf modern-cv/preview_tr_page

# ATS metin kontrolü
pdftotext -layout modern-cv/fatih_ozmen_cv_en.pdf -
```

- VS Code'da `Cmd+Shift+B`, "Build All CVs" görevini çalıştırır. Canlı önizleme için Tinymist eklentisi kullanılır.

---

## 🚀 5. GitHub Actions CI/CD Release Mimarisi (`.github/workflows/release-cv.yml`)

Yeni bir GitHub Release yayınlandığında ya da `workflow_dispatch` ile tetiklendiğinde akış şunları yapar:
1. **Font Kurulumu:** `fonts/` dizinindeki fontları kurar. Böylece eksik font uyarısı çıkmaz ve derleme her seferinde aynı sonucu verir.
2. **Typst Kurulumu:** `typst-community/setup-typst` ile resmi Typst derleyicisini kurar.
3. **Sürüm Etiketi:** Etiketi normalize eder. Örnekler: `1.5` veya `v1.5` ➔ `v1-5`, `v2.0.1` ➔ `v2-0-1`.
4. **Kişisel Veri:** `personal.example.typ` dosyasını `personal/personal.typ` olarak kopyalar. Bu yüzden public PDF'lerde gerçek iletişim bilgisi yer almaz.
5. **Derleme:** `modern-cv/fatih_ozmen_cv_*.typ` desenine uyan tüm dosyaları `dist/<dosya-adı>_<sürüm>.pdf` olarak derler. Yeni bir sürüm eklemek için (TR, fotoğraflı vb.) aynı desende bir dosya oluşturmak yeterlidir.
6. **Yayın:** Üretilen PDF'leri ilgili **GitHub Release**'e yükler ve ayrıca Actions run artifact'ları altında saklar.

---

## 🧰 6. Skill'ler

- `.agents/skills/` klasöründeki skill'ler `.claude/skills`, `.cursor/skills` ve `.agent/skills` yolları üzerinden paylaşılır.
- CV işi için faydalı olanlar: `typst`, `resume-ats-optimizer`, `tech-resume-optimizer`, `resume-bullet-writer`, `resume-tailor`, `job-description-analyzer`, `interview-prep-generator`, `linkedin-profile-optimizer`, `cover-letter-generator`.
- `resume-quantifier` tahmini sayı önerebilir. Bölüm 3.2'deki "uydurma sayı yok" kuralı her zaman önceliklidir.
