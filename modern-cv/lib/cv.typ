// CV renderer: modern-cv/data/*.yaml içeriğini modern-cv şablonuyla çizer.
// İçerik değişiklikleri YAML'da yapılır; bu dosya sadece görünümü belirler.
// Ana dosyalar (fatih_ozmen_cv_<dil>.typ) dili seçip bölüm fonksiyonlarını sırayla çağırır.

#import "@preview/modern-cv:0.10.0": *
#import "../theme.typ": *

#let i18n = yaml("../data/i18n.yaml")

// Dile bağlı bir değeri çözer. { en: ..., tr: ... } sözlüğünde istenen dil yoksa derleme
// durur: böylece EN ve TR sürümleri arasında eksik çeviri sessizce kalamaz (AGENTS.md 3.1).
// Sözlük olmayan değerler (şirket adı, konum, teknoloji listesi) her dilde aynen kullanılır.
#let t(value, lang, ctx) = {
  if type(value) == dictionary {
    if lang not in value {
      panic("'" + ctx + "' için '" + lang + "' metni eksik")
    }
    value.at(lang)
  } else {
    value
  }
}

// YAML metinlerinde Typst biçimi (`kod`, *kalın*, \# kaçışı) geçerlidir.
#let md(s) = eval(s, mode: "markup")

#let heading-for(key, lang) = heading(level: 1, t(i18n.headings.at(key), lang, "headings." + key))

// "2025-05" → "May 2025", "2020" → "2020"; end varsa "start – end".
#let fmt-date(start, end, lang) = {
  let one(d) = {
    let parts = str(d).split("-")
    if parts.len() == 1 { parts.at(0) } else {
      i18n.months.at(lang).at(int(parts.at(1)) - 1) + " " + parts.at(0)
    }
  }
  if end == none { one(start) } else { one(start) + " – " + one(end) }
}

// İş deneyimi, staj ve proje kayıtlarının gövde metni (AGENTS.md 3.5)
#let body-text(it) = {
  set text(size: 9.7pt, weight: "medium", fill: theme-text-color, hyphenate: false) // ATS: kelimeler bölünmesin
  it
}

#let entry(e, lang, exclude: ()) = {
  let ctx = e.id
  resume-entry(
    title: t(e.title, lang, ctx + ".title"),
    location: t(e.location, lang, ctx + ".location"),
    date: fmt-date(e.start, e.at("end", default: none), lang),
    description: t(e.org, lang, ctx + ".org"),
  )

  let items = ()
  for b in e.bullets.filter(b => b.id not in exclude) {
    let b-lang = t(b, lang, b.id)
    let label = b-lang.at("label", default: none)
    let text-content = md(b-lang.text)
    items.push(if label == none { text-content } else { [#strong[#md(label):] #text-content] })
  }
  if "technologies" in e {
    let label = t(i18n.labels.technologies, lang, "labels.technologies")
    items.push([#strong[#label:] #e.technologies.join(", ")])
  }

  let intro = e.at("intro", default: none)
  resume-item[
    #if intro != none [
      #md(t(intro, lang, ctx + ".intro"))

    ]
    #list(..items)
  ]
}

// İş deneyimi / staj / proje bölümü.
// - pagebreak-after: bu id'li kayıttan sonra sayfa sonu (AGENTS.md 3.8)
// - exclude: çizilmeyecek kayıt ya da madde id'leri (örn. "smart-maple.client-requests")
#let entries-section(key, lang, pagebreak-after: none, exclude: ()) = {
  heading-for(key, lang)
  body-text({
    for e in yaml("../data/" + key + ".yaml").filter(e => e.id not in exclude) {
      entry(e, lang, exclude: exclude)
      if e.id == pagebreak-after { pagebreak() }
    }
  })
}

#let summary-section(lang) = {
  let data = yaml("../data/summary.yaml")
  heading-for("summary", lang)
  md(t(data, lang, "summary"))
}

#let skills-section(lang) = {
  let data = yaml("../data/skills.yaml")
  heading-for("skills", lang)
  v(-3pt)
  text(fill: theme-subtle-color, size: 8.5pt, style: "italic", md(t(data.legend, lang, "skills.legend")))
  v(2pt)
  for row in data.rows {
    // Önce kalın (ileri), sonra normal (orta) maddeler (AGENTS.md 3.5)
    resume-skill-item(
      t(row.label, lang, "skills." + row.id),
      row.strong.map(strong) + row.regular,
    )
  }
}

#let education-section(lang) = {
  let data = yaml("../data/education.yaml")
  heading-for("education", lang)
  for e in data.education {
    resume-entry(
      title: t(e.title, lang, e.id + ".title"),
      location: e.location,
      date: fmt-date(e.start, e.at("end", default: none), lang),
      description: t(e.degree, lang, e.id + ".degree"),
    )
    resume-item[
      #list(..e.details.map(d => md(t(d, lang, e.id + ".details"))))
    ]
  }

  heading-for("languages", lang)
  for l in data.languages {
    resume-skill-item(t(l.name, lang, l.id), (t(l.level, lang, l.id + ".level"),))
  }
}
