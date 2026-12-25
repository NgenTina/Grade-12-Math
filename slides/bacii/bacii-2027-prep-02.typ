#import "@preview/touying:0.8.1": *
#import "/libs/config.typ": colors, font-text, font-title
#import "/libs/components.typ": *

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

= ត្រៀមប្រឡងបាក់ឌុប ២០២៧៖ វិញ្ញាសាទី ១

== ប្រធានវិញ្ញាសា (ផ្នែកទី ១ ៖ លំហាត់ទី I – IV)

#set text(size: 12.6pt)
#set par(leading: 0.4em, spacing: 0.4em)
#set list(spacing: 0.26em)
#set enum(spacing: 0.28em)
#show math.equation.where(block: true): set block(above: 0.22em, below: 0.22em)

#block(
  width: 100%,
  inset: (bottom: 0.28em),
  below: 0.36em,
  stroke: (bottom: 0.8pt + colors.border),
  text(size: 12.2pt, fill: colors.muted)[
    *វិញ្ញាសា ៖* គណិតវិទ្យា (ថ្នាក់វិទ្យាសាស្ត្រ) #h(0.9em) | #h(0.9em)
    *រយៈពេល ៖* ១៥០ នាទី (២ ម៉ោង ៣០ នាទី) #h(0.9em) | #h(0.9em)
    *ពិន្ទុសរុប ៖* ១២៥ ពិន្ទុ \
    _កំណត់សម្គាល់ ៖ ហាមប្រើម៉ាស៊ីនគិតលេខវិទ្យាសាស្ត្រ ។ សូមបង្ហាញដំណោះស្រាយឱ្យបានច្បាស់លាស់ ។_
  ],
)

#two-col(
  left-width: 1.05fr,
  right-width: 1fr,
  [
    *I. លីមីត (១៥ ពិន្ទុ)* — គណនាលីមីតខាងក្រោម ៖
    #{
      set enum(spacing: 0.45em)
      [
        + $display(lim_(x -> 0) (sqrt(1 + 2x) - root(3, 1 + 3x)) / x^2)$ *(៥ ពិន្ទុ)*
        + $display(lim_(x -> pi / 4) (tan x - 1) / cos(2x))$ *(៥ ពិន្ទុ)*
        + $display(lim_(x -> +infinity) (x - sqrt(x^2 + 4x - 1) + (ln x) / x))$ *(៥ ពិន្ទុ)*
      ]
    }

    #v(0.14em)
    #line(length: 100%, stroke: 0.5pt + colors.border)
    #v(0.14em)

    *II. ចំនួនកុំផ្លិច (២០ ពិន្ទុ)* — តាង $CC$ ជាសំណុំចំនួនកុំផ្លិច ។
    + គេឱ្យពហុធា $P(z) = z^3 - (5 + 2i)z^2 + (6 + 10i)z - 12i$ ។
      - បង្ហាញថា $z_0 = 2i$ ជាឫសនៃសមីការ $P(z) = 0$ ។ *(៣ ពិន្ទុ)*
      - ដាក់ $P(z)$ ជាផលគុណកត្តាជាទម្រង់ $(z - 2i)(z^2 + a z + b)$ រួចដោះស្រាយសមីការ $P(z) = 0$ ក្នុង $CC$ ។ *(៧ ពិន្ទុ)*
    + គេឱ្យ $z_1 = 1 + i sqrt(3)$ និង $z_2 = 1 - i$ ។
      - សរសេរ $z_1$ និង $z_2$ ជាទម្រង់ត្រីកោណមាត្រ ។ *(៤ ពិន្ទុ)*
      - ទាញរកតម្លៃពិតប្រាកដនៃ $cos((7 pi) / 12)$ និង $sin((7 pi) / 12)$ ដោយប្រើផលធៀប $z_1 / z_2$ ។ *(៦ ពិន្ទុ)*
  ],
  [
    *III. អាំងតេក្រាល និងព្រីមីទីវ (១៥ ពិន្ទុ)*
    #{
      set enum(spacing: 0.42em)
      [
        + គណនាអាំងតេក្រាលមិនកំណត់ ៖ #h(0.3em) $display(integral (2x + 3) / (x^2 - x - 2) dif x)$ *(៧ ពិន្ទុ)*
        + ដោយប្រើវិធីសាស្ត្រអាំងតេក្រាលដោយផ្នែក ចូរគណនាអាំងតេក្រាលកំណត់ ៖ \
          $display(I = integral_0^1 (2x + 1) e^(-2x) dif x)$ *(៨ ពិន្ទុ)*
      ]
    }

    #v(0.18em)
    #line(length: 100%, stroke: 0.5pt + colors.border)
    #v(0.18em)

    *IV. សមីការឌីផេរ៉ង់ស្យែល (១៥ ពិន្ទុ)* \
    គេឱ្យសមីការឌីផេរ៉ង់ស្យែល $(E) : quad y'' - 4y' + 4y = (2x - 1) e^(2x)$
    + រកចម្លើយទូទៅ $y_h (x)$ នៃសមីការអូម៉ូសែន $y'' - 4y' + 4y = 0$ ។ *(៤ ពិន្ទុ)*
    + រកចម្លើយពិសេស $y_p (x)$ នៃ $(E)$ ដែលមានទម្រង់ $y_p (x) = (a x^3 + b x^2) e^(2x)$ ដែល $a, b in RR$ ។ *(៦ ពិន្ទុ)*
    + ទាញរកចម្លើយទូទៅ $y(x)$ នៃ $(E)$ រួចរកចម្លើយពិសេសដែលផ្ទៀងផ្ទាត់លក្ខខណ្ឌដើម $y(0) = 1$ និង $y'(0) = 0$ ។ *(៥ ពិន្ទុ)*
  ],
)

