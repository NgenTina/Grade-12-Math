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

// === BacII & Shared Layout Helpers === //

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

// === Variation Table (តារាងអថេរភាព — tkz-tab style with project palette) === //

#let var-top(val, fp: none, stem: false) = (
  kind: "point",
  pos: "top",
  val: val,
  fp: fp,
  stem: stem,
)

#let var-bot(val, fp: none, stem: false) = (
  kind: "point",
  pos: "bottom",
  val: val,
  fp: fp,
  stem: stem,
)

#let var-max(val, fp: [$0$], stem: true) = (
  kind: "point",
  pos: "top",
  val: val,
  fp: fp,
  stem: stem,
)

#let var-min(val, fp: [$0$], stem: true) = (
  kind: "point",
  pos: "bottom",
  val: val,
  fp: fp,
  stem: stem,
)

#let var-mid(val, fp: [$0$], stem: true) = (
  kind: "point",
  pos: "mid",
  val: val,
  fp: fp,
  stem: stem,
)

#let var-asym(
  left-top: none,
  left-bot: none,
  right-top: none,
  right-bot: none,
) = (
  kind: "asym",
  left: if left-top != none {
    (pos: "top", val: left-top)
  } else if left-bot != none {
    (pos: "bottom", val: left-bot)
  } else {
    none
  },
  right: if right-top != none {
    (pos: "top", val: right-top)
  } else if right-bot != none {
    (pos: "bottom", val: right-bot)
  } else {
    none
  },
)

