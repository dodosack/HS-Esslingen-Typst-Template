// Erweiterte Eigenständigkeitserklärung zur KI-Nutzung, Anhangstabelle,
// Sperrvermerk und Danksagung - nach der offiziellen HSE-LaTeX-Vorlage.

#let _checkbox = box(width: 1em, height: 1em, stroke: 0.6pt)

#let ai-usage-section(meta, lang: "de") = {
  // Die Erklärung ist im Original auf Deutsch.
  heading(level: 1, numbering: none, outlined: true)[
    Erweiterte Eigenständigkeitserklärung zur Verwendung generativer KI-Systeme als Hilfsmittel
  ]

  rect(stroke: 1pt, inset: 10pt, radius: 0pt, width: 100%)[
    *Hiermit versichere ich, dass ich diese Prüfungsleistung selbständig verfasst
    habe. Die verwendeten Quellen und Hilfsmittel habe ich angegeben.*
  ]

  v(1em)

  [Sofern ich generative KI-Systeme über die Prüfung von Grammatik und
  Rechtschreibung von eigenständig erstelltem Text hinaus genutzt habe,
  bestätige ich hiermit, dass ich:]

  v(0.5em)
  let item(b) = grid(
    columns: (1.6em, 1fr), column-gutter: 0.5em, row-gutter: 0pt,
    _checkbox, b,
  )
  item[die von generativen KI-Systemen direkt übernommenen Inhalte im
    inhaltlichen Teil der Arbeit entsprechend markiert bzw. zitiert habe,]
  v(0.6em)
  item[sichergestellt habe, dass die mit Hilfe der genannten generativen
    KI-Systemen erzeugten und sonstigen von mir verwendeten Inhalte faktisch
    korrekt sind,]
  v(0.6em)
  item[mir darüber im Klaren bin, dass ich als Verfasserin oder Verfasser
    dieser Arbeit die Verantwortung für die darin enthaltenen Angaben und
    Aussagen übernehme,]
  v(0.6em)
  item[sofern ich generative KI-Systeme zur Unterstützung wesentlicher
    Arbeitsschritte eingesetzt habe, die nicht bereits im inhaltlichen Teil der
    Arbeit oder den Referenzen thematisiert bzw. zitiert werden, dies
    tabellarisch erfasst habe. Die Tabelle habe ich mit Abgabe der Arbeit
    eingereicht (siehe Anhang).]

  v(2em)
  grid(
    columns: (1fr, 1fr), column-gutter: 2em,
    [#meta.at("place", default: "Esslingen"), den #meta.at("date", default: "")],
    align(bottom)[#line(length: 5cm, stroke: 0.3mm) \ Unterschrift],
  )

  // Anhang der erweiterten Eigenständigkeitserklärung
  heading(level: 1, numbering: none, outlined: true)[
    Anhang der erweiterten Eigenständigkeitserklärung
  ]

  set text(size: 10pt)
  let head(b) = strong(text(fill: rgb("#263a66"))[#b])
  table(
    columns: (1fr, 1fr, 1fr, 1.4fr),
    inset: 6pt,
    align: left + top,
    head[Arbeitsschritt], head[Eingesetzte(s) Gen-KI-System(e)],
    head[Verwendung in Kapitel],
    head[Beschreibung der Verwendungsweise (bspw. Zweck, Prompt, Weiterverarbeitung KI-generierter Output)],
    [Sprachliche Optimierung oder Strukturierung von Text], [], [], [],
    [Generierung von Formeln, Grafiken, Tabellen und Diagrammen], [], [], [],
    [Ideenentwicklung und Konzeption von Aspekten der Arbeit], [], [], [],
    [Einordnung von Literatur], [], [], [],
    [Datensammlung und -analyse], [], [], [],
    […], [], [], [],
  )

  v(1.5em)
  set text(size: 11pt)
  grid(
    columns: (1fr, 1fr), column-gutter: 2em,
    [#meta.at("place", default: "Esslingen"), den #meta.at("date", default: "")],
    align(bottom)[#line(length: 5cm, stroke: 0.3mm) \ Unterschrift],
  )
}

// Optionaler Sperrvermerk
#let confidentiality-note(meta, lang: "de") = {
  heading(level: 1, numbering: none, outlined: true)[Sperrvermerk]
  [Die nachfolgende #meta.at("type", default: "Arbeit") enthält vertrauliche
  Daten der #meta.at("company", default: "Firma"). Veröffentlichungen oder
  Vervielfältigungen dieser Arbeit, auch nur auszugsweise, sind ohne
  ausdrückliche Genehmigung der #meta.at("company", default: "Firma") nicht
  gestattet. Diese Arbeit ist nur den Prüfern sowie den Mitgliedern des
  Prüfungsausschusses zugänglich zu machen.]
}

// Optionale Danksagung
#let acknowledgement-section(body, lang: "en") = {
  heading(level: 1, numbering: none, outlined: true)[
    #if lang == "de" { "Danksagung" } else { "Acknowledgement" }
  ]
  body
}
