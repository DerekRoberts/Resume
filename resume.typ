#set document(
  title: "Derek Roberts — Resume",
  author: "Derek Roberts",
)

// Design tokens — single source for palette and vertical rhythm
#let ink = rgb("#111827")
#let body-color = rgb("#1f2937")
#let navy = rgb("#1e3a5f")
#let link-color = rgb("#2b547e")
#let muted = rgb("#52606d")
#let dot-color = rgb("#8c96a4")
#let hairline = rgb("#cbd5e1")
#let code-bg = rgb("#f1f5f9")

// Vertical spacing scale (explicit pt everywhere for uniform rhythm)
#let sp-section-above = 16pt
#let sp-section-below = 8pt
#let sp-org-above = 13pt
#let sp-sub-above = 10pt
#let sp-head-below = 4.5pt
#let sp-role-below = 6pt
#let sp-par = 5.5pt
#let sp-list-above = 6pt
#let sp-list-below = 6.5pt
#let sp-item = 5pt

#set page(
  paper: "us-letter",
  margin: (x: 0.62in, top: 0.58in, bottom: 0.58in),
  footer: context {
    set text(size: 7.6pt, fill: muted)
    line(length: 100%, stroke: 0.4pt + hairline)
    v(4pt)
    [Derek Roberts #h(1fr) Page #counter(page).display("1 of 1", both: true)]
  },
)

#set text(
  font: ("IBM Plex Sans", "Noto Sans"),
  size: 9.2pt,
  fill: body-color,
  lang: "en",
)

#set par(
  leading: 0.56em,
  spacing: sp-par,
  justify: false,
)

#show link: set text(fill: link-color)

#show raw.where(block: false): it => box(
  fill: code-bg,
  inset: (x: 2.5pt, y: 0.5pt),
  outset: (y: 1pt),
  radius: 2pt,
  text(font: ("IBM Plex Mono", "Noto Sans Mono"), size: 8.2pt, fill: ink, it),
)

#set list(
  // 8pt minimum: smaller markers extract out of reading order in pdftotext
  marker: text(fill: navy, size: 8pt)[•],
  body-indent: 0.6em,
  indent: 0.15em,
  spacing: sp-item,
)

#show list: it => block(
  above: sp-list-above,
  below: sp-list-below,
  breakable: it.children.len() > 4,
  it,
)

// Structured header helpers called by resume.lua
#let contact-line(items) = block(above: 0pt, below: 10pt, sticky: true, breakable: false)[
  #stack(
    spacing: 7pt,
    text(size: 8.8pt, fill: muted)[
      #items.join(text(fill: dot-color, weight: "bold")[#h(0.55em)·#h(0.55em)])
    ],
    line(length: 100%, stroke: 1.25pt + navy),
  )
]

#let role-line(title, meta) = block(above: 0pt, below: sp-role-below, sticky: true, breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    align: (left + bottom, right + bottom),
    text(size: 9.25pt, fill: ink)[#title],
    text(size: 8.4pt, fill: muted, number-width: "tabular")[#meta],
  )
]

// Name header (H1)
#show heading.where(level: 1): it => {
  block(above: 0pt, below: 4pt, sticky: true, breakable: false)[
    #set text(size: 23pt, weight: "bold", fill: ink, tracking: -0.025em)
    #it.body
  ]
}

// Section headers (H2): EXPERIENCE, EDUCATION, SKILLS, CERTIFICATIONS
#show heading.where(level: 2): it => {
  block(above: sp-section-above, below: sp-section-below, sticky: true, breakable: false)[
    #stack(
      spacing: 3.5pt,
      text(size: 9.5pt, weight: "bold", fill: navy, tracking: 0.03em, upper(it.body)),
      line(length: 100%, stroke: 0.85pt + navy),
    )
  ]
}

// Primary employers / top-level groups (H3)
#show heading.where(level: 3): it => {
  block(above: sp-org-above, below: sp-head-below, sticky: true, breakable: false)[
    #set text(size: 10.4pt, weight: "bold", fill: ink, tracking: -0.005em)
    #it.body
  ]
}

// Sub-sections / contract headers (H4)
#show heading.where(level: 4): it => {
  block(above: sp-sub-above, below: sp-head-below, sticky: true, breakable: false)[
    #set text(size: 9.3pt, weight: "bold", fill: navy)
    #it.body
  ]
}

$body$
