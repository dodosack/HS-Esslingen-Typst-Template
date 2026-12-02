// ============================================================
//  HSE Thesis - Typst-Portierung der offiziellen LaTeX-Vorlage
//  Teil 1: 1:1-Nachbildung (klassischer Look)
//  Modulare, eigenständige Vorlage ohne externe Paketabhängigkeiten.
// ============================================================

#import "title.typ": title-page
#import "ai-usage.typ": ai-usage-section, confidentiality-note, acknowledgement-section

// ---------- Akronyme (ohne externes Paket) -------------------
// Zustand je Akronym: wurde es schon einmal verwendet?
#let _acro-state = state("acronyms-used", (:))
#let _acro-defs = state("acronyms-defs", (:))

// Akronyme registrieren (dict: key -> (short, long))
#let register-acronyms(defs) = _acro-defs.update(defs)

// Akronym verwenden: erste Nutzung "Long (SHORT)", danach "SHORT"
#let acr(key) = context {
  let defs = _acro-defs.get()
  if key not in defs {
    text(fill: red)[?#key?]
  } else {
    let (short, long) = defs.at(key)
    let used = _acro-state.get().at(key, default: false)
    if used {
      short
    } else {
      [#long (#short)]
    }
    _acro-state.update(u => { u.insert(key, true); u })
  }
}

// Immer Langform
#let acrlong(key) = context {
  let defs = _acro-defs.get()
  if key in defs { defs.at(key).at(1) } else { text(fill: red)[?#key?] }
}

// ---------- Figure-Hilfen für Code und Algorithmen -----------
#let code-figure(caption: none, body) = figure(
  body, kind: "code", supplement: [Code Listing], caption: caption,
)
#let algorithm-figure(caption: none, body) = figure(
  body, kind: "algorithm", supplement: [Algorithm], caption: caption,
)

// ---------- Haupt-Template -----------------------------------
#let hse-thesis(
  meta: (:),
  lang: "en",
  abstract: none,
  acronyms: (:),
  acknowledgement: none,
  confidentiality: false,
  appendix: none,
  ai-usage: true,
  bib-file: none,
  bib-style: "ieee",
  body,
) = {
  // Sprachabhängige Bezeichnungen
  let L = if lang == "de" {
    (
      toc: "Inhaltsverzeichnis",
      figures: "Abbildungsverzeichnis",
      tables: "Tabellenverzeichnis",
      listings: "Verzeichnis der Code-Listings",
      algorithms: "Algorithmenverzeichnis",
      acronyms: "Abkürzungsverzeichnis",
      bibliography: "Literaturverzeichnis",
    )
  } else {
    (
      toc: "Contents",
      figures: "List of Figures",
      tables: "List of Tables",
      listings: "List of Code Listings",
      algorithms: "List of Algorithms",
      acronyms: "List of Acronyms",
      bibliography: "Bibliography",
    )
  }

  register-acronyms(acronyms)

  set document(title: meta.at("title", default: "Thesis"))

  // Seitenlayout: A4, Textbreite 150mm (Ränder 30mm l/r), oben 25mm, unten 30mm
  set page(
    paper: "a4",
    margin: (left: 30mm, right: 30mm, top: 25mm, bottom: 30mm),
  )

  // Grundschrift: 11pt, Serif (New Computer Modern = Latin-Modern-Look)
  set text(font: "New Computer Modern", size: 11pt, lang: lang)
  set par(justify: true, leading: 0.72em)

  // Überschriften: klassisch, serifenbetont (scrbook-nah)
  set heading(numbering: "1.1")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 2em, below: 1.2em)[
      #set text(size: 22pt, weight: "bold")
      #if it.numbering != none and it.body != [] [
        #counter(heading).display() #h(0.6em)
      ]
      #it.body
    ]
  }
  show heading.where(level: 2): set text(size: 15pt, weight: "bold")
  show heading.where(level: 3): set text(size: 12pt, weight: "bold")

  // Bildunterschriften
  show figure.caption: set text(size: 10pt)
  set figure.caption(separator: [: ])

  // Links schwarz (wie im LaTeX hypersetup)
  show link: set text(fill: black)
  show ref: set text(fill: black)

  // ===================== TITELBLATT =====================
  set page(numbering: none)
  title-page(meta, lang: lang)

  // ===================== ABSTRACT (ohne Seitenzahl) =====================
  if abstract != none {
    heading(level: 1, numbering: none, outlined: false)[#if lang == "de" { "Kurzfassung" } else { "Abstract" }]
    abstract
  }

  // ===================== FRONTMATTER (römisch) =====================
  set page(numbering: "I")
  counter(page).update(1)

  outline(title: L.toc, depth: 3, indent: auto)
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true)[#L.figures]
  outline(title: none, target: figure.where(kind: image))
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true)[#L.tables]
  outline(title: none, target: figure.where(kind: table))
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true)[#L.listings]
  outline(title: none, target: figure.where(kind: "code"))
  pagebreak(weak: true)
  heading(level: 1, numbering: none, outlined: true)[#L.algorithms]
  outline(title: none, target: figure.where(kind: "algorithm"))
  pagebreak(weak: true)

  // Abkürzungsverzeichnis
  heading(level: 1, numbering: none, outlined: true)[#L.acronyms]
  context {
    let defs = _acro-defs.get()
    if defs.len() > 0 {
      table(
        columns: (auto, 1fr),
        stroke: none,
        row-gutter: 0.6em,
        ..defs.pairs().sorted(key: p => lower(p.at(0))).map(((key, v)) => (
          strong(v.at(0)), v.at(1),
        )).flatten()
      )
    }
  }

  // ===================== HAUPTTEIL (arabisch) =====================
  set page(numbering: "1")
  counter(page).update(1)
  counter(heading).update(0)

  body

  // ===================== BACKMATTER (durchgehend römisch) =====================
  set page(numbering: "i")
  counter(page).update(1)

  // Literatur
  if bib-file != none {
    bibliography(bib-file, title: L.bibliography, style: bib-style)
  }

  // Anhang
  if appendix != none {
    appendix
  }

  // ===================== EIGENSTÄNDIGKEITS-/KI-ERKLÄRUNG =====================
  if ai-usage {
    ai-usage-section(meta, lang: lang)
  }

  if confidentiality {
    confidentiality-note(meta, lang: lang)
  }

  if acknowledgement != none {
    acknowledgement-section(acknowledgement, lang: lang)
  }
}
