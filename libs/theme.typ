#import "@preview/touying:0.8.1": *
#import themes.simple: *
#import "config.typ": colors, font-text, font-title, meta, setup-fonts

#import "/libs/components.typ": custom-section-slide

#let theme-setup = simple-theme.with(
  aspect-ratio: "16-9",
  primary: colors.primary,
  header: self => block(
    width: 100%,
    inset: (bottom: 0.35em),
    stroke: (bottom: 0.5pt + colors.border),
    components.left-and-right(
      text(font: font-text, fill: colors.muted)[
        #meta.course ៖ #context {
          let h1 = utils.current-heading(level: 1)
          if h1 != none { h1.body } else { "" }
        }
      ],
      context {
        let h1 = utils.current-heading(level: 1)
        let cur = utils.current-heading(depth: self.slide-level)
        if h1 != none and cur != none and h1.body != cur.body {
          text(font: font-text, fill: colors.primary, h1.body)
        }
      },
    ),
  ),
  header-right: none,
  footer: none,
  footer-right: context text(font: font-text, fill: colors.muted)[
    #utils.slide-counter.display() / #utils.last-slide-number
  ],
  subslide-preamble: self => context {
    let cur = utils.current-heading(depth: self.slide-level)
    if cur != none {
      block(
        width: 100%,
        below: 0.8em,
        inset: (bottom: 0.35em),
        stroke: (bottom: 1.5pt + colors.primary.lighten(60%)),
        text(
          font: font-title,
          size: 1.25em,
          weight: "regular",
          fill: colors.primary,
          utils.display-current-heading(depth: self.slide-level),
        ),
      )
    }
  },
  config-colors(
    primary: colors.primary,
    neutral-light: colors.muted,
    neutral-lightest: rgb("#ffffff"),
    neutral-darkest: colors.text,
  ),
  config-info(
    title: meta.title,
    subtitle: meta.subtitle,
    author: meta.author,
    date: meta.date,
    short-title: meta.short-title,
  ),
  config-common(
    slide-level: 2,
    new-section-slide-fn: custom-section-slide,
    show-strong-with-alert: false,
  ),
  config-page(
    margin: (top: 3.1em, bottom: 2em, x: 2.2em),
    header-ascent: 35%,
  ),
  config-methods(
    init: (self: none, body) => {
      show: setup-fonts
      set text(size: 19pt)
      show footnote.entry: set text(size: 0.65em)
      body
    },
    alert: (self: none, it) => text(fill: colors.accent, it),
  ),
)