== ប្រធានវិញ្ញាសា (ផ្នែកទី ២ ៖ លំហាត់ទី V – VI)

#set text(size: 13.8pt)
#set par(leading: 0.48em, spacing: 0.55em)
#set list(spacing: 0.4em)
#set enum(spacing: 0.45em)
#show math.equation.where(block: true): set block(above: 0.4em, below: 0.4em)

#two-col(
  left-width: 1.04fr,
  right-width: 1fr,
  [
    *V. ប្រូបាប៊ីលីតេ (១៥ ពិន្ទុ)*

    ក្នុងថង់មួយមានឃ្លីពណ៌ក្រហម $5$ ឃ្លីពណ៌ខៀវ $4$ និងឃ្លីពណ៌បៃតង $3$ (សរុប $12$ ឃ្លី) ។ ឃ្លីទាំងអស់មិនអាចបែងចែកដឹងដោយការស្ទាបឡើយ ។

    + សិស្សម្នាក់ចាប់យកឃ្លី $3$ ដោយចៃដន្យក្នុងពេលតែមួយ ។ រកប្រូបាបនៃ ៖
      - ព្រឹត្តិការណ៍ $A$ ៖ ឃ្លីទាំង $3$ មានពណ៌ដូចគ្នា ។ *(៤ ពិន្ទុ)*
      - ព្រឹត្តិការណ៍ $B$ ៖ មានឃ្លីពណ៌ក្រហមយ៉ាងហោចណាស់ $1$ ។ *(៤ ពិន្ទុ)*

    + ឥឡូវនេះ គេចាប់យកឃ្លីចំនួន $2$ *ម្ដងមួយៗដោយមិនដាក់វិញ* ។ ដោយដឹងថាឃ្លីទីពីរដែលចាប់បានមានពណ៌ខៀវ តើប្រូបាបដែលឃ្លីទីមួយមានពណ៌ក្រហមស្មើប៉ុន្មាន ? *(៧ ពិន្ទុ)*
  ],
  [
    *VI. ធរណីមាត្រវិភាគក្នុងលំហ (១៥ ពិន្ទុ)*

    ក្នុងតម្រុយអរតូណរម៉ាល់ $(O, arrow(i), arrow(j), arrow(k))$ គេឱ្យចំណុច ៖
    $ A(1, -2, 3), quad B(2, 0, 1), quad C(0, 1, 2), quad D(3, 1, -1) $

    + ផ្ទៀងផ្ទាត់ថាចំណុច $A, B,$ និង $C$ មិនរត់ត្រង់ជួរគ្នា រួចរកសមីការកាដេស្យង់នៃប្លង់ $(A B C)$ ។ *(៦ ពិន្ទុ)*

    + កំណត់សមីការប៉ារ៉ាម៉ែត្រនៃបន្ទាត់ $(Delta)$ កាត់តាម $D$ និងកែងនឹងប្លង់ $(A B C)$ ។ *(៤ ពិន្ទុ)*

    + រកកូអរដោនេនៃចំណុច $H$ ជាចំណោលកែងនៃ $D$ លើប្លង់ $(A B C)$ និងគណនាចម្ងាយពិតប្រាកដ $d(D, (A B C))$ ។ *(៥ ពិន្ទុ)*
  ],
)

== ប្រធានវិញ្ញាសា (ផ្នែកទី ៣ ៖ លំហាត់ទី VII)

#set text(size: 11.9pt)
#set par(leading: 0.38em, spacing: 0.38em)
#set list(spacing: 0.24em)
#set enum(spacing: 0.26em)
#show math.equation.where(block: true): set block(above: 0.2em, below: 0.2em)

#block(
  width: 100%,
  inset: (bottom: 0.22em),
  below: 0.3em,
  stroke: (bottom: 0.6pt + colors.border),
  text(size: 12.2pt, fill: colors.muted)[*VII. សិក្សាអនុគមន៍ — កម្រិតប្រកួតប្រជែង (៣០ ពិន្ទុ)*],
)

