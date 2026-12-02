// ============================================================
//  HSE Thesis - Einstiegspunkt
//  Kompilieren:  typst compile thesis.typ
//  Live-Vorschau: typst watch thesis.typ
// ============================================================

#import "lib.typ": hse-thesis, acr, acrlong, code-figure, algorithm-figure
#import "metadata.typ": meta
#import "content/acronyms.typ": acronyms

#show: hse-thesis.with(
  meta: meta,
  lang: "en",                       // "en" oder "de"
  abstract: include "content/00_abstract.typ",
  acronyms: acronyms,
  bib-file: "thesis.bib",
  bib-style: "ieee",
  ai-usage: true,                   // erweiterte KI-Erklärung anhängen
  confidentiality: false,           // Sperrvermerk (optional)
  acknowledgement: none,            // z. B. include "content/acknowledgement.typ"
  appendix: include "content/08_appendix.typ",
)

#include "content/01_introduction.typ"
#include "content/02_background.typ"
#include "content/03_related_work.typ"
#include "content/04_design.typ"
#include "content/05_implementation.typ"
#include "content/06_evaluation.typ"
#include "content/07_conclusion.typ"
