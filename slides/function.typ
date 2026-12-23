#import "@preview/touying:0.8.1": *
#import "/libs/config.typ": colors, font-text, font-title
#import "/libs/components.typ": *

// Helper for clean compact variation tables
#let var-table(..args) = {
  set text(size: 13.5pt)
  table(
    stroke: 0.7pt + colors.border,
    align: center + horizon,
    inset: (x: 6pt, y: 5pt),
    fill: (_, y) => if y == 0 { colors.primary-light } else { white },
    ..args,
  )
}

= ទ្រឹស្តីសិក្សាអនុគមន៍

== មាតិកាមេរៀន (ថ្នាក់ទី១២)

#set text(size: 16.5pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.4em,
  [
    #tblock(title: [ផ្នែកទី ១ ៖ មូលដ្ឋានគ្រឹះនៃការសិក្សាអនុគមន៍])[
      + ដែនកំណត់ និងភាពគូ-សេសនៃអនុគមន៍
      + លីមីតចុងដែនកំណត់ និងអាស៊ីមតូត (ឈរ ដេក ទ្រេត)
      + ដេរីវេទី១ ទិសដៅអថេរភាព ចំណុចបរមា និងបន្ទាត់ប៉ះ
      + ដេរីវេទី២ ភាពប៉ោង-ផត ចំណុចរបត់ អ័ក្សឆ្លុះ និងផ្ចិតឆ្លុះ
      + ប្លង់ទូទៅសម្រាប់សិក្សា និងសង់ក្រាបអនុគមន៍ (៧ ជំហាន)
    ]
  ],
  [
    #tblock(title: [ផ្នែកទី ២ ៖ ប្រភេទអនុគមន៍ក្នុងវិញ្ញាសាបាក់ឌុប], color: colors.accent)[
      6. អនុគមន៍សនិទាន (ទ្រឹស្តី តារាងអថេរភាព និងក្រាប)
      7. អនុគមន៍អិចស្ប៉ូណង់ស្យែល $y = e^(u(x))$
      8. អនុគមន៍លោការីតនេពែរ $y = ln[u(x)]$
      9. ការបកស្រាយក្រាបដោះស្រាយសមីការ $f(x) = m$
      10. លំហាត់អនុវត្តន៍តាមទម្រង់ប្រឡងបាក់ឌុប
    ]
  ],
)

== ១. ដែនកំណត់ និងភាពគូ-សេសនៃអនុគមន៍

#set text(size: 16pt)
#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 1.2em,
  [
    #tblock(title: [ដែនកំណត់នៃអនុគមន៍ (D)])[
      *ដែនកំណត់* $D$ គឺជាសំណុំគ្រប់តម្លៃ $x in RR$ ដែលធ្វើឱ្យ $f(x)$ មានន័យ៖
      - *អនុគមន៍ពហុធា* $P(x)$ ៖ $D = RR = (-infinity, +infinity)$
      - *អនុគមន៍សនិទាន* $f(x) = (P(x)) / (Q(x))$ ៖ កំណត់កាលណា $Q(x) != 0$
      - *អនុគមន៍រ៉ាឌីកាល់* $f(x) = sqrt(u(x))$ ៖ កំណត់កាលណា $u(x) >= 0$
      - *អនុគមន៍លោការីតនេពែរ* $f(x) = ln[u(x)]$ ៖ កំណត់កាលណា $u(x) > 0$
      - *អនុគមន៍អិចស្ប៉ូណង់ស្យែល* $f(x) = e^(u(x))$ ៖ កំណត់តាមដែនកំណត់នៃ $u(x)$
    ]
  ],
  [
    #tblock(title: [ភាពគូ និងភាពសេសនៃអនុគមន៍])[
      ឧបមាថា $D$ ជាដែនកំណត់ឆ្លុះ ($forall x in D => -x in D$)៖
      - *អនុគមន៍គូ* ៖ $f(-x) = f(x)$ \
        $=>$ ក្រាប $(C)$ ឆ្លុះធៀបនឹងអ័ក្សអរដោនេ $(O y)$។
      - *អនុគមន៍សេស* ៖ $f(-x) = -f(x)$ \
        $=>$ ក្រាប $(C)$ ឆ្លុះធៀបនឹងគល់តម្រុយ $O(0, 0)$។
    ]
    *សម្គាល់៖* ចំពោះអនុគមន៍គូ ឬសេស គេអាចសិក្សាតែលើ $D inter [0, +infinity)$ រួចទាញរកក្រាបទាំងមូលតាមលក្ខណៈឆ្លុះ។
  ],
)