#two-col(
  left-width: 0.8fr,
  right-width: 1.32fr,
  [
    #q-head[ផ្នែក ក ៖ អនុគមន៍ជំនួយ (៨ ពិន្ទុ)]
    គេឱ្យអនុគមន៍ $g$ កំណត់លើ $(0, +infinity)$ ដោយ ៖
    $ g(x) = x^2 + 2 ln x - 4 $
    + គណនាលីមីត $display(lim_(x -> 0^+) g(x))$ និង $display(lim_(x -> +infinity) g(x))$ ។ *(២ ពិន្ទុ)*
    + គណនា $g'(x)$ និងបង្ហាញថា $g$ ជាអនុគមន៍កើនដាច់ខាតលើ $(0, +infinity)$ ។ *(២ ពិន្ទុ)*
    + បង្ហាញថាសមីការ $g(x) = 0$ មាន *ឫសពិតតែមួយគត់* $alpha in (1, 2)$ ។ *(២ ពិន្ទុ)*
    + ទាញរកសញ្ញានៃ $g(x)$ លើ $(0, +infinity)$ តាមតម្លៃនៃ $x$ ។ *(២ ពិន្ទុ)*
  ],
  [
    #q-head[ផ្នែក ខ ៖ អនុគមន៍ចម្បង (២២ ពិន្ទុ)]
    គេឱ្យអនុគមន៍ $f$ កំណត់លើ $D = (0, +infinity)$ ដោយ $f(x) = x / 2 - 1 + (1 - ln x) / x$ ។ តាង $(C)$ ជាក្រាបតាង $f$ ក្នុងតម្រុយអរតូណរម៉ាល់ $(O, arrow(i), arrow(j))$ ដែលមានឯកតាប្រវែង $2 space "cm"$ ។
    + *លីមីត និងអាស៊ីមតូត ៖*
      - គណនា $display(lim_(x -> 0^+) f(x))$ និង $display(lim_(x -> +infinity) f(x))$ ។ បញ្ជាក់សមីការអាស៊ីមតូតឈរ ។ *(៣ ពិន្ទុ)*
      - បង្ហាញថាបន្ទាត់ $(d) : y = 1 / 2 x - 1$ ជាអាស៊ីមតូតទ្រេតនៃក្រាប $(C)$ កាលណា $x -> +infinity$ ។ *(២ ពិន្ទុ)*
      - សិក្សាទីតាំងធៀបរវាង $(C)$ និង $(d)$ លើ $(0, +infinity)$ រួចរកកូអរដោនេចំណុចប្រសព្វ $I$ ។ *(៣ ពិន្ទុ)*
    + *ដេរីវេ និងអថេរភាព ៖*
      - បង្ហាញថាចំពោះគ្រប់ $x in (0, +infinity)$ ៖ $f'(x) = g(x) / (2x^2)$ *(៣ ពិន្ទុ)*
      - ទាញរកតារាងអថេរភាពនៃ $f$ លើ $(0, +infinity)$ ដោយប្រើលទ្ធផលក្នុងផ្នែក ក ។ *(៣ ពិន្ទុ)*
      - បង្ហាញថា $f(alpha) = alpha - 1 - 1 / alpha$ ។ *(៣ ពិន្ទុ)*
    + *ក្រាប និងផ្ទៃក្រឡា ៖*
      - សរសេរសមីការបន្ទាត់ប៉ះ $(T)$ ទៅនឹងក្រាប $(C)$ ត្រង់ចំណុចមានអាប់ស៊ីស $x = 1$ ។ *(២ ពិន្ទុ)*
      - សង់ $(d)$, $(T)$, និងក្រាប $(C)$ ក្នុងតម្រុយតែមួយឱ្យបានត្រឹមត្រូវ (គេឱ្យ $alpha approx 1.72$ និង $f(alpha) approx 0.14$) ។ *(១ ពិន្ទុ)*
      - គណនាផ្ទៃក្រឡាពិតប្រាកដ $A$ (គិតជា $"cm"^2$) នៃផ្នែកប្លង់ដែលខ័ណ្ឌដោយក្រាប $(C)$ អាស៊ីមតូតទ្រេត $(d)$ និងបន្ទាត់ឈរ $x = 1$ និង $x = e$ ។ *(២ ពិន្ទុ)*
  ],
)

== កំណែលំហាត់ទី I ៖ លីមីត (១៥ ពិន្ទុ)

#set text(size: 13.0pt)
#set par(leading: 0.43em, spacing: 0.46em)
#set list(spacing: 0.34em)
#show math.equation.where(block: true): set block(above: 0.36em, below: 0.34em)

#two-col(
  left-width: 1.15fr,
  right-width: 1fr,
  [
    #q-head[១. គណនា $lim_(x -> 0) (sqrt(1 + 2x) - root(3, 1 + 3x)) / x^2$]
    បន្ថែម និងដក $(1 + x)$ នៅភាគយកដើម្បីញែករ៉ាឌីកាល់ទាំងពីរ ៖
    $ (sqrt(1 + 2x) - root(3, 1 + 3x)) / x^2 = (sqrt(1 + 2x) - (1 + x)) / x^2 + ((1 + x) - root(3, 1 + 3x)) / x^2 $
    - បំបាត់រ៉ាឌីកាល់ភាគបែងប្រភាគទីមួយ ៖
      $ (sqrt(1 + 2x) - (1 + x)) / x^2 &= ((1 + 2x) - (1 + 2x + x^2)) / (x^2 (sqrt(1 + 2x) + 1 + x)) \
      &= (-1) / (sqrt(1 + 2x) + 1 + x) stretch(->)^(x -> 0) -1 / 2 $
    - បំបាត់រ៉ាឌីកាល់ប្រភាគទីពីរដោយប្រើរូបមន្ត $a^3 - b^3 = (a - b)(a^2 + a b + b^2)$ ៖
      $ ((1 + x) - root(3, 1 + 3x)) / x^2 &= ((1 + 3x + 3x^2 + x^3) - (1 + 3x)) / (x^2 [(1 + x)^2 + (1 + x) root(3, 1 + 3x) + (root(3, 1 + 3x))^2]) \
      &= (3 + x) / ((1 + x)^2 + (1 + x) root(3, 1 + 3x) + (root(3, 1 + 3x))^2) stretch(->)^(x -> 0) 3 / 3 = 1 $
    ចម្លើយ ៖ $-1 / 2 + 1 =$ #ans-box[$1 / 2$]
  ],
  [
    #q-head[២. គណនា $lim_(x -> pi / 4) (tan x - 1) / cos(2x)$]
    បម្លែងជា $sin x$ និង $cos x$ ៖
    $ (tan x - 1) / cos(2x) &= ((sin x - cos x) / cos x) / (cos^2 x - sin^2 x) \
    &= (sin x - cos x) / (cos x (cos x - sin x)(cos x + sin x)) \
    &= (-1) / (cos x (cos x + sin x)) $
    ជំនួស $x = pi / 4$ (ដែល $cos pi / 4 = sin pi / 4 = sqrt(2) / 2$) ៖
    $ (-1) / (sqrt(2) / 2 (sqrt(2) / 2 + sqrt(2) / 2)) = (-1) / (sqrt(2) / 2 dot sqrt(2)) = #ans-box[$-1$] $

    #v(0.2em)
    #q-head[៣. គណនា $lim_(x -> +infinity) (x - sqrt(x^2 + 4x - 1) + (ln x) / x)$]
    បំបែកលីមីតជាពីរផ្នែក ៖
    - $display(lim_(x -> +infinity) (x - sqrt(x^2 + 4x - 1)) = lim_(x -> +infinity) (-4x + 1) / (x + sqrt(x^2 + 4x - 1)))$
      $ = lim_(x -> +infinity) (-4 + 1 / x) / (1 + sqrt(1 + 4 / x - 1 / x^2)) = (-4) / 2 = -2 $
    - $display(lim_(x -> +infinity) (ln x) / x = 0)$ #h(0.7em) $=>$ #h(0.4em) ចម្លើយ ៖ $-2 + 0 =$ #ans-box[$-2$]
  ],
)

