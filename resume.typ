#set document(
  title: "Derek Roberts — Resume",
  author: "Derek Roberts",
)

#let ink = rgb("#1a1f26")
#let accent = rgb("#1e4d6b")
#let muted = rgb("#4b5563")
#let rule = rgb("#cbd5e1")

#set page(
  paper: "us-letter",
  margin: (x: 0.65in, top: 0.56in, bottom: 0.58in),
  footer: context {
    set text(size: 7.8pt, fill: muted)
    line(length: 100%, stroke: 0.4pt + rule)
    v(0.35em)
    [Derek Roberts #h(1fr) Page #counter(page).display("1 of 1", both: true)]
  },
)

#set text(
  font: ("IBM Plex Sans", "Noto Sans"),
  size: 9.45pt,
  fill: ink,
  lang: "en",
)

#set par(
  leading: 0.62em,
  spacing: 0.72em,
  justify: false,
)

#show link: set text(fill: accent)

#show raw.where(block: false): it => box(
  fill: rgb("#f1f5f9"),
  inset: (x: 2.5pt, y: 0pt),
  outset: (y: 1.5pt),
  radius: 2pt,
  text(font: ("IBM Plex Mono", "Noto Sans Mono"), size: 8.5pt, fill: ink, it),
)

#set list(
  marker: text(fill: accent, size: 8pt)[•],
  body-indent: 0.6em,
  indent: 0.25em,
  spacing: 0.58em,
)

// Keep individual bullets intact across page breaks
#show list.item: set block(breakable: false)

#show heading.where(level: 1): it => {
  block(above: 0pt, below: 0.42em, sticky: true)[
    #set text(size: 22pt, weight: "bold", fill: ink, tracking: -0.02em)
    #it.body
  ]
}

#show heading.where(level: 2): it => {
  block(above: 1.45em, below: 0.7em, sticky: true, breakable: false)[
    #stack(
      spacing: 0.28em,
      text(size: 10.4pt, weight: "bold", fill: accent, tracking: 0.08em, upper(it.body)),
      line(length: 100%, stroke: 0.85pt + accent),
    )
  ]
}

#show heading.where(level: 3): it => {
  block(above: 1.25em, below: 0.35em, sticky: true, breakable: false)[
    #set text(size: 10.4pt, weight: "bold", fill: ink)
    #it.body
  ]
}

#show heading.where(level: 4): it => {
  block(above: 1em, below: 0.35em, sticky: true, breakable: false)[
    #set text(size: 9.4pt, weight: "semibold", fill: accent)
    #it.body
  ]
}

$body$
