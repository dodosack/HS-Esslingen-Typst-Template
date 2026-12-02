// Zentrale Metadaten der Arbeit. Rot markierte Werte bitte ersetzen.
// (Die rote Markierung ist nur eine Ausfüllhilfe und kann entfernt werden.)

#let todo(b) = text(fill: red, weight: "bold")[#b]

#let meta = (
  // Pflichtangaben Titelblatt
  type: "Masterthesis",                        // oder "Bachelorthesis"
  title: todo[Titel der Arbeit],
  author: todo[Vorname Nachname],
  author-short: todo[Vorname],
  course: "Course of Studies: Angewandte Informatik",
  faculty: "Faculty: Computer Science and Engineering",
  university: "Esslingen University",
  semester: todo[Wintersemester 2022/23],
  period: todo[15.05.2023 - 15.11.2023],
  reviewer: todo[Erstprüfer mit korrektem Prof.- und Dr.-Titel],
  reviewer2: todo[Zweitprüfer mit korrektem Prof.- und Dr.-Titel],
  company: todo[Firmenname],
  supervisor: todo[Betreuer in der Firma],

  // Erklärung
  place: "Esslingen",
  date: datetime.today().display("[day].[month].[year]"),

  // Logos (Pfade relativ zum Projekt)
  hs-logo: "assets/hochschule.png",
  company-logo: "assets/company-logo.png",
)