== កំណែលំហាត់ទី II ៖ ចំនួនកុំផ្លិច (២០ ពិន្ទុ)

#set text(size: 13.0pt)
#set par(leading: 0.42em, spacing: 0.42em)
#set list(spacing: 0.28em)
#show math.equation.where(block: true): set block(above: 0.28em, below: 0.28em)

#two-col(
  left-width: 1fr,
  right-width: 1.14fr,
  [
    #q-head[១. ពហុធា $P(z)$ និងសមីការ $P(z) = 0$ ក្នុង $CC$]
    គេឱ្យ $P(z) = z^3 - (5 + 2i)z^2 + (6 + 10i)z - 12i$ ។
    - *ផ្ទៀងផ្ទាត់ $P(2i) = 0$ ៖*
      $ P(2i) &= (2i)^3 - (5 + 2i)(2i)^2 + (6 + 10i)(2i) - 12i \
      &= -8i - (5 + 2i)(-4) + (12i - 20) - 12i \
      &= -8i + 20 + 8i + 12i - 20 - 12i = 0 $
      ដូចនេះ $z_0 = 2i$ ជាឫសនៃសមីការ $P(z) = 0$ ។

    #v(0.3em)
    - *ដាក់ជាផលគុណកត្តា និងដោះស្រាយសមីការ ៖* \
      ដោយចែក $P(z)$ នឹង $(z - 2i)$ គេបាន ៖
      $ P(z) &= (z - 2i)(z^2 - 5z + 6) \
      &= (z - 2i)(z - 2)(z - 3) $
      សំណុំចម្លើយ ៖ #h(0.4em) #ans-box[$S = \{2i, space 2, space 3\}$]
  ],
  [
    #q-head[២. ទម្រង់ត្រីកោណមាត្រ និងតម្លៃប្រាកដនៃ $cos (7 pi) / 12, sin (7 pi) / 12$]
    - *ទម្រង់ត្រីកោណមាត្រនៃ $z_1 = 1 + i sqrt(3)$ និង $z_2 = 1 - i$ ៖*
      - $|z_1| = sqrt(1^2 + (sqrt(3))^2) = 2, space arg(z_1) = pi / 3 =>$ #ans-box[$z_1 = 2(cos pi / 3 + i sin pi / 3)$]
      - $|z_2| = sqrt(1^2 + (-1)^2) = sqrt(2), space arg(z_2) = -pi / 4 =>$ #ans-box[$z_2 = sqrt(2)(cos(-pi / 4) + i sin(-pi / 4))$]

    #v(0.2em)
    - *គណនា $z_1 / z_2$ តាមពីររបៀប ៖*
      - តាមទម្រង់ត្រីកោណមាត្រ ៖
        $ z_1 / z_2 &= 2 / sqrt(2) [cos(pi / 3 - (-pi / 4)) + i sin(pi / 3 - (-pi / 4))] \
        &= sqrt(2) (cos (7 pi) / 12 + i sin (7 pi) / 12) $
      - តាមទម្រង់ពីជគណិត ៖
        $ (1 + i sqrt(3)) / (1 - i) = ((1 + i sqrt(3))(1 + i)) / (1^2 + 1^2) = ((1 - sqrt(3)) + i(1 + sqrt(3))) / 2 $
      - ដោយផ្ទឹមផ្នែកពិត និងផ្នែកនិមិត្ត ៖
        #v(0.15em)
        #ans-box[$cos (7 pi) / 12 = (sqrt(2) - sqrt(6)) / 4, quad sin (7 pi) / 12 = (sqrt(2) + sqrt(6)) / 4$]
  ],
)

== កំណែលំហាត់ទី III ៖ អាំងតេក្រាល និងព្រីមីទីវ (១៥ ពិន្ទុ)

#set text(size: 14.3pt)
#set par(leading: 0.48em, spacing: 0.56em)
#set list(spacing: 0.42em)
#show math.equation.where(block: true): set block(above: 0.48em, below: 0.45em)

#two-col(
  left-width: 1.05fr,
  right-width: 1fr,
  [
    #q-head[១. គណនាអាំងតេក្រាលមិនកំណត់ $integral (2x + 3) / (x^2 - x - 2) dif x$]
    ដាក់ភាគបែងជាកត្តា $x^2 - x - 2 = (x - 2)(x + 1)$ រួចបំបែកជាប្រភាគងាយ ៖
    $ (2x + 3) / ((x - 2)(x + 1)) = A / (x - 2) + B / (x + 1) => 2x + 3 = A(x + 1) + B(x - 2) $
    - បើ $x = 2$ ៖ $7 = 3A => A = 7 / 3$
    - បើ $x = -1$ ៖ $1 = -3B => B = -1 / 3$

    គណនាព្រីមីទីវ ៖
    $ integral (2x + 3) / (x^2 - x - 2) dif x = integral (7 / (3(x - 2)) - 1 / (3(x + 1))) dif x $
    ចម្លើយ ៖ #h(0.3em) #ans-box[$7 / 3 ln |x - 2| - 1 / 3 ln |x + 1| + C$]
  ],
  [
    #q-head[២. អាំងតេក្រាលដោយផ្នែក $I = integral_0^1 (2x + 1) e^(-2x) dif x$]
    តាង ៖
    $ cases(u = 2x + 1 &=> dif u = 2 dif x, dif v = e^(-2x) dif x &=> v = -1 / 2 e^(-2x)) $
    តាមរូបមន្តអាំងតេក្រាលដោយផ្នែក ៖
    $ I &= [-1 / 2 (2x + 1) e^(-2x)]_0^1 + integral_0^1 e^(-2x) dif x \
    &= (-3 / 2 e^(-2) + 1 / 2) + [-1 / 2 e^(-2x)]_0^1 \
    &= -3 / 2 e^(-2) + 1 / 2 - 1 / 2 e^(-2) + 1 / 2 = 1 - 2 e^(-2) $
    ដូចនេះ #h(0.3em) #ans-box[$I = 1 - 2 e^(-2)$]
  ],
)

== កំណែលំហាត់ទី IV ៖ សមីការឌីផេរ៉ង់ស្យែល (១៥ ពិន្ទុ)

#set text(size: 14.2pt)
#set par(leading: 0.48em, spacing: 0.55em)
#set list(spacing: 0.42em)
#show math.equation.where(block: true): set block(above: 0.45em, below: 0.42em)

#block(
  width: 100%,
  inset: (bottom: 0.32em),
  below: 0.55em,
  stroke: (bottom: 0.6pt + colors.border),
  text(fill: colors.muted)[*គេឱ្យសមីការឌីផេរ៉ង់ស្យែល ៖* #h(0.4em) $(E) : quad y'' - 4y' + 4y = (2x - 1) e^(2x)$],
)

#two-col(
  left-width: 1.05fr,
  right-width: 1fr,
  [
    #q-head[១. ចម្លើយទូទៅ $y_h (x)$ នៃសមីការអូម៉ូសែន]
    សមីការសម្គាល់នៃ $y'' - 4y' + 4y = 0$ ៖
    $ r^2 - 4r + 4 = 0 => (r - 2)^2 = 0 => r = 2 quad ("ឫសឌុប") $
    ដូចនេះ #h(0.3em) #ans-box[$y_h (x) = (C_1 x + C_2) e^(2x)$]

    #v(0.35em)
    #q-head[២. ចម្លើយពិសេស $y_p (x) = (a x^3 + b x^2) e^(2x)$]
    សរសេរ $y_p (x) = u(x) e^(2x)$ ដែល $u(x) = a x^3 + b x^2$ ។ \
    ជំនួសចូល $(E)$ គេបាន $u''(x) e^(2x) = (2x - 1) e^(2x)$ ៖
    $ u'(x) = 3a x^2 + 2b x, quad u''(x) = 6a x + 2b $
    ផ្ទឹម $6a x + 2b = 2x - 1$ គេបាន $a = 1 / 3$ និង $b = -1 / 2$ ។
    #v(0.15em)
    ដូចនេះ #h(0.3em) #ans-box[$y_p (x) = (1 / 3 x^3 - 1 / 2 x^2) e^(2x)$]
  ],
  [
    #q-head[៣. ចម្លើយទូទៅនៃ $(E)$ និងលក្ខខណ្ឌដើម]
    - *ចម្លើយទូទៅនៃ $(E)$ ៖* $y(x) = y_p (x) + y_h (x)$
      $ y(x) = (1 / 3 x^3 - 1 / 2 x^2 + C_1 x + C_2) e^(2x) $

    - *អនុវត្តលក្ខខណ្ឌដើម $y(0) = 1$ និង $y'(0) = 0$ ៖*
      - $y(0) = 1 => C_2 = 1$
      - $y'(0) = C_1 + 2 C_2 = 0 => C_1 = -2$

    ដូចនេះ ចម្លើយពិសេសដែលត្រូវរកគឺ ៖
    #v(0.2em)
    #ans-box[$y(x) = (1 / 3 x^3 - 1 / 2 x^2 - 2x + 1) e^(2x)$]
  ],
)

== កំណែលំហាត់ទី V ៖ ប្រូបាប៊ីលីតេ (១៥ ពិន្ទុ)

#set text(size: 14.3pt)
#set par(leading: 0.48em, spacing: 0.56em)
#set list(spacing: 0.45em)
#show math.equation.where(block: true): set block(above: 0.48em, below: 0.45em)

#block(
  width: 100%,
  inset: (bottom: 0.32em),
  below: 0.55em,
  stroke: (bottom: 0.6pt + colors.border),
  text(fill: colors.muted)[*ក្នុងថង់មានឃ្លីសរុប $12$ ៖* #h(0.4em) ពណ៌ក្រហម $5$ , #h(0.6em) ពណ៌ខៀវ $4$ , #h(0.6em) ពណ៌បៃតង $3$],
)

#two-col(
  left-width: 1.06fr,
  right-width: 1fr,
  [
    #q-head[១. ចាប់យកឃ្លី 3 ក្នុងពេលតែមួយ]
    ចំនួនករណីអាច ៖
    $ binom(12, 3) = (12 times 11 times 10) / 6 = 220 $
    - *ព្រឹត្តិការណ៍ $A$ (ឃ្លីទាំង $3$ មានពណ៌ដូចគ្នា) ៖*
      $ P(A) = (binom(5, 3) + binom(4, 3) + binom(3, 3)) / 220 = (10 + 4 + 1) / 220 = 15 / 220 = #ans-box[$3 / 44$] $

    - *ព្រឹត្តិការណ៍ $B$ (មានឃ្លីពណ៌ក្រហមយ៉ាងហោចណាស់ $1$) ៖*
      $ P(B) &= 1 - P("គ្មានក្រហម") = 1 - binom(7, 3) / 220 \
      &= 1 - 35 / 220 = 1 - 7 / 44 = #ans-box[$37 / 44$] $
  ],
  [
    #q-head[២. ចាប់យកឃ្លី 2 ម្ដងមួយៗដោយមិនដាក់វិញ]
    ប្រើប្រូបាបមានលក្ខខណ្ឌ ៖
    $ P(R_1 mid(|) B_2) = (P(R_1 inter B_2)) / P(B_2) $
    - $P(R_1 inter B_2) = 5 / 12 times 4 / 11 = 20 / 132$
    - $P(B_2) = 4 / 12 = 1 / 3 = 44 / 132$

    $ P(R_1 mid(|) B_2) = (20 / 132) / (44 / 132) = #ans-box[$5 / 11$] $
  ],
)

== កំណែលំហាត់ទី VI ៖ ធរណីមាត្រវិភាគក្នុងលំហ (១៥ ពិន្ទុ)

#set text(size: 14.0pt)
#set par(leading: 0.46em, spacing: 0.52em)
#set list(spacing: 0.4em)
#show math.equation.where(block: true): set block(above: 0.42em, below: 0.4em)

#block(
  width: 100%,
  inset: (bottom: 0.3em),
  below: 0.5em,
  stroke: (bottom: 0.6pt + colors.border),
  text(fill: colors.muted)[*គេឱ្យចំណុច ៖* #h(0.4em) $A(1, -2, 3), quad B(2, 0, 1), quad C(0, 1, 2), quad D(3, 1, -1)$],
)

#two-col(
  left-width: 1.04fr,
  right-width: 1.04fr,
  [
    #q-head[១. ភាពមិនរត់ត្រង់ជួរ និងសមីការប្លង់ $(A B C)$]
    គណនាវ៉ិចទ័រ ៖
    $ arrow(A B) = (1, 2, -2) quad "និង" quad arrow(A C) = (-1, 3, -1) $
    ដោយសារ $1 / (-1) != 2 / 3$ នោះចំណុច $A, B, C$ *មិនរត់ត្រង់ជួរគ្នាទេ* ។

    វ៉ិចទ័រណរម៉ាល់នៃប្លង់ $(A B C)$ ៖
    $ arrow(n) &= arrow(A B) times arrow(A C) \
    &= (2(-1) - (-2)(3), space -2(-1) - 1(-1), space 1(3) - 2(-1)) \
    &= (4, 3, 5) $
    សមីការប្លង់ $(A B C)$ កាត់តាម $A(1, -2, 3)$ ៖
    $ 4(x - 1) + 3(y + 2) + 5(z - 3) = 0 $
    ដូចនេះ #h(0.3em) #ans-box[$(A B C) : 4x + 3y + 5z - 13 = 0$]
  ],
  [
    #q-head[២. សមីការប៉ារ៉ាម៉ែត្រនៃបន្ទាត់ $(Delta)$]
    បន្ទាត់ $(Delta)$ កាត់តាម $D(3, 1, -1)$ និងមានវ៉ិចទ័រប្រាប់ទិស $arrow(n) = (4, 3, 5)$ ៖
    #v(0.1em)
    #ans-box[$(Delta) : cases(x = 3 + 4t, y = 1 + 3t, z = -1 + 5t) quad (t in RR)$]

    #v(0.35em)
    #q-head[៣. ចំណោលកែង $H$ និងចម្ងាយ $d(D, (A B C))$]
    ជំនួស $(Delta)$ ក្នុងសមីការប្លង់ $(A B C)$ ៖
    $ 4(3 + 4t) + 3(1 + 3t) + 5(-1 + 5t) - 13 = 0 \
    => 50t - 3 = 0 => t = 3 / 50 $
    - ចំណោលកែង $H$ ៖ #h(0.3em) #ans-box[$H(81 / 25, space 59 / 50, space -7 / 10)$]
    - ចម្ងាយពី $D$ ទៅប្លង់ $(A B C)$ ៖
      $ d(D, (A B C)) = (|4(3) + 3(1) + 5(-1) - 13|) / sqrt(4^2 + 3^2 + 5^2) = 3 / sqrt(50) = #ans-box[$(3 sqrt(2)) / 10$] $
  ],
)

== កំណែលំហាត់ទី VII (ផ្នែក ក) ៖ អនុគមន៍ជំនួយ g(x) (៨ ពិន្ទុ)

#set text(size: 14.2pt)
#set par(leading: 0.48em, spacing: 0.54em)
#set list(spacing: 0.42em)
#show math.equation.where(block: true): set block(above: 0.45em, below: 0.42em)

#block(
  width: 100%,
  inset: (bottom: 0.32em),
  below: 0.55em,
  stroke: (bottom: 0.6pt + colors.border),
  text(fill: colors.muted)[*ផ្នែក ក ៖* #h(0.4em) $g(x) = x^2 + 2 ln x - 4$ កំណត់លើ $(0, +infinity)$],
)

#two-col(
  left-width: 1fr,
  right-width: 1.08fr,
  [
    #q-head[១. លីមីតត្រង់ $0^+$ និង $+infinity$]
    - $display(lim_(x -> 0^+) g(x) = 0 + 2(-infinity) - 4 =) #ans-box[$-infinity$]$
    - $display(lim_(x -> +infinity) g(x) =) #ans-box[$+infinity$]$

    #v(0.4em)
    #q-head[២. ដេរីវេ និងភាពឯកតានៃអនុគមន៍]
    ចំពោះគ្រប់ $x > 0$ ៖
    $ g'(x) = 2x + 2 / x > 0 quad "ចំពោះគ្រប់" x > 0 $
    ដូចនេះ #ans-box[$g$ ជាអនុគមន៍កើនដាច់ខាតលើ $(0, +infinity)$]
  ],
  [
    #q-head[៣. វត្តមាន និងភាពតែមួយនៃឫស $alpha$]
    ដោយសារ $g$ ជាអនុគមន៍ជាប់ និងកើនដាច់ខាតលើ $(0, +infinity)$ ហើយ ៖
    $ g(1) = 1 + 0 - 4 = -3 < 0, quad g(2) = 4 + 2 ln 2 - 4 = 2 ln 2 > 0 $
    ដូចនេះ សមីការ $g(x) = 0$ មាន #ans-box[ឫសពិតតែមួយគត់ $alpha in (1, 2)$]

    #v(0.35em)
    #q-head[៤. សញ្ញានៃ $g(x)$ លើ $(0, +infinity)$]
    - ចំពោះ $x in (0, alpha)$ ៖ $g(x) < 0$
    - ត្រង់ $x = alpha$ ៖ $g(alpha) = 0$
    - ចំពោះ $x in (alpha, +infinity)$ ៖ $g(x) > 0$
  ],
)

== កំណែលំហាត់ទី VII (ផ្នែក ខ ៖ ១–២) ៖ លីមីត អាស៊ីមតូត និងអថេរភាព

#set text(size: 12.4pt)
#set par(leading: 0.38em, spacing: 0.38em)
#set list(spacing: 0.26em)
#show math.equation.where(block: true): set block(above: 0.22em, below: 0.22em)

#block(
  width: 100%,
  inset: (bottom: 0.22em),
  below: 0.32em,
  stroke: (bottom: 0.6pt + colors.border),
  text(fill: colors.muted)[*ផ្នែក ខ ៖* #h(0.4em) $f(x) = x / 2 - 1 + (1 - ln x) / x$ កំណត់លើ $D = (0, +infinity)$],
)

#two-col(
  left-width: 1fr,
  right-width: 1.15fr,
  [
    #q-head[១. លីមីត អាស៊ីមតូត និងទីតាំងធៀប]
    - $display(lim_(x -> 0^+) f(x) = 0 - 1 + (1 - (-infinity)) / (0^+) = +infinity)$ $=>$ អាស៊ីមតូតឈរ ៖ #ans-box[$x = 0$]
    - $display(lim_(x -> +infinity) f(x) =) #ans-box[$+infinity$]$
    - *អាស៊ីមតូតទ្រេត ៖*
      $ lim_(x -> +infinity) [f(x) - (x / 2 - 1)] = lim_(x -> +infinity) (1 - ln x) / x = 0 $
      $=>$ អាស៊ីមតូតទ្រេត ៖ #ans-box[$(d) : y = x / 2 - 1$]
    - *ទីតាំងធៀប ៖* សញ្ញានៃ $f(x) - y_d = (1 - ln x) / x$ អាស្រ័យលើ $1 - ln x$ ៖
      - លើ $(0, e)$ ៖ ក្រាប $(C)$ ស្ថិតនៅ *ខាងលើ* $(d)$
      - ត្រង់ $x = e$ ៖ ចំណុចប្រសព្វ #ans-box[$I(e, space e / 2 - 1)$]
      - លើ $(e, +infinity)$ ៖ ក្រាប $(C)$ ស្ថិតនៅ *ខាងក្រោម* $(d)$
  ],
  [
    #q-head[២. ដេរីវេ អថេរភាព និង $f(alpha)$]
    - *ដេរីវេ ៖* ចំពោះគ្រប់ $x in (0, +infinity)$ ៖
      $ f'(x) &= 1 / 2 + ((-1 / x)(x) - (1 - ln x)(1)) / x^2 = 1 / 2 + (-2 + ln x) / x^2 \
      &= (x^2 + 2 ln x - 4) / (2x^2) = g(x) / (2x^2) quad ("ពិត") $
    - *អថេរភាព ៖* ដោយសារ $2x^2 > 0$ នោះ $f'(x)$ មានសញ្ញាដូច $g(x)$ ។ ដូចនេះ $f$ *ចុះដាច់ខាត* លើ $(0, alpha)$ មាន *អប្បបរមាធៀប* ត្រង់ $x = alpha$ និង *កើនដាច់ខាត* លើ $(alpha, +infinity)$ ៖
      #v(0.06em)
      #var-table(
        columns: (2.6em, auto, 1fr, auto, 1fr),
        [$x$], [$0$], [], [$alpha$], [$+infinity$],
        [$f'(x)$], [#dbar()], [$-$], [$0$], [$+$],
        [$f(x)$], [#dbar()], [$+infinity quad arrow.br$], [$f(alpha)$], [$arrow.tr quad +infinity$],
      )
    - *សម្រួល $f(alpha)$ ៖* ពី $g(alpha) = 0 => alpha^2 + 2 ln alpha - 4 = 0 => ln alpha = (4 - alpha^2) / 2$ ៖
      $ f(alpha) = alpha / 2 - 1 + (1 - (4 - alpha^2) / 2) / alpha = alpha / 2 - 1 + (alpha^2 - 2) / (2 alpha) = #ans-box[$alpha - 1 - 1 / alpha$] $
  ],
)

