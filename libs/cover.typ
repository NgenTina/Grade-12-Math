#import "config.typ": colors, font-text, font-title, meta, setup-fonts

#let cover-slide() = page(
  paper: "presentation-16-9",
  margin: (x: 2.4cm, y: 1.4cm),
  header: none,
  footer: none,
)[
  #show: setup-fonts
  #set text(size: 18pt)
  #set align(center + horizon)

  #block(width: 100%, breakable: false)[
    #text(font: font-text, size: 1.15em, fill: colors.primary, meta.course)
    #v(0.25em)
    #text(font: font-text, size: 0.95em, fill: colors.muted, meta.purpose)

    #v(0.75em)
    #block(
      width: 100%,
      inset: (y: 1.5em, x: 1em),
      fill: colors.primary-light,
      stroke: (left: 4pt + colors.primary, right: 4pt + colors.primary),
      radius: 0.35em,
    )[
      #text(
        font: font-title,
        size: 1.65em,
        weight: "regular",
        fill: colors.primary,
        meta.title,
      )
      #v(0.35em)
      #text(font: font-text, size: 1.0em, fill: colors.muted, meta.subtitle)
    ]

    #v(0.8em)
    #text(font: font-text, size: 1.0em, fill: colors.text, meta.author)
    #v(0.25em)
    #text(font: font-text, size: 0.82em, fill: colors.muted, meta.email)
    #v(0.45em)
    #text(font: font-text, size: 0.88em, fill: colors.muted, meta.date)
  ]
]
