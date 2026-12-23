#import "@preview/touying:0.8.1": *
#import themes.simple: *
#import "config.typ": colors, font-text, font-title

// Titled callout/theorem block with Khmer OS Muol title and Khmer OS Siemreap body
#let tblock(title: none, color: colors.primary, it) = block(
  width: 100%,
  breakable: false,
  above: 0.75em,
  below: 0.75em,
  stack(
    dir: ttb,
    spacing: 0pt,
    if title != none {
      block(
        fill: color,
        width: 100%,
        radius: (top: 0.35em),
        inset: (x: 0.75em, y: 0.45em),
        text(
          font: font-title,
          weight: "regular",
          fill: white,
          size: 0.95em,
          title,
        ),
      )
    },
    if title != none {
      rect(
        fill: gradient.linear(color, color.lighten(88%), angle: 90deg),
        width: 100%,
        height: 3pt,
      )
    },
    block(
      fill: color.lighten(90%),
      width: 100%,
      radius: if title != none { (bottom: 0.35em) } else { 0.35em },
      inset: (x: 0.75em, y: 0.55em),
      text(font: font-text, fill: colors.text, it),
    ),
  ),
)

// Section-divider slide when needed
#let custom-section-slide(section) = touying-slide-wrapper(self => {
  touying-slide(
    self: self,
    config: (
      header: none,
      footer: none,
      page: (margin: 0pt),
    ),
    {
      place(
        center + horizon,
        {
          set text(
            font: font-title,
            size: 2.2em,
            fill: colors.primary,
            weight: "regular",
          )
          utils.display-current-heading(level: 1)
        },
      )
    },
  )
})