// Titelblatt - 1:1 nach der offiziellen HSE-LaTeX-Vorlage (title.tex)

#let title-page(meta, lang: "en") = {
  let labels = if lang == "de" {
    (period: "Zeitraum:", reviewer: "Erstprüfer:", reviewer2: "Zweitprüfer:",
     company: "Firma:", supervisor: "Betreuer:")
  } else {
    (period: "Period:", reviewer: "Reviewer:", reviewer2: "Second Reviewer:",
     company: "Company:", supervisor: "Supervisor:")
  }

  set page(margin: (left: 30mm, right: 30mm, top: 20mm, bottom: 20mm))

  // Kopf: Firmenlogo links, Hochschullogo rechts
  grid(
    columns: (1fr, 1fr),
    align: (left + horizon, right + horizon),
    if meta.at("company-logo", default: none) != none {
      image(meta.company-logo, width: 5cm)
    } else { [] },
    if meta.at("hs-logo", default: none) != none {
      image(meta.hs-logo, width: 5cm)
    } else { [] },
  )

  v(1fr)

  // Zentrierter Block
  align(center)[
    #set par(justify: false)
    #text(size: 14pt)[#meta.at("type", default: "Thesis")]

    #v(0.5em)
    #text(size: 24pt, weight: "bold")[#meta.at("title", default: "Title")]

    #v(2em)
    #text(size: 14pt)[#meta.at("author", default: "")]

    #v(3em)
    #text(size: 12pt)[
      #meta.at("course", default: "") \
      #meta.at("faculty", default: "") \
      #meta.at("university", default: "") \
      #meta.at("semester", default: "")
    ]
  ]

  v(1fr)

  // Fußblock: linksbündig
  set par(justify: false)
  text(size: 12pt)[
    *#labels.period* #meta.at("period", default: "") \
    *#labels.reviewer* #meta.at("reviewer", default: "") \
    *#labels.reviewer2* #meta.at("reviewer2", default: "")
  ]

  v(0.8em)
  line(length: 100%, stroke: 1pt)
  v(0.4em)

  text(size: 12pt)[
    *#labels.company* #meta.at("company", default: "") \
    *#labels.supervisor* #meta.at("supervisor", default: "")
  ]
}