== ២. លីមីត និងអាស៊ីមតូតនៃក្រាបអនុគមន៍

#set text(size: 15.5pt)
#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 1.2em,
  [
    - *អាស៊ីមតូតឈរ* ៖ បើ $lim_(x -> a^-) f(x) = plus.minus infinity$ ឬ $lim_(x -> a^+) f(x) = plus.minus infinity$ \
      នោះបន្ទាត់ឈរ $x = a$ ជាអាស៊ីមតូតឈរនៃក្រាប $(C)$។
    - *អាស៊ីមតូតដេក* ៖ បើ $lim_(x -> plus.minus infinity) f(x) = b$ ($b in RR$) \
      នោះបន្ទាត់ដេក $y = b$ ជាអាស៊ីមតូតដេកនៃក្រាប $(C)$ ត្រង់ #box[$plus.minus infinity$។]
    - *អាស៊ីមតូតទ្រេត* ៖ បើ $lim_(x -> plus.minus infinity) [f(x) - (a x + b)] = 0$ ($a != 0$) \
      នោះបន្ទាត់ $(Delta): y = a x + b$ ជាអាស៊ីមតូតទ្រេតនៃ $(C)$។
  ],
  [
    #tblock(title: [រូបមន្តរកមេគុណអាស៊ីមតូតទ្រេត])[
      បើមិនអាចបំបែក $f(x) = a x + b + phi(x)$ ដោយផ្ទាល់៖
      $ a = lim_(x -> plus.minus infinity) (f(x)) / x, quad b = lim_(x -> plus.minus infinity) [f(x) - a x] $
    ]
    #tblock(title: [ទីតាំងធៀបរវាងក្រាប (C) និង (Δ)], color: colors.accent)[
      សិក្សាសញ្ញានៃផលដក $d(x) = f(x) - (a x + b)$៖
      - $d(x) > 0 => (C)$ ស្ថិតនៅ *លើ* បន្ទាត់ $(Delta)$
      - $d(x) < 0 => (C)$ ស្ថិតនៅ *ក្រោម* បន្ទាត់ $(Delta)$
      - $d(x) = 0 => (C)$ *កាត់* បន្ទាត់ $(Delta)$
    ]
  ],
)

== ៣. ដេរីវេទី១ ទិសដៅអថេរភាព និងចំណុចបរមា

#set text(size: 15.5pt)
#grid(
  columns: (1.05fr, 1fr),
  column-gutter: 1.2em,
  [
    #tblock(title: [ទិសដៅអថេរភាពលើចន្លោះ I])[
      ឱ្យអនុគមន៍ $f$ មានដេរីវេលើចន្លោះបើក $I$៖
      - បើ $f'(x) > 0, forall x in I => f$ *កើនដាច់ខាត* លើ $I$
      - បើ $f'(x) < 0, forall x in I => f$ *ចុះដាច់ខាត* លើ $I$
      - បើ $f'(x) = 0, forall x in I => f$ *ជាអនុគមន៍ថេរ* លើ $I$
    ]
    #tblock(title: [សមីការបន្ទាត់ប៉ះក្រាប (C)])[
      បន្ទាត់ប៉ះ $(T)$ នឹងក្រាប $(C)$ ត្រង់ចំណុច $M_0(x_0, f(x_0))$៖
      $ (T) : y = f'(x_0)(x - x_0) + f(x_0) $
    ]
  ],
  [
    #tblock(title: [ចំណុចបរមាធៀបនៃអនុគមន៍], color: colors.accent)[
      បើ $f'(x_0) = 0$ ហើយ $f'(x)$ *ប្ដូរសញ្ញា* ពេលឆ្លងកាត់ $x_0$៖
      - ប្ដូរពី $(+)$ ទៅ $(-)$ $=>$ មាន *អតិបរមាធៀប* \
        $y_("max") = f(x_0)$ ត្រង់ $x = x_0$។
      - ប្ដូរពី $(-)$ ទៅ $(+)$ $=>$ មាន *អប្បបរមាធៀប* \
        $y_("min") = f(x_0)$ ត្រង់ $x = x_0$។
    ]
    *ចំណាំ៖* បើ $f'(x_0) = 0$ តែ $f'(x)$ *មិនប្ដូរសញ្ញា* (ឧទាហរណ៍ $f(x) = x^3$ ត្រង់ $x_0 = 0$) នោះ $f$ គ្មានបរមាត្រង់ $x_0$ ទេ។
  ],
)

