// Example thesis using the classic template.
// Build from the repository root:
//   typst compile --root . example/thesis.typ example.pdf

#import "/classic/lib.typ": hse-thesis, acr, code-figure, algorithm-figure

#let meta = (
  type: "Bachelorthesis",
  title: [Why the Earth Is Flat: \ An Empirical Investigation],
  author: "Max Mustermann",
  author-short: "Max",
  course: "Course of Studies: Applied Computer Science",
  faculty: "Faculty: Computer Science and Engineering",
  university: "Esslingen University",
  semester: "Winter Semester 2026/27",
  period: "01.09.2026 - 28.02.2027",
  reviewer: "Prof. Dr. Erika Musterfrau",
  reviewer2: "Prof. Dr. Hans Beispiel",
  company: "Flat Horizons GmbH",
  supervisor: "Dipl.-Ing. Karl Kante",
  place: "Esslingen",
  date: "28.02.2027",
  hs-logo: "assets/hochschule.png",
  company-logo: "assets/company-logo.png",
)

#show: hse-thesis.with(
  meta: meta,
  lang: "en",
  abstract: [
    This thesis set out to prove that the Earth is flat. A spirit level, a
    garden hose and a ship on Lake Constance were used to measure the
    curvature of the surface. All measurements showed a curvature consistent
    with a sphere of roughly 6371 km radius. The hypothesis is therefore
    rejected. The author remains disappointed but scientifically honest.
  ],
  acronyms: (
    "FEH": ("FEH", "Flat Earth Hypothesis"),
    "GPS": ("GPS", "Global Positioning System"),
    "ISS": ("ISS", "International Space Station"),
  ),
  bib-file: "/example/example.bib",
  bib-style: "ieee",
  ai-usage: true,
  appendix: [
    = Raw Measurements
    All raw data was recorded by hand in a notebook that later fell into the
    lake. A summary is given in @tab-results.
  ],
)

= Introduction

Since antiquity, people have suspected that the ground beneath their feet is
round @russell1991. This thesis challenges that consensus by testing the
#acr("FEH") with equipment available in any hardware store.

== Motivation

The edge of the world would be a remarkable tourist destination. Locating it
is the commercial goal of the partner company.

== Goals

The goal is to measure the curvature of the Earth's surface and show that it is
zero.

= Background

== Historical Context

Rowbotham's _Zetetic Astronomy_ argued that the Earth is a flat disc @rowbotham1873.
Garwood traces how the idea spread in the 19th and 20th centuries @garwood2007.

== Modern Counter-Arguments

Proponents of a round Earth cite #acr("GPS") satellites, the #acr("ISS") and
the fact that ships disappear hull-first over the horizon. Each of these is
examined below. #acr("GPS") will be addressed last because the author got lost
on the way to the lake.

= Method

The experiment observes a ship sailing away across Lake Constance and records
when its hull disappears behind the horizon (@fig-setup).

#figure(
  rect(width: 9cm, height: 3.5cm, stroke: 0.5pt)[
    #set align(center + horizon)
    observer #h(1fr) $~~~$ lake $~~~$ #h(1fr) ship
  ],
  caption: [Experimental setup on Lake Constance.],
) <fig-setup>

The expected hidden height on a sphere follows @alg-drop.

#algorithm-figure(caption: [Expected hidden height of a distant object.])[
#set align(left)
+ *input:* distance $d$, observer height $h$, Earth radius $R$
+ $d_h <- sqrt(2 R h)$ #h(1em) // distance to horizon
+ *if* $d <= d_h$ *then return* $0$
+ *return* $(d - d_h)^2 / (2 R)$
] <alg-drop>

The calculation was implemented in a few lines of Python (@lst-drop).

#code-figure(caption: [Hidden height calculation.])[
```python
from math import sqrt

def hidden_height(d, h, R=6_371_000):
    d_h = sqrt(2 * R * h)
    return 0 if d <= d_h else (d - d_h) ** 2 / (2 * R)
```
] <lst-drop>

= Evaluation

@tab-results compares the predictions of both models with the observed values.

#figure(
  table(
    columns: 4,
    align: (left, right, right, right),
    table.header([Distance], [Flat model], [Sphere model], [Observed]),
    [10 km], [0.0 m], [1.9 m], [2.0 m],
    [20 km], [0.0 m], [17.5 m], [17.4 m],
    [30 km], [0.0 m], [48.9 m], [49.1 m],
  ),
  caption: [Hidden ship height at an observer height of 2 m.],
) <tab-results>

The sphere model matches every measurement. The flat model matches none.

= Conclusion

The #acr("FEH") could not be confirmed. The Earth is round. The partner company
has changed its name to Round Horizons GmbH. Future work should check whether
the lake was flat.
