#import "../lib.typ": acr, code-figure, algorithm-figure

= Background

Dieses Kapitel vermittelt die fachlichen Grundlagen. Beim ersten Gebrauch eines
Akronyms wird die Langform ausgeschrieben, z. B. #acr("IDS"); danach erscheint
nur noch die Kurzform: #acr("IDS").

== Beispiel-Abbildung

#figure(
  rect(width: 6cm, height: 3cm, stroke: 0.5pt),
  caption: [Platzhalter für eine Abbildung.],
) <fig-example>

Ein Verweis auf @fig-example erscheint automatisch im Abbildungsverzeichnis.

== Beispiel-Tabelle

#figure(
  table(
    columns: 3,
    table.header([Methode], [Precision], [Recall]),
    [Baseline], [0.81], [0.77],
    [Ours], [*0.95*], [0.89],
  ),
  caption: [Platzhalter für eine Tabelle.],
) <tab-example>

== Beispiel-Code-Listing

#code-figure(caption: [Platzhalter für ein Code-Listing.])[
```python
def hello():
    print("Hello, thesis!")
```
]

== Beispiel-Algorithmus

#algorithm-figure(caption: [Platzhalter für einen Algorithmus.])[
#set align(left)
+ Initialisiere Zustand
+ *while* nicht fertig *do*
  + führe Schritt aus
+ *return* Ergebnis
]