== ៤. ភាពប៉ោង-ផត ចំណុចរបត់ និងភាពឆ្លុះនៃក្រាប

#set text(size: 15.5pt)
#grid(
  columns: (1fr, 1.08fr),
  column-gutter: 1.2em,
  [
    #tblock(title: [ដេរីវេទី២ និងចំណុចរបត់])[
      ឱ្យ $f$ មានដេរីវេទី២ $f''(x)$ លើចន្លោះ $I$៖
      - $f''(x) > 0 =>$ ក្រាប $(C)$ *ផតលើ* (បែរមុខឡើងលើ $union$)
      - $f''(x) < 0 =>$ ក្រាប $(C)$ *ផតក្រោម* (បែរមុខចុះក្រោម $inter$)
      - បើ $f''(x_0) = 0$ ហើយ $f''(x)$ ប្ដូរសញ្ញាត្រង់ $x_0$ នោះចំណុច $I(x_0, f(x_0))$ ជា *ចំណុចរបត់* នៃក្រាប $(C)$។
    ]
  ],
  [
    #tblock(title: [អ័ក្សឆ្លុះ និងផ្ចិតឆ្លុះនៃក្រាប (C)], color: colors.accent)[
      - *អ័ក្សឆ្លុះ* ៖ បន្ទាត់ $x = a$ ជាអ័ក្សឆ្លុះនៃ $(C)$ លុះត្រាតែគ្រប់ $x in D$ នោះ $(2a - x) in D$ និង៖
        $ f(2a - x) = f(x) $
      - *ផ្ចិតឆ្លុះ* ៖ ចំណុច $I(a, b)$ ជាផ្ចិតឆ្លុះនៃ $(C)$ លុះត្រាតែគ្រប់ $x in D$ នោះ $(2a - x) in D$ និង៖
        $ f(2a - x) + f(x) = 2b $
    ]
  ],
)

== ៥. ប្លង់ទូទៅសម្រាប់សិក្សា និងសង់ក្រាបអនុគមន៍