#let variation-table(
  x: (),
  signs: (),
  f: (),
  x-label: [$x$],
  fp-label: [$f'(x)$],
  f-label: [$f(x)$],
  width: 100%,
  font-size: 13.5pt,
  x-height: 25pt,
  fp-height: 23pt,
  f-height: 46pt,
) = {
  set text(size: font-size, fill: colors.text)

  block(width: width, breakable: false, {
    layout(avail => context {
      let n = x.len()
      let total-w = avail.width

      let border-col = rgb("#8fa6bf")
      let frame-stroke = 0.75pt + border-col
      let stem-stroke = 0.6pt + rgb("#64748b")
      let dbar-stroke = 0.75pt + rgb("#334155")
      let dbar-gap = 2.4pt
      let dbar-half = dbar-gap / 2
      let arrow-col = colors.primary
      let arrow-stroke = 0.8pt + arrow-col
      let header-fill = colors.primary-light
      let label-col-fill = rgb("#f8fafc")

      let m-xl = measure(x-label)
      let m-fpl = measure(fp-label)
      let m-fl = measure(f-label)
      let label-w = calc.max(m-xl.width, m-fpl.width, m-fl.width) + 16pt
      let canvas-w = total-w - label-w

      let x-measures = x.map(it => measure(it))
      let max-fh = 0pt
      for node in f {
        if node.kind == "point" {
          let sz = measure(node.val)
          if sz.height > max-fh { max-fh = sz.height }
        } else {
          if node.left != none {
            let sz = measure(node.left.val)
            if sz.height > max-fh { max-fh = sz.height }
          }
          if node.right != none {
            let sz = measure(node.right.val)
            if sz.height > max-fh { max-fh = sz.height }
          }
        }
      }

      let has-x-stem = range(n).any(i => f.at(i).kind == "point" and f.at(i).stem)
      let hx = calc.max(
        x-height,
        x-measures.fold(0pt, (acc, m) => calc.max(acc, m.height)) + (if has-x-stem { 13pt } else { 10pt }),
      )
      let hfp = fp-height
      let hf = calc.max(f-height, max-fh * 2 + 16pt)

      let y1 = hx
      let y2 = hx + hfp
      let y3 = hx + hfp + hf

      let y-x-center = if has-x-stem { hx * 0.41 } else { hx * 0.5 }
      let y-fp-center = y1 + hfp * 0.5

      let f-y-center(pos, sz) = {
        let vpad = 4pt
        if pos == "top" {
          y2 + vpad + sz.height / 2
        } else if pos == "bottom" {
          y3 - vpad - sz.height / 2
        } else {
          y2 + hf * 0.5
        }
      }

      let edge-pad = 9pt
      let asym-edge-pad = 12pt

      let first-node = f.at(0)
      let wx0 = x-measures.at(0).width
      let x0-rel = if first-node.kind == "asym" {
        calc.max(wx0 / 2 + 7pt, asym-edge-pad)
      } else {
        let wf0 = measure(first-node.val).width
        calc.max(wx0, wf0) / 2 + edge-pad
      }
      let eff-left = if first-node.kind == "asym" and first-node.right != none {
        let w-r = measure(first-node.right.val).width
        x0-rel + dbar-half + 4.5pt + w-r / 2
      } else {
        x0-rel
      }

      let last-node = f.at(n - 1)
      let wxl = x-measures.at(n - 1).width
      let xl-rel = if last-node.kind == "asym" {
        canvas-w - calc.max(wxl / 2 + 7pt, asym-edge-pad)
      } else {
        let wfl = measure(last-node.val).width
        canvas-w - (calc.max(wxl, wfl) / 2 + edge-pad)
      }
      let eff-right = if last-node.kind == "asym" and last-node.left != none {
        let w-l = measure(last-node.left.val).width
        xl-rel - dbar-half - 4.5pt - w-l / 2
      } else {
        xl-rel
      }

      let xs = range(n).map(i => {
        if i == 0 {
          label-w + x0-rel
        } else if i == n - 1 {
          label-w + xl-rel
        } else {
          label-w + eff-left + (eff-right - eff-left) * (i / (n - 1))
        }
      })

      let place-centered(cx, cy, body, sz) = {
        place(top + left, dx: cx - sz.width / 2, dy: cy - sz.height / 2, body)
      }

      let draw-arrow(c1, sz1, c2, sz2) = {
        let (cx1, cy1) = c1
        let (cx2, cy2) = c2
        let dx = cx2 - cx1
        let dy = cy2 - cy1
        let pad-x = 4.5pt
        let pad-y = 2.4pt

        let hw1 = sz1.width / 2 + pad-x
        let hh1 = sz1.height / 2 + pad-y
        let hw2 = sz2.width / 2 + pad-x
        let hh2 = sz2.height / 2 + pad-y

        let adx = calc.abs(dx)
        let ady = calc.abs(dy)

        let tx1 = if adx > 0.01pt { hw1 / adx } else { 999.0 }
        let ty1 = if ady > 0.01pt { hh1 / ady } else { 999.0 }
        let t1 = calc.min(tx1, ty1)

        let tx2 = if adx > 0.01pt { hw2 / adx } else { 999.0 }
        let ty2 = if ady > 0.01pt { hh2 / ady } else { 999.0 }
        let t2 = calc.min(tx2, ty2)

        if t1 + t2 < 0.92 {
          let x1 = cx1 + t1 * dx
          let y1-pt = cy1 + t1 * dy
          let x2 = cx2 - t2 * dx
          let y2-pt = cy2 - t2 * dy

          let sdx = (x2 - x1) / 1pt
          let sdy = (y2-pt - y1-pt) / 1pt
          let slen = calc.sqrt(sdx * sdx + sdy * sdy)

          if slen > 6.0 {
            let ux = sdx / slen
            let uy = sdy / slen
            let nx = -uy
            let ny = ux

            let hlen = 5.4
            let hwid = 2.05
            let notch = 1.35

            let shaft-end = (
              (x2 / 1pt - (hlen - notch * 0.5) * ux) * 1pt,
              (y2-pt / 1pt - (hlen - notch * 0.5) * uy) * 1pt,
            )
            let tip = (x2, y2-pt)
            let wl = ((x2 / 1pt - hlen * ux + hwid * nx) * 1pt, (y2-pt / 1pt - hlen * uy + hwid * ny) * 1pt)
            let nc = ((x2 / 1pt - (hlen - notch) * ux) * 1pt, (y2-pt / 1pt - (hlen - notch) * uy) * 1pt)
            let wr = ((x2 / 1pt - hlen * ux - hwid * nx) * 1pt, (y2-pt / 1pt - hlen * uy - hwid * ny) * 1pt)

            place(top + left, line(start: (x1, y1-pt), end: shaft-end, stroke: arrow-stroke))
            place(top + left, curve(
              fill: arrow-col,
              stroke: none,
              curve.move(tip),
              curve.line(wl),
              curve.line(nc),
              curve.line(wr),
              curve.close(),
            ))
          }
        }
      }

      block(
        width: total-w,
        height: y3,
        fill: white,
        stroke: frame-stroke,
        radius: 1.5pt,
        clip: true,
        {
          place(top + left, rect(width: total-w, height: hx, fill: header-fill, stroke: none))
          place(top + left, dy: hx, rect(width: label-w, height: y3 - hx, fill: label-col-fill, stroke: none))

          place(top + left, line(start: (0pt, y1), end: (total-w, y1), stroke: frame-stroke))
          place(top + left, line(start: (0pt, y2), end: (total-w, y2), stroke: frame-stroke))
          place(top + left, line(start: (label-w, 0pt), end: (label-w, y3), stroke: frame-stroke))

          let lbl-col-text(body) = text(fill: colors.primary, body)
          place-centered(label-w / 2, y-x-center, lbl-col-text(x-label), m-xl)
          place-centered(label-w / 2, y-fp-center, lbl-col-text(fp-label), m-fpl)
          place-centered(label-w / 2, y2 + hf / 2, lbl-col-text(f-label), m-fl)

          let in-anchors = ()
          let out-anchors = ()

          for i in range(n) {
            let xi = xs.at(i)
            let xm = x-measures.at(i)
            let node = f.at(i)

            place-centered(xi, y-x-center, x.at(i), xm)

            if node.kind == "asym" {
              place(top + left, line(start: (xi - dbar-half, y1), end: (xi - dbar-half, y3), stroke: dbar-stroke))
              place(top + left, line(start: (xi + dbar-half, y1), end: (xi + dbar-half, y3), stroke: dbar-stroke))

              if node.left != none {
                let sz = measure(node.left.val)
                let cx = xi - dbar-half - 4.5pt - sz.width / 2
                let cy = f-y-center(node.left.pos, sz)
                place-centered(cx, cy, node.left.val, sz)
                in-anchors.push((c: (cx, cy), sz: sz))
              } else {
                in-anchors.push(none)
              }

              if node.right != none {
                let sz = measure(node.right.val)
                let cx = xi + dbar-half + 4.5pt + sz.width / 2
                let cy = f-y-center(node.right.pos, sz)
                place-centered(cx, cy, node.right.val, sz)
                out-anchors.push((c: (cx, cy), sz: sz))
              } else {
                out-anchors.push(none)
              }
            } else {
              let fsz = measure(node.val)
              let fcy = f-y-center(node.pos, fsz)
              place-centered(xi, fcy, node.val, fsz)

              in-anchors.push((c: (xi, fcy), sz: fsz))
              out-anchors.push((c: (xi, fcy), sz: fsz))

              if node.fp != none {
                if node.fp == "dbar" {
                  place(top + left, line(start: (xi - dbar-half, y1), end: (xi - dbar-half, y2), stroke: dbar-stroke))
                  place(top + left, line(start: (xi + dbar-half, y1), end: (xi + dbar-half, y2), stroke: dbar-stroke))
                } else {
                  let fpsz = measure(node.fp)
                  place-centered(xi, y-fp-center, node.fp, fpsz)

                  if node.stem {
                    let s1-top = y-x-center + calc.max(xm.height / 2, 4.5pt) + 2pt
                    let s1-bot = y-fp-center - fpsz.height / 2 - 2pt
                    if s1-bot > s1-top {
                      place(top + left, line(start: (xi, s1-top), end: (xi, s1-bot), stroke: stem-stroke))
                    }

                    let s2-top = y-fp-center + fpsz.height / 2 + 2pt
                    let s2-bot = if node.pos == "top" { y2 } else { fcy - fsz.height / 2 - 2.5pt }
                    if s2-bot > s2-top {
                      place(top + left, line(start: (xi, s2-top), end: (xi, s2-bot), stroke: stem-stroke))
                    }
                  }
                }
              } else if node.stem {
                let s-top = y-x-center + calc.max(xm.height / 2, 4.5pt) + 2pt
                let s-bot = fcy - fsz.height / 2 - 2.5pt
                if s-bot > s-top {
                  place(top + left, line(start: (xi, s-top), end: (xi, s-bot), stroke: stem-stroke))
                }
              }
            }
          }

          for k in range(n - 1) {
            if k < signs.len() and signs.at(k) != none {
              let s-body = signs.at(k)
              let s-sz = measure(s-body)
              let sx-left = if f.at(k).kind == "asym" { xs.at(k) + dbar-half } else { xs.at(k) }
              let sx-right = if f.at(k + 1).kind == "asym" { xs.at(k + 1) - dbar-half } else { xs.at(k + 1) }
              place-centered((sx-left + sx-right) / 2, y-fp-center, s-body, s-sz)
            }

            let src = out-anchors.at(k)
            let dst = in-anchors.at(k + 1)
            if src != none and dst != none {
              draw-arrow(src.c, src.sz, dst.c, dst.sz)
            }
          }
        },
      )
    })
  })
}

// Unified table helper: renders tkz-tab variation table when called with `x:` & `f:`,
// or clean numeric/value table when called with standard `table` arguments.
#let var-table(..args) = {
  let named = args.named()
  if "x" in named and "f" in named {
    variation-table(..args)
  } else {
    set text(size: 13.5pt)
    table(
      stroke: 0.65pt + rgb("#8fa6bf"),
      align: center + horizon,
      inset: (x: 7pt, y: 5.5pt),
      fill: (_, y) => if y == 0 { colors.primary-light } else { white },
      ..args,
    )
  }
}