== កំណែលំហាត់ទី VII (ផ្នែក ខ ៖ ៣) ៖ បន្ទាត់ប៉ះ ក្រាប និងផ្ទៃក្រឡា

#set text(size: 13.8pt)
#set par(leading: 0.46em, spacing: 0.52em)
#set list(spacing: 0.4em)
#show math.equation.where(block: true): set block(above: 0.42em, below: 0.4em)

#two-col(
  left-width: 1.02fr,
  right-width: 1.12fr,
  [
    #q-head[៣. បន្ទាត់ប៉ះ $(T)$ និងផ្ទៃក្រឡា $A$]
    - *បន្ទាត់ប៉ះ $(T)$ ត្រង់ $x = 1$ ៖* \
      គេបាន $f(1) = 1 / 2$ និង $f'(1) = g(1) / 2 = -3 / 2$ ។
      $ (T) : y = -3 / 2 (x - 1) + 1 / 2 => #ans-box[$(T) : y = -3 / 2 x + 2$] $

    #v(0.25em)
    - *ផ្ទៃក្រឡា $A$ គិតជា $"cm"^2$ ៖* \
      ឯកតាប្រវែង $2 space "cm" => 1 space "ឯកតាផ្ទៃក្រឡា" = 4 space "cm"^2$ ។ \
      លើចន្លោះ $[1, e]$ ក្រាប $(C)$ ស្ថិតនៅខាងលើ $(d)$ ៖
      $ A &= 4 integral_1^e (1 - ln x) / x dif x \
      &= 4 [ln x - 1 / 2 (ln x)^2]_1^e \
      &= 4 (1 - 1 / 2 - 0) = #ans-box[$2 space "cm"^2$] $
  ],
  [
    #q-head[សង់បន្ទាត់ $(d)$, $(T)$ និងក្រាប $(C)$]
    #align(center)[
      #let alpha-val = 1.7088
      #let f-fn(x) = 0.5 * x - 1.0 + (1.0 - calc.ln(x)) / x
      #let ev = calc.e
      #box(width: 272pt, height: 210pt)[
        #plot-graph(
          width: 272pt,
          height: 210pt,
          x-domain: (-0.8, 6.2),
          y-domain: (-1.6, 3.6),
          x-ticks: (1, 2, 3, 4, 5, 6),
          y-ticks: (-1, 1, 2, 3),
          lines-list: (
            // (d): y = 0.5x - 1
            (p1: (-0.8, -1.4), p2: (6.2, 2.1), stroke: (paint: rgb("#475569"), thickness: 1pt, dash: "dashed")),
            // (T): y = -1.5x + 2
            (p1: (-0.8, 3.2), p2: (2.4, -1.6), stroke: (paint: rgb("#b45309"), thickness: 1pt, dash: "densely-dotted")),
            // vertical bounds x = 1 and x = e for area A
            (p1: (1.0, -0.5), p2: (1.0, 0.5), stroke: (paint: rgb("#0f766e"), thickness: 0.8pt, dash: "dotted")),
            (p1: (ev, 0.0), p2: (ev, 0.5 * ev - 1.0), stroke: (paint: rgb("#0f766e"), thickness: 0.8pt, dash: "dotted")),
          ),
          curves: (
            (fn: f-fn, range: (0.36, 6.2), steps: 240),
          ),
          points: (
            (x: 1.0, y: 0.5, label: [$(1, 1/2)$], dx: 5pt, dy: -13pt, color: rgb("#b45309")),
            (x: alpha-val, y: f-fn(alpha-val), label: [$(alpha, f(alpha))$], dx: -14pt, dy: -16pt, color: colors.accent),
            (x: ev, y: 0.5 * ev - 1.0, label: [$I(e, e/2 - 1)$], dx: 5pt, dy: 4pt, color: rgb("#0f766e")),
          ),
        )
        #place(top + left, dx: 184pt, dy: 58pt, text(size: 8.8pt, fill: rgb("#475569"))[$(d) : y = x/2 - 1$])
        #place(top + left, dx: 118pt, dy: 184pt, text(size: 8.8pt, fill: rgb("#b45309"))[$(T)$])
        #place(top + left, dx: 52pt, dy: 14pt, text(size: 9.5pt, fill: colors.primary)[$(C)$])
      ]
      #v(0.12em)
      #text(size: 10.8pt, fill: colors.muted)[ក្រាប $(C)$ អាស៊ីមតូត $(d) : y = x/2 - 1$ និងបន្ទាត់ប៉ះ $(T) : y = -3/2 x + 2$ ($alpha approx 1.72, space f(alpha) approx 0.14$)]
    ]
  ],
)