#set text(size: 15.8pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.3em,
  [
    + *រកដែនកំណត់ $D$* ៖ កំណត់លក្ខខណ្ឌមានន័យនៃ $f(x)$ និងពិនិត្យភាពគូ ឬសេស (បើមាន)។
    + *លីមីត និងអាស៊ីមតូត* ៖ គណនាលីមីតត្រង់ចុងដែនកំណត់ ទាញរកអាស៊ីមតូត (ឈរ ដេក ទ្រេត) និងសិក្សាទីតាំងធៀប។
    + *គណនាដេរីវេ $f'(x)$* ៖ ដោះស្រាយសមីការ $f'(x) = 0$ និងសិក្សាសញ្ញារបស់ $f'(x)$ លើ $D$។
    + *តារាងអថេរភាព* ៖ សន្និដ្ឋានទិសដៅអថេរភាព រកតម្លៃបរមា និងគូសតារាងអថេរភាពពេញលេញ។
  ],
  [
    5. *លក្ខណៈពិសេសនៃក្រាប* ៖ រកចំណុចរបត់ ($f''(x) = 0$) សមីការបន្ទាត់ប៉ះ និងអ័ក្សឆ្លុះ ឬផ្ចិតឆ្លុះ។
    6. *ចំណុចប្រសព្វអ័ក្ស និងតារាងតម្លៃលេខ* ៖
      - ប្រសព្វអ័ក្ស $(O x)$ ៖ ដោះស្រាយ $f(x) = 0$
      - ប្រសព្វអ័ក្ស $(O y)$ ៖ គណនា $f(0)$ (បើ $0 in D$)
    7. *សង់ក្រាប $(C)$* ៖ គូសអាស៊ីមតូត បន្ទាត់ប៉ះ ចំណុចពិសេស រួចគូសខ្សែកោង $(C)$ ក្នុងតម្រុយអរតូណរមេ $(O, arrow(i), arrow(j))$។
  ],
)

= ប្រភេទអនុគមន៍ក្នុងវិញ្ញាសាបាក់ឌុប

== ៦.១ អនុគមន៍សនិទាន (ទម្រង់ជួបញឹកញាប់)

#set text(size: 15.5pt)
#grid(
  columns: (1fr, 1.08fr),
  column-gutter: 1.2em,
  [
    #tblock(title: [១. អនុគមន៍អូម៉ូក្រាហ្វិក (ដឺក្រេទី១ លើទី១)])[
      $ f(x) = (a x + b) / (c x + d) quad (c != 0, space a d - b c != 0) $
      - ដែនកំណត់ ៖ $D = RR without {-d / c}$
      - អាស៊ីមតូតឈរ $x = -d / c$ និងដេក $y = a / c$
      - ដេរីវេ ៖ $f'(x) = (a d - b c) / (c x + d)^2$ (គ្មានបរមា)
      - ផ្ចិតឆ្លុះ ៖ ចំណុចប្រសព្វអាស៊ីមតូត $I(-d / c, a / c)$
    ]
  ],
  [
    #tblock(title: [២. អនុគមន៍សនិទានដឺក្រេទី២ លើទី១], color: colors.accent)[
      $ f(x) = (a x^2 + b x + c) / (p x + q) = m x + n + r / (p x + q) $
      - ដែនកំណត់ ៖ $D = RR without {-q / p}$
      - អាស៊ីមតូតឈរ ៖ $x = -q / p$
      - អាស៊ីមតូតទ្រេត ៖ $(Delta) : y = m x + n$
      - ដេរីវេ ៖ $f'(x) = m - (r p) / (p x + q)^2$
      - ផ្ចិតឆ្លុះ ៖ ប្រសព្វរវាងអាស៊ីមតូតទាំងពីរ $I(-q / p, m(-q / p) + n)$
    ]
  ],
)

== ៦.២ ឧទាហរណ៍ទី១៖ សិក្សាអនុគមន៍សនិទាន (ភាគ ១)

#set text(size: 15pt)
*ប្រធាន៖* សិក្សាអថេរភាព និងសង់ក្រាប $(C)$ នៃអនុគមន៍ $f(x) = (x^2 - 2x + 2) / (x - 1)$។

#grid(
  columns: (1fr, 1.05fr),
  column-gutter: 1.2em,
  [
    - *១. ដែនកំណត់* ៖ $x - 1 != 0 => x != 1$ \
      ដូចនេះ $D = (-infinity, 1) union (1, +infinity)$។
    - *២. ទម្រង់កាណូនិច និងលីមីត* ៖ ចែកពហុធាបាន $f(x) = x - 1 + 1 / (x - 1)$
      - $lim_(x -> 1^-) f(x) = -infinity, space lim_(x -> 1^+) f(x) = +infinity => x = 1$ ជាអាស៊ីមតូតឈរ។
      - $lim_(x -> plus.minus infinity) f(x) = plus.minus infinity$ និង $lim_(x -> plus.minus infinity) [f(x) - (x - 1)] = 0$ \
        $=> (Delta): y = x - 1$ ជាអាស៊ីមតូតទ្រេត។
  ],
  [
    - *៣. ទីតាំងធៀប* ៖ $f(x) - (x - 1) = 1 / (x - 1)$
      - បើ $x > 1 => (C)$ នៅ *លើ* $(Delta)$ · បើ $x < 1 => (C)$ នៅ *ក្រោម* $(Delta)$។
    - *៤. ដេរីវេ និងបរមា* ៖
      $ f'(x) = 1 - 1 / (x - 1)^2 = (x(x - 2)) / (x - 1)^2 $
      $f'(x) = 0 <=> x = 0$ ឬ $x = 2$ (ព្រោះ $(x - 1)^2 > 0, forall x != 1$)៖
      - អតិបរមាធៀបត្រង់ $A(0, -2)$ · អប្បបរមាធៀបត្រង់ $B(2, 2)$។
      - ផ្ចិតឆ្លុះនៃក្រាប $(C)$ គឺ $I(1, 0)$ (ប្រសព្វរវាង $x = 1$ និង $y = x - 1$)។
  ],
)

== ៦.៣ ឧទាហរណ៍ទី១៖ តារាងអថេរភាព និងក្រាប (C)

#set text(size: 14.5pt)
#grid(
  columns: (1.22fr, 1fr),
  column-gutter: 1em,
  [
    *តារាងអថេរភាពនៃ $f(x) = x - 1 + 1 / (x - 1)$ ៖*
    #v(0.2em)
    #var-table(
      columns: (2.4em, 1fr, auto, 1fr, auto, 1fr, auto, 1fr),
      [$x$], [$-infinity$], [$0$], [], [$1$], [], [$2$], [$+infinity$],
      [$f'(x)$], [$+$], [$0$], [$-$], [#dbar()], [$-$], [$0$], [$+$],
      [$f(x)$],
      [$ -infinity \ arrow.tr $],
      [$-2$],
      [$ arrow.br \ -infinity $],
      [#dbar(height: 2.8em)],
      [$ +infinity \ arrow.br $],
      [$2$],
      [$ arrow.tr \ +infinity $],
    )
    #v(0.3em)
    *ពិភាក្សាចំនួនឫសសមីការ $f(x) = m$ តាមប៉ារ៉ាម៉ែត្រ $m$ ៖*
    - $m < -2$ ឬ $m > 2$ ៖ បន្ទាត់ $y = m$ កាត់ $(C)$ ត្រង់ ២ ចំណុច (ឫស ២)
    - $m = -2$ ឬ $m = 2$ ៖ ប៉ះក្រាប $(C)$ (ឫសឌុប ១) · $-2 < m < 2$ ៖ គ្មានឫស
  ],
  [
    #align(center)[
      #plot-graph(
        width: 245pt,
        height: 205pt,
        x-domain: (-2.5, 4.5),
        y-domain: (-5.0, 5.0),
        x-ticks: (-2, -1, 1, 2, 3, 4),
        y-ticks: (-4, -2, 2, 4),
        lines-list: (
          (p1: (1, -5), p2: (1, 5), stroke: (paint: colors.accent, thickness: 1pt, dash: "dashed")),
          (p1: (-2.5, -3.5), p2: (4.5, 3.5), stroke: (paint: rgb("#0f766e"), thickness: 1pt, dash: "dashed")),
        ),
        curves: (
          (fn: x => x - 1 + 1 / (x - 1), range: (-2.5, 0.82), steps: 110),
          (fn: x => x - 1 + 1 / (x - 1), range: (1.18, 4.5), steps: 110),
        ),
        points: (
          (x: 0, y: -2, label: [$A(0,-2)$], dx: 6pt, dy: 4pt, color: colors.primary),
          (x: 2, y: 2, label: [$B(2,2)$], dx: -12pt, dy: -15pt, color: colors.primary),
          (x: 1, y: 0, label: [$I(1,0)$], dx: -36pt, dy: -14pt, color: colors.accent),
        ),
      )
      #v(0.2em)
      #text(size: 11.5pt, fill: colors.muted)[ក្រាប $(C)$ អាស៊ីមតូតឈរ $x = 1$ និងទ្រេត $y = x - 1$]
    ]
  ],
)

== ៧.១ អនុគមន៍អិចស្ប៉ូណង់ស្យែល (ទ្រឹស្តី និងរូបមន្តគោល)

#set text(size: 15.5pt)
#grid(
  columns: (1fr, 1.05fr),
  column-gutter: 1.2em,
  [
    #tblock(title: [លក្ខណៈគ្រឹះ និងរូបមន្តដេរីវេ])[
      - ដែនកំណត់នៃ $e^x$ គឺ $RR$ ហើយ *គ្រប់ $x in RR, space e^x > 0$ ជានិច្ច*
      - $e^0 = 1, quad e^1 = e approx 2.718, quad ln(e^x) = x$
      - $e^(a + b) = e^a dot e^b, quad e^(a - b) = e^a / e^b, quad (e^a)^r = e^(r a)$
      - *រូបមន្តដេរីវេ* ៖
        $ (e^x)' = e^x, quad (e^(u(x)))' = u'(x) e^(u(x)) $
    ]
  ],
  [
    #tblock(title: [លីមីតគោលសំខាន់ៗ (បំបាត់រាងមិនកំណត់)], color: colors.accent)[
      - លីមីតត្រង់ចុងដែនកំណត់ ៖
        $ lim_(x -> -infinity) e^x = 0, quad lim_(x -> +infinity) e^x = +infinity $
      - លីមីតប្រៀបធៀបកំណើន ($n in NN^*$) ៖
        $ lim_(x -> +infinity) (e^x) / x^n = +infinity, quad lim_(x -> -infinity) x^n e^x = 0 $
      - លីមីតត្រង់ $0$ ៖
        $ lim_(x -> 0) (e^x - 1) / x = 1 $
    ]
  ],
)

== ៧.២ ឧទាហរណ៍ទី២៖ សិក្សាអនុគមន៍អិចស្ប៉ូណង់ស្យែល

#set text(size: 14.5pt)
*ប្រធាន៖* សិក្សា និងសង់ក្រាប $(C)$ នៃអនុគមន៍ $f(x) = (x - 1)e^x + 1$ លើ $D = RR = (-infinity, +infinity)$។

#grid(
  columns: (1.18fr, 1fr),
  column-gutter: 1.1em,
  [
    - *លីមីត និងអាស៊ីមតូត* ៖
      - $lim_(x -> -infinity) (x e^x - e^x + 1) = 0 - 0 + 1 = 1 => y = 1$ ជាអាស៊ីមតូតដេកត្រង់ $-infinity$។
      - $lim_(x -> +infinity) f(x) = +infinity$ និង $lim_(x -> +infinity) (f(x)) / x = +infinity$ (មែកប៉ារ៉ាបូលទិស $O y$)។
    - *ដេរីវេ* ៖ $f'(x) = 1 dot e^x + (x - 1)e^x = x e^x$។ ដោយ $e^x > 0$ សញ្ញា $f'(x)$ តាម $x$ ($f(0) = 0$)។
    - *ចំណុចរបត់* ៖ $f''(x) = (x + 1)e^x = 0 <=> x = -1 => I(-1, 1 - 2 / e) approx (-1, 0.26)$។
    #v(0.15em)
    #var-table(
      columns: (2.6em, 1fr, auto, 1fr),
      [$x$], [$-infinity$], [$0$], [$+infinity$],
      [$f'(x)$], [$-$], [$0$], [$+$],
      [$f(x)$], [$1 quad arrow.br$], [$0$], [$arrow.tr quad +infinity$],
    )
  ],
  [
    #align(center)[
      #plot-graph(
        width: 240pt,
        height: 190pt,
        x-domain: (-3.5, 2.2),
        y-domain: (-0.8, 4.2),
        x-ticks: (-3, -2, -1, 1, 2),
        y-ticks: (1, 2, 3, 4),
        lines-list: (
          (p1: (-3.5, 1), p2: (2.2, 1), stroke: (paint: colors.accent, thickness: 1pt, dash: "dashed")),
        ),
        curves: (
          (fn: x => (x - 1) * calc.exp(x) + 1, range: (-3.5, 1.85), steps: 140),
        ),
        points: (
          (x: 0, y: 0, label: [$O(0,0)$], dx: 5pt, dy: 3pt, color: colors.primary),
          (x: -1, y: 1 - 2 / calc.e, label: [$I(-1, 1 - 2/e)$], dx: 6pt, dy: -14pt, color: colors.accent),
          (x: 1, y: 1, label: [$(1,1)$], dx: 6pt, dy: 1pt, color: rgb("#0f766e")),
        ),
      )
      #v(0.2em)
      #text(size: 11.5pt, fill: colors.muted)[ក្រាប $(C)$ នៃ $f(x) = (x - 1)e^x + 1$ និងអាស៊ីមតូត $y = 1$]
    ]
  ],
)

== ៨.១ អនុគមន៍លោការីតនេពែរ (ទ្រឹស្តី និងរូបមន្តគោល)

#set text(size: 15.5pt)
#grid(
  columns: (1fr, 1.05fr),
  column-gutter: 1.2em,
  [
    #tblock(title: [ដែនកំណត់ លក្ខណៈ និងដេរីវេ])[
      - $y = ln x$ កំណត់លើ $D = (0, +infinity)$ ($ln 1 = 0, space ln e = 1$)
      - ចំពោះ $a > 0, b > 0$ និង $r in RR$ ៖
        $ ln(a b) = ln a + ln b, quad ln(a / b) = ln a - ln b $
        $ ln(a^r) = r ln a, quad ln(1 / a) = -ln a $
      - *រូបមន្តដេរីវេ* ៖
        $ (ln x)' = 1 / x quad (x > 0), quad (ln |u(x)|)' = (u'(x)) / (u(x)) $
    ]
  ],
  [
    #tblock(title: [លីមីតគោលនៃអនុគមន៍លោការីតនេពែរ], color: colors.accent)[
      - លីមីតត្រង់ចុងដែនកំណត់ ៖
        $ lim_(x -> 0^+) ln x = -infinity, quad lim_(x -> +infinity) ln x = +infinity $
      - លីមីតប្រៀបធៀបកំណើន ($n in NN^*$) ៖
        $ lim_(x -> +infinity) (ln x) / x^n = 0, quad lim_(x -> 0^+) x^n ln x = 0 $
      - លីមីតត្រង់ $0$ និង $1$ ៖
        $ lim_(x -> 0) (ln(1 + x)) / x = 1, quad lim_(x -> 1) (ln x) / (x - 1) = 1 $
    ]
  ],
)

== ៨.២ ឧទាហរណ៍ទី៣៖ សិក្សាអនុគមន៍លោការីតនេពែរ

#set text(size: 14.5pt)
*ប្រធាន៖* សិក្សា និងសង់ក្រាប $(C)$ នៃអនុគមន៍ $f(x) = (ln x) / x$ លើដែនកំណត់ $D = (0, +infinity)$។

#grid(
  columns: (1.18fr, 1fr),
  column-gutter: 1.1em,
  [
    - *លីមីត និងអាស៊ីមតូត* ៖
      - $lim_(x -> 0^+) (ln x) / x = -infinity => x = 0$ (អ័ក្ស $O y$) ជាអាស៊ីមតូតឈរ។
      - $lim_(x -> +infinity) (ln x) / x = 0 => y = 0$ (អ័ក្ស $O x$) ជាអាស៊ីមតូតដេកត្រង់ $+infinity$។
    - *ដេរីវេ និងបរមា* ៖ $f'(x) = (1 - ln x) / x^2$។ $f'(x) = 0 <=> ln x = 1 <=> x = e$។ \
      អតិបរមា $f(e) = 1 / e approx 0.37$។ ប្រសព្វអ័ក្ស $(O x)$ ត្រង់ $A(1, 0)$។
    #v(0.15em)
    #var-table(
      columns: (2.6em, auto, 1fr, auto, 1fr),
      [$x$], [$0$], [], [$e$], [$+infinity$],
      [$f'(x)$], [#dbar()], [$+$], [$0$], [$-$],
      [$f(x)$], [#dbar(height: 2.2em)], [$-infinity quad arrow.tr$], [$1 / e$], [$arrow.br quad 0$],
    )
  ],
  [
    #align(center)[
      #plot-graph(
        width: 240pt,
        height: 190pt,
        x-domain: (-0.6, 7.5),
        y-domain: (-1.4, 0.8),
        x-ticks: (1, 2, 3, 4, 5, 6, 7),
        y-ticks: (-1,),
        curves: (
          (fn: x => calc.ln(x) / x, range: (0.28, 7.5), steps: 150),
        ),
        points: (
          (x: 1, y: 0, label: [$A(1,0)$], dx: -34pt, dy: -14pt, color: colors.accent),
          (x: calc.e, y: 1 / calc.e, label: [$M(e, 1/e)$], dx: -12pt, dy: -15pt, color: colors.primary),
        ),
      )
      #v(0.2em)
      #text(size: 11.5pt, fill: colors.muted)[ក្រាប $(C)$ នៃ $f(x) = (ln x) / x$ អតិបរមាត្រង់ $M(e, 1/e)$]
    ]
  ],
)

== ៩. លំហាត់អនុវត្តន៍តាមទម្រង់ប្រឡងបាក់ឌុប

#set text(size: 14.8pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.1em,
  [
    #tblock(title: [លំហាត់ទី ១ (អនុគមន៍សនិទាន)])[
      គេឱ្យអនុគមន៍ $f(x) = (-x^2 + 3x - 3) / (x - 2)$ មានក្រាប $(C)$។
      + រកដែនកំណត់ $D$ និងកំណត់ចំនួនពិត $a, b, c$ ដើម្បីឱ្យ $f(x) = a x + b + c / (x - 2)$។
      + គណនាលីមីតចុងដែនកំណត់ បង្ហាញសមីការអាស៊ីមតូតឈរ និងទ្រេត $(Delta)$ រួចសិក្សាទីតាំងធៀប។
      + គណនា $f'(x)$ គូសតារាងអថេរភាព បង្ហាញថា $I(2, -1)$ ជាផ្ចិតឆ្លុះ និងសង់ក្រាប $(C)$។
      *ផ្ទៀងផ្ទាត់៖* $f(x) = -x + 1 - 1 / (x - 2)$, បរមា $(1, 1)$ និង #box[$(3, -3)$។]
    ]
  ],
  [
    #tblock(title: [លំហាត់ទី ២ (អិចស្ប៉ូណង់ស្យែល និងលោការីត)], color: colors.accent)[
      *ក.* សិក្សា និងសង់ក្រាបនៃ $g(x) = x - 1 + 2 e^(-x)$ លើ $RR$៖
      - បង្ហាញថា $(Delta): y = x - 1$ ជាអាស៊ីមតូតទ្រេតត្រង់ $+infinity$។
      - បង្ហាញថា $g'(x) = 1 - 2 e^(-x)$ និងអប្បបរមាត្រង់ $x = ln 2$។

      *ខ.* សិក្សា និងសង់ក្រាបនៃ $h(x) = x - 2 + ln x$ លើ #box[$(0, +infinity)$៖]
      - គណនាលីមីតត្រង់ $0^+$ និង $+infinity$ រួចបង្ហាញថា $h$ កើនដាច់ខាតលើ $(0, +infinity)$។
      - រកសមីការបន្ទាត់ប៉ះក្រាបត្រង់ចំណុចមានអាប់ស៊ីស #box[$x_0 = 1$។]
    ]
  ],
)
