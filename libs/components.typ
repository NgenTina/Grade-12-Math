#import "@preview/touying:0.8.1": *
#import themes.simple: *
#import "config.typ": colors, font-text, font-title

// Titled callout/theorem block with Khmer OS Muol title and Khmer OS Siemreap body
#let tblock(title: none, color: colors.primary, it) = block(
  width: 100%,
  breakable: false,
  above: 0.55em,
  below: 0.55em,
  stack(
    dir: ttb,
    spacing: 0pt,
    if title != none {
      block(
        fill: color,
        width: 100%,
        radius: (top: 0.35em),
        inset: (x: 0.7em, y: 0.7em),
        text(
          font: font-title,
          weight: "regular",
          fill: white,
          size: 0.9em,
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
      fill: color.lighten(92%),
      width: 100%,
      radius: if title != none { (bottom: 0.35em) } else { 0.35em },
      inset: (x: 0.7em, y: 0.7em),
      text(font: font-text, fill: colors.text, it),
    ),
  ),
)

// Section-divider slide when needed
#let custom-section-slide(section) = touying-slide-wrapper(self => {
  touying-slide(
    self: self,
    config: config-page(
      header: none,
      footer: none,
      margin: 0pt,
    ),
    {
      place(
        center + horizon,
        block(
          inset: (x: 0.7em, y: 0.9em),
          fill: colors.primary-light,
          stroke: (bottom: 3pt + colors.primary),
          radius: 0.4em,
          {
            set text(
              font: font-title,
              size: 1.9em,
              fill: colors.primary,
              weight: "regular",
            )
            utils.display-current-heading(level: 1)
          },
        ),
      )
    },
  )
})

// Double vertical bar `||` for undefined points in tables of variation (តារាងអថេរភាព)
#let dbar(height: 1.4em) = box(
  height: height,
  baseline: 25%,
  stack(
    dir: ltr,
    spacing: 2.2pt,
    line(angle: 90deg, length: height, stroke: 0.9pt + colors.text),
    line(angle: 90deg, length: height, stroke: 0.9pt + colors.text),
  ),
)

// Native vector coordinate-plane graph plotter for Grade 12 functions
#let plot-graph(
  width: 240pt,
  height: 195pt,
  x-domain: (-3.0, 5.0),
  y-domain: (-5.0, 5.0),
  curves: (),
  lines-list: (),
  points: (),
  x-ticks: (),
  y-ticks: (),
) = {
  let (xmin, xmax) = x-domain
  let (ymin, ymax) = y-domain
  let to-pt(x, y) = (
    (x - xmin) / (xmax - xmin) * width,
    (ymax - y) / (ymax - ymin) * height,
  )

  block(
    width: width,
    height: height,
    breakable: false,
    fill: rgb("#fafcfe"),
    stroke: 0.6pt + colors.border,
    radius: 4pt,
    clip: true,
    {
      // Subtle grid lines at integer ticks
      for xt in x-ticks {
        let (px, _) = to-pt(xt, 0)
        place(top + left, line(
          start: (px, 0pt),
          end: (px, height),
          stroke: 0.35pt + rgb("#e5eaf0"),
        ))
      }
      for yt in y-ticks {
        let (_, py) = to-pt(0, yt)
        place(top + left, line(
          start: (0pt, py),
          end: (width, py),
          stroke: 0.35pt + rgb("#e5eaf0"),
        ))
      }

      // Coordinate axes Ox and Oy
      if ymin <= 0 and ymax >= 0 {
        let (_, y0) = to-pt(0, 0)
        place(top + left, line(
          start: (0pt, y0),
          end: (width, y0),
          stroke: 0.85pt + rgb("#334155"),
        ))
        place(top + left, dx: width - 12pt, dy: y0 - 14pt, text(size: 10pt)[$x$])
      }
      if xmin <= 0 and xmax >= 0 {
        let (x0, _) = to-pt(0, 0)
        place(top + left, line(
          start: (x0, 0pt),
          end: (x0, height),
          stroke: 0.85pt + rgb("#334155"),
        ))
        place(top + left, dx: x0 + 4pt, dy: 2pt, text(size: 10pt)[$y$])
      }
      if xmin <= 0 and xmax >= 0 and ymin <= 0 and ymax >= 0 {
        let (x0, y0) = to-pt(0, 0)
        place(top + left, dx: x0 - 11pt, dy: y0 + 2pt, text(size: 9pt)[$O$])
      }

      // Tick marks and labels
      for xt in x-ticks {
        if xt != 0 {
          let (px, py) = to-pt(xt, 0)
          place(top + left, line(
            start: (px, py - 2.5pt),
            end: (px, py + 2.5pt),
            stroke: 0.7pt + rgb("#334155"),
          ))
          place(top + left, dx: px - 4pt, dy: py + 3pt, text(size: 8.5pt)[$#xt$])
        }
      }
      for yt in y-ticks {
        if yt != 0 {
          let (px, py) = to-pt(0, yt)
          place(top + left, line(
            start: (px - 2.5pt, py),
            end: (px + 2.5pt, py),
            stroke: 0.7pt + rgb("#334155"),
          ))
          place(top + left, dx: px - 14pt, dy: py - 5pt, text(size: 8.5pt)[$#yt$])
        }
      }

      // Asymptotes / helper lines: each item is (p1: (x1, y1), p2: (x2, y2), stroke: ...)
      for ln in lines-list {
        place(top + left, line(
          start: to-pt(ln.p1.at(0), ln.p1.at(1)),
          end: to-pt(ln.p2.at(0), ln.p2.at(1)),
          stroke: ln.at("stroke", default: (paint: colors.accent, thickness: 1pt, dash: "dashed")),
        ))
      }

      // Sampled function curves: each item is (fn: x => ..., range: (a, b), steps: 160, stroke: ...)
      for c in curves {
        let (a, b) = c.at("range", default: x-domain)
        let steps = c.at("steps", default: 160)
        let st = c.at("stroke", default: 1.6pt + colors.primary)
        let fn = c.fn
        let segs = ()
        let cur = ()
        for i in range(steps + 1) {
          let xv = a + (b - a) * (i / steps)
          let yv = (fn)(xv)
          if yv >= ymin - 0.5 and yv <= ymax + 0.5 {
            cur.push(to-pt(xv, yv))
          } else {
            if cur.len() >= 2 { segs.push(cur) }
            cur = ()
          }
        }
        if cur.len() >= 2 { segs.push(cur) }
        for seg in segs {
          place(top + left, curve(
            stroke: st,
            curve.move(seg.first()),
            ..seg.slice(1).map(p => curve.line(p)),
          ))
        }
      }

      // Notable points: each item is (x: ..., y: ..., label: [...], dx: ..., dy: ..., color: ...)
      for pt in points {
        let (px, py) = to-pt(pt.x, pt.y)
        let col = pt.at("color", default: colors.accent)
        place(top + left, dx: px - 2.5pt, dy: py - 2.5pt, circle(
          radius: 2.5pt,
          fill: col,
          stroke: 0.6pt + white,
        ))
        if "label" in pt {
          place(
            top + left,
            dx: px + pt.at("dx", default: 4pt),
            dy: py + pt.at("dy", default: -11pt),
            text(size: 9pt, fill: col, pt.label),
          )
        }
      }
    },
  )
}

// Clean, calm variation table for student review
#let var-table(..args) = {
  set text(size: 13.5pt)
  table(
    stroke: 0.65pt + colors.border,
    align: center + horizon,
    inset: (x: 7pt, y: 5.5pt),
    fill: (_, y) => if y == 0 { rgb("#f8fafc") } else { white },
    ..args,
  )
}

// === For Only BacII === //

// Clean, calm variation table for student review
#let var-table(..args) = {
  set text(size: 13.5pt)
  table(
    stroke: 0.65pt + colors.border,
    align: center + horizon,
    inset: (x: 7pt, y: 5.5pt),
    fill: (_, y) => if y == 0 { rgb("#f8fafc") } else { white },
    ..args,
  )
}

// Simple boxed final answer (like a neat notebook / official grading key box)
#let ans-box(body) = box(
  inset: (x: 0.55em, y: 0.38em),
  baseline: 20%,
  fill: rgb("#f8fafc"),
  stroke: 0.85pt + colors.primary,
  radius: 2pt,
  body,
)

// Friendly, understated sub-section title (no heavy colored banner)
#let q-head(body) = block(
  width: 100%,
  above: 0.2em,
  below: 0.45em,
  inset: (bottom: 0.22em),
  stroke: (bottom: 0.7pt + colors.border),
  text(font: font-text, fill: colors.primary, size: 1.02em, body),
)

// Quiet 2-column layout with a light vertical rule spanning only the row height
#let two-col(left-width: 1fr, right-width: 1fr, gutter: 1.0em, left-body, right-body) = grid(
  columns: (left-width, right-width),
  inset: (x, _) => if x == 0 { (right: gutter) } else { (left: gutter) },
  grid.vline(x: 1, stroke: 0.6pt + colors.border),
  left-body,
  right-body,
)
