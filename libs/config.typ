#let font-text = ("Khmer OS Siemreap",)
#let font-title = ("Khmer OS Muol", "Khmer OS Siemreap")
#let font-math = ("New Computer Modern Math", "Khmer OS Siemreap")

#let colors = (
  primary: rgb("#1f4e79"),
  primary-dark: rgb("#143554"),
  primary-light: rgb("#edf3f9"),
  accent: rgb("#c62828"),
  text: rgb("#1a1a1a"),
  muted: rgb("#555555"),
  border: rgb("#cbd5e1"),
)

#let meta = (
  course: [គណិតវិទ្យាថ្នាក់ទី១២],
  title: [គំនិតគណិតថ្នាក់ទី ១២],
  purpose: [វិញ្ញាសារៀបរៀងតាមមេរៀន],
  subtitle: [មេរៀន និងលំហាត់គណិតវិទ្យា],
  author: [ង៉េន ទីណា],
  email: [ngentina12345\@gmail.com],
  date: [២០២៧-០១-០៤],
  short-title: [គណិតវិទ្យាថ្នាក់ទី១២],
)

// Reusable typography setup (must be applied via `#show: setup-fonts`)
#let setup-fonts(doc) = {
  set text(
    font: font-text,
    fill: colors.text,
    lang: "km",
    region: "KH",
    weight: "regular",
  )
  set par(
    leading: 0.55em,
    spacing: 0.85em,
  )
  set list(
    indent: 0.6em,
    body-indent: 0.5em,
    spacing: 0.65em,
    marker: text(fill: colors.primary, [•]),
  )
  set enum(
    indent: 0.6em,
    body-indent: 0.5em,
    spacing: 0.65em,
    numbering: n => text(fill: colors.primary, str(n) + "."),
  )

  show math.equation: set text(font: font-math)
  show math.equation.where(block: true): set block(above: 0.65em, below: 0.65em)

  // Khmer OS Siemreap only ships regular weight (400); keep regular weight
  // so Khmer subscripts shape cleanly and emphasize strong text with color.
  show strong: set text(font: font-text, weight: "regular", fill: colors.primary)
  show emph: set text(font: font-text)

  // Any inline/nested headings (e.g. === inside a slide) use Khmer OS Muol
  show heading: it => block(
    above: 0.85em,
    below: 0.45em,
    text(
      font: font-title,
      weight: "regular",
      fill: colors.primary,
      size: if it.level == 1 { 1.3em } else if it.level == 2 { 1.15em } else { 1.05em },
      it.body,
    ),
  )

  doc
}
