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

= វិញ្ញាសាបាក់ឌុប ២២ សីហា ២០១៦

== ប្រធានវិញ្ញាសា (ផ្នែកទី ១ ៖ លំហាត់ទី I – IV)

#set text(size: 13.6pt)
#set par(leading: 0.46em, spacing: 0.52em)
#set list(spacing: 0.36em)
#show math.equation.where(block: true): set block(above: 0.35em, below: 0.35em)

#block(
  width: 100%,
  inset: (bottom: 0.35em),
  below: 0.5em,
  stroke: (bottom: 0.8pt + colors.border),
  text(size: 13.3pt, fill: colors.muted)[
    *សម័យប្រឡង ៖* ២២ សីហា ២០១៦ #h(1.1em) | #h(1.1em)
    *វិញ្ញាសា ៖* គណិតវិទ្យា (ថ្នាក់វិទ្យាសាស្ត្រ) #h(1.1em) | #h(1.1em)
    *រយៈពេល ៖* ១៥០ នាទី #h(1.1em) | #h(1.1em)
    *ពិន្ទុ ៖* ១២៥
  ],
)

#two-col(
  left-width: 1fr,
  right-width: 1.08fr,
  [
    *I. (១៥ ពិន្ទុ)* គណនាលីមីត៖
    - *ក.* $display(lim_(x -> 1) (1 - x^2) / (x^2 + 2 - 3x))$ #h(1.4em) *គ.* $display(lim_(x -> 0) (5 sin 5x) / x)$
    #v(0.22em)
    - *ខ.* $display(lim_(x -> 3) (sqrt(x + 6) - 3) / (x^3 - 27))$

    #v(0.25em)
    #line(length: 100%, stroke: 0.5pt + colors.border)
    #v(0.25em)

    *II. (១៥ ពិន្ទុ)* គេមានចំនួនកុំផ្លិច $z_1 = sqrt(3) - i$ ; $z_2 = (1 - sqrt(3)) + (1 - sqrt(3))i$ និង $z_3 = -1 / 2$ ។ \
    គណនា $z_1 + z_2$ ; $(z_1 + z_2) times z_3$ ។ សរសេរជាទម្រង់ត្រីកោណមាត្រចំនួនកុំផ្លិច $Z = (z_1 + z_2) times z_3$ រួចទាញយកតម្លៃនៃ $Z^3$ ។
  ],
  [
    *III. (១៥ ពិន្ទុ)* គណនាអាំងតេក្រាល៖
    $ I = integral_0^2 (6x^2 - 3x - 1) dif x, quad J = integral_0^(pi / 4) (1 - 2 sin^2 x) dif x $
    គេមានអនុគមន៍ $f$ កំណត់លើ $RR^*$ ដោយ $f(x) = -2 ((x + 1) / x^2)$ ។ បង្ហាញថា $f(x) = -2 / x - 2 / x^2$ រួចគណនា $K = display(integral_1^e f(x) dif x)$ ។ ($ln e = 1$)

    #v(0.18em)
    #line(length: 100%, stroke: 0.5pt + colors.border)
    #v(0.18em)

    *IV. (១០ ពិន្ទុ)* ក្នុងថង់មួយមានប៊ូល ១៥ ដែលចែកជា ប៊ូលពណ៌បៃតងចំនួន ៧ (លេខរៀងពី ១ ដល់ ៧) ប៊ូលខៀវចំនួន ៥ (លេខរៀងពី ១ ដល់ ៥) និងប៊ូលពណ៌ក្រហមចំនួន ៣ (លេខរៀងពី ១ ដល់ ៣) ។ គេចាប់យកប៊ូលមួយចេញពីក្នុងថង់ដោយចៃដន្យ ។ រកប្រូបាបនៃព្រឹត្តិការណ៍៖
    - $A$ ៖ ប៊ូលពណ៌បៃតង #h(0.8em) • #h(0.4em) $B$ ៖ ប៊ូលមានលេខសេស
    - $C$ ៖ ប៊ូលមានពណ៌បៃតង និងលេខសេស
  ],
)

== ប្រធានវិញ្ញាសា (ផ្នែកទី ២ ៖ លំហាត់ទី V – VII)

#set text(size: 13.8pt)
#set par(leading: 0.48em, spacing: 0.58em)
#set list(spacing: 0.38em)

#two-col(
  left-width: 1fr,
  right-width: 1.12fr,
  [
    *V. (២៥ ពិន្ទុ)*
    + គេមានសមីការ $18x^2 + 10y^2 = 90$ ។
      - *ក.* បង្ហាញថាសមីការនេះជាសមីការអេលីប ។ រកប្រវែងអ័ក្សធំ ប្រវែងអ័ក្សតូច និងកូអរដោនេនៃកំពូលទាំងពីរ ។
      - *ខ.* សង់អេលីបនេះ ។
    + ក្នុងលំហប្រដាប់ដោយតម្រុយអរតូណរម៉ាល់ $(O; arrow(i), arrow(j), arrow(k))$ មានចំណុច $M(2; 3; 4)$, $N(3; 5; 6)$, $P(4; 6; 7)$, $Q(3; 4; 5)$ ។
      - *ក.* រកវ៉ិចទ័រ $arrow(M N)$ និង $arrow(Q P)$ ។
      - *ខ.* ទាញបង្ហាញថាចតុកោណ $M N P Q$ #box[ជាប្រលេឡូក្រាម ។]

    #v(0.25em)
    #line(length: 100%, stroke: 0.5pt + colors.border)
    #v(0.25em)

    *VI. (១០ ពិន្ទុ)*
    - *ក.* ដោះស្រាយសមីការឌីផេរ៉ង់ស្យែល $(E): y'' + 2y' - 3y = 0$ ។
    - *ខ.* រកចម្លើយពិសេសមួយនៃ $(E)$ ដែល $y(0) = 1$ និង $y'(1) = e$ ($e$ ជាចំនួនពិតដែល $ln e = 1$) ។
  ],
  [
    *VII. (៣៥ ពិន្ទុ)* គេមានអនុគមន៍ $f$ កំណត់លើ $RR$ ដោយ $f(x) = x + 2 - (4 e^x) / (e^x + 3)$ និងមានក្រាប $C$ ក្នុងតម្រុយអរតូណរម៉ាល់ $(O; arrow(i), arrow(j))$ ។
    + - *a.* គណនាលីមីតនៃ $f$ ត្រង់ $-infinity$ និង $+infinity$ ។
      - *b.* សិក្សាទីតាំងនៃក្រាប $C$ ធៀបនឹងបន្ទាត់ $d_1 : y = x + 2$ ។
    + - *a.* ស្រាយបំភ្លឺថាចំពោះគ្រប់ចំនួនពិត $x$ ៖ $f'(x) = ((e^x - 3) / (e^x + 3))^2$ ។
      - *b.* សិក្សាអថេរភាពនៃ $f$ លើ $RR$ និងសង់តារាងអថេរភាពនៃ $f$ ។
    + - *a.* តើគេអាចថាយ៉ាងណាចំពោះបន្ទាត់ប៉ះ $d_2$ ទៅនឹងក្រាប $C$ ត្រង់ចំណុច $I$ ដែលមានអាប់ស៊ីស $ln(3)$ ?
      - *b.* សិក្សាទីតាំងនៃក្រាប $C$ ធៀបនឹងបន្ទាត់ប៉ះ $d_2$ ។
    + - *a.* បង្ហាញថាបន្ទាត់ប៉ះ $d_3$ ទៅនឹងក្រាប $C$ ត្រង់ចំណុចមានអាប់ស៊ីសសូន្យមានសមីការ $y = 1 / 4 x + 1$ ។
      - *b.* ដោយសន្មតថាចំណុច $I$ ជាផ្ចិតឆ្លុះនៃក្រាប $C$ និងក្នុងតម្លៃប្រហែលនៃ $ln(3)$ ចូរសង់ក្រាប $C$ និងបន្ទាត់ $d_1, d_2, d_3$ (១ ឯកតាស្មើ $2 "cm"$) ។
  ],
)

== កំណែលំហាត់ទី I ៖ គណនាលីមីត (១៥ ពិន្ទុ)

#set text(size: 14.2pt)
#show math.equation.where(block: true): set block(above: 0.5em, below: 0.45em)

#two-col(
  left-width: 1fr,
  right-width: 1.12fr,
  [
    #q-head[ក. គណនា $lim_(x -> 1) (1 - x^2) / (x^2 + 2 - 3x)$]
    ជំនួស $x = 1$ បានរាងមិនកំណត់ $0 / 0$ ។ ដាក់ជាផលគុណកត្តា៖
    $ lim_(x -> 1) (1 - x^2) / (x^2 - 3x + 2) &= lim_(x -> 1) ((1 - x)(1 + x)) / ((x - 1)(x - 2)) \
    &= lim_(x -> 1) (-(x - 1)(x + 1)) / ((x - 1)(x - 2)) = (-2) / (-1) = 2 $
    ដូចនេះ #ans-box[$lim_(x -> 1) (1 - x^2) / (x^2 + 2 - 3x) = 2$]

    #v(0.45em)
    #q-head[គ. គណនា $lim_(x -> 0) (5 sin 5x) / x$]
    មានរាងមិនកំណត់ $0 / 0$ (ប្រើរូបមន្ត $lim_(u -> 0) (sin u) / u = 1$)៖
    $ lim_(x -> 0) (5 sin 5x) / x = 5 lim_(x -> 0) (5 sin 5x) / (5x) = 25 times 1 = 25 $
    ដូចនេះ #ans-box[$lim_(x -> 0) (5 sin 5x) / x = 25$]
  ],
  [
    #q-head[ខ. គណនា $lim_(x -> 3) (sqrt(x + 6) - 3) / (x^3 - 27)$]
    ជំនួស $x = 3$ បានរាងមិនកំណត់ $0 / 0$ ។
    - គុណភាគយក និងភាគបែងនឹងកន្សោមឆ្លាស់ $(sqrt(x + 6) + 3)$
    - បំបែកភាគបែង $x^3 - 27 = (x - 3)(x^2 + 3x + 9)$ ៖
    $ lim_(x -> 3) (sqrt(x + 6) - 3) / (x^3 - 27) &= lim_(x -> 3) (x + 6 - 9) / ((x - 3)(x^2 + 3x + 9)(sqrt(x + 6) + 3)) \
    &= lim_(x -> 3) (x - 3) / ((x - 3)(x^2 + 3x + 9)(sqrt(x + 6) + 3)) \
    &= lim_(x -> 3) 1 / ((x^2 + 3x + 9)(sqrt(x + 6) + 3)) \
    &= 1 / ((9 + 9 + 9)(3 + 3)) = 1 / (27 times 6) = 1 / 162 $
    #v(0.2em)
    ដូចនេះ #ans-box[$lim_(x -> 3) (sqrt(x + 6) - 3) / (x^3 - 27) = 1 / 162$]
  ],
)

== កំណែលំហាត់ទី II ៖ ចំនួនកុំផ្លិច (១៥ ពិន្ទុ)

#set text(size: 14.5pt)
#show math.equation.where(block: true): set block(above: 0.5em, below: 0.45em)

#block(
  width: 100%,
  inset: (bottom: 0.35em),
  below: 0.6em,
  stroke: (bottom: 0.6pt + colors.border),
  text(fill: colors.muted)[*គេឱ្យ ៖* #h(0.4em) $z_1 = sqrt(3) - i$ , #h(0.8em) $z_2 = (1 - sqrt(3)) + (1 - sqrt(3))i$ , #h(0.8em) $z_3 = -1 / 2$],
)

#two-col(
  left-width: 1fr,
  right-width: 1.08fr,
  [
    #q-head[១. គណនាផលបូក និងផលគុណ]
    - *គណនា $z_1 + z_2$ ៖*
      $ z_1 + z_2 &= sqrt(3) - i + (1 - sqrt(3)) + (1 - sqrt(3))i \
      &= (sqrt(3) + 1 - sqrt(3)) + (-1 + 1 - sqrt(3))i \
      &= 1 - i sqrt(3) $
      ដូចនេះ #ans-box[$z_1 + z_2 = 1 - i sqrt(3)$]

    #v(0.35em)
    - *គណនា $(z_1 + z_2) times z_3$ ៖*
      $ (z_1 + z_2) times z_3 = (1 - i sqrt(3)) (-1 / 2) = -1 / 2 + i sqrt(3) / 2 $
      ដូចនេះ #ans-box[$(z_1 + z_2) times z_3 = -1 / 2 + i sqrt(3) / 2$]
  ],
  [
    #q-head[២. ទម្រង់ត្រីកោណមាត្រនៃ Z និងតម្លៃ Z³]
    - *សរសេរ $Z = -1 / 2 + i sqrt(3) / 2$ ជាទម្រង់ត្រីកោណមាត្រ ៖* \
      ម៉ូឌុល $|Z| = sqrt((-1 / 2)^2 + (sqrt(3) / 2)^2) = 1$ \
      អាគុយម៉ង់ $theta$ ៖ $cos theta = -1 / 2, space sin theta = sqrt(3) / 2 => theta = (2 pi) / 3$
      #v(0.2em)
      #ans-box[$Z = cos (2 pi) / 3 + i sin (2 pi) / 3$]

    #v(0.4em)
    - *ទាញយកតម្លៃនៃ $Z^3$ (តាមរូបមន្តដឺម័រ) ៖*
      $ Z^3 = (cos (2 pi) / 3 + i sin (2 pi) / 3)^3 = cos(2 pi) + i sin(2 pi) = 1 + 0i $
      ដូចនេះ #ans-box[$Z^3 = 1$]
  ],
)

== កំណែលំហាត់ទី III ៖ គណនាអាំងតេក្រាល (១៥ ពិន្ទុ)

#set text(size: 14.3pt)
#show math.equation.where(block: true): set block(above: 0.5em, below: 0.45em)

#two-col(
  left-width: 1fr,
  right-width: 1.08fr,
  [
    #q-head[១. គណនាអាំងតេក្រាល I និង J]
    - *គណនា $I = integral_0^2 (6x^2 - 3x - 1) dif x$ ៖*
      $ I &= [(6x^3) / 3 - (3x^2) / 2 - x]_0^2 = [2x^3 - (3x^2) / 2 - x]_0^2 \
      &= (16 - 6 - 2) - 0 = 8 quad => quad #ans-box[$I = 8$] $

    #v(0.35em)
    - *គណនា $J = integral_0^(pi / 4) (1 - 2 sin^2 x) dif x$ ៖* \
      ដោយប្រើរូបមន្តត្រីកោណមាត្រ $1 - 2 sin^2 x = cos 2x$ ៖
      $ J &= integral_0^(pi / 4) cos 2x dif x = 1 / 2 [sin 2x]_0^(pi / 4) \
      &= 1 / 2 (sin (pi / 2) - sin 0) = 1 / 2 (1 - 0) quad => quad #ans-box[$J = 1 / 2$] $
  ],
  [
    #q-head[២. បំបែកអនុគមន៍ f(x) និងគណនា K]
    - *បង្ហាញថា $f(x) = -2 / x - 2 / x^2$ ចំពោះគ្រប់ $x in RR^*$ ៖*
      $ f(x) = -2 ((x + 1) / x^2) = -(2x) / x^2 - 2 / x^2 = -2 / x - 2 / x^2 quad ("ពិត") $

    #v(0.35em)
    - *គណនា $K = integral_1^e f(x) dif x$ (ដោយ $ln e = 1$) ៖*
      $ K &= integral_1^e (-2 / x - 2 / x^2) dif x = [-2 ln |x| + 2 / x]_1^e \
      &= (-2 ln e + 2 / e) - (-2 ln 1 + 2 / 1) \
      &= -2(1) + 2 / e - (0 + 2) = -4 + 2 / e $
      ដូចនេះ #ans-box[$K = -4 + 2 / e = (-4e + 2) / e$]
  ],
)

== កំណែលំហាត់ទី IV ៖ ប្រូបាប (១០ ពិន្ទុ)

#set text(size: 14.5pt)
#set list(spacing: 0.48em)

#two-col(
  left-width: 1fr,
  right-width: 1.08fr,
  [
    #q-head[ចំនួនករណីអាច និងព្រឹត្តិការណ៍ A]
    *ប៊ូលទាំង $15$ គ្រាប់នៅក្នុងថង់ ៖*
    - ពណ៌បៃតង $7$ គ្រាប់ ៖ លេខ ${1, 2, 3, 4, 5, 6, 7}$
    - ពណ៌ខៀវ $5$ គ្រាប់ ៖ លេខ ${1, 2, 3, 4, 5}$
    - ពណ៌ក្រហម $3$ គ្រាប់ ៖ លេខ ${1, 2, 3}$

    *ចំនួនករណីអាច ៖* ចាប់យកប៊ូល $1$ ក្នុងចំណោម $15$ ដោយចៃដន្យ៖
    $ n(S) = C(15, 1) = 15 $

    *ព្រឹត្តិការណ៍ $A$ (ប៊ូលពណ៌បៃតង) ៖* មាន $7$ គ្រាប់ $=> n(A) = C(7, 1) = 7$
    $ P(A) = (n(A)) / (n(S)) = 7 / 15 quad => quad #ans-box[$P(A) = 7 / 15$] $
  ],
  [
    #q-head[ប្រូបាបនៃព្រឹត្តិការណ៍ B និងព្រឹត្តិការណ៍ C]
    - *ព្រឹត្តិការណ៍ $B$ (ប៊ូលដែលចាប់បានមានលេខសេស) ៖* \
      រាប់ប៊ូលលេខសេសតាមពណ៌នីមួយៗ៖
      - បៃតង ៖ ${1, 3, 5, 7}$ មាន $4$ គ្រាប់
      - ខៀវ ៖ ${1, 3, 5}$ មាន $3$ គ្រាប់ #h(0.6em) • #h(0.3em) ក្រហម ៖ ${1, 3}$ មាន $2$ គ្រាប់
      សរុបប៊ូលលេខសេសមាន $4 + 3 + 2 = 9$ គ្រាប់ $=> n(B) = C(9, 1) = 9$
      $ P(B) = (n(B)) / (n(S)) = 9 / 15 = 3 / 5 quad => quad #ans-box[$P(B) = 3 / 5$] $

    - *ព្រឹត្តិការណ៍ $C$ (ប៊ូលពណ៌បៃតង និងមានលេខសេស) ៖* \
      ប៊ូលពណ៌បៃតងលេខសេសគឺ ${1, 3, 5, 7}$ មាន $n(C) = C(4, 1) = 4$
      $ P(C) = (n(C)) / (n(S)) = 4 / 15 quad => quad #ans-box[$P(C) = 4 / 15$] $
  ],
)

== កំណែលំហាត់ទី V (១) ៖ សមីការ និងក្រាបអេលីប

#set text(size: 14.5pt)
#set list(spacing: 0.48em)

#two-col(
  left-width: 1.18fr,
  right-width: 1fr,
  [
    #q-head[១. ក. បង្ហាញសមីការអេលីប និងរកធាតុសំខាន់ៗ]
    ចែកអង្គទាំងពីរនៃសមីការ $18x^2 + 10y^2 = 90$ នឹង $90$ ៖
    $ (18x^2) / 90 + (10y^2) / 90 = 1 <=> x^2 / 5 + y^2 / 9 = 1 $
    សមីការនេះមានរាងស្តង់ដារ $x^2 / b^2 + y^2 / a^2 = 1$ (ព្រោះ $9 > 5$) ជា *សមីការអេលីប* ដែលមានផ្ចិត $O(0, 0)$ និងអ័ក្សធំស្ថិតលើអ័ក្សឈរ $(O y)$ ៖
    - $a^2 = 9 => a = 3$ #h(1.4em) $b^2 = 5 => b = sqrt(5) approx 2.24$
    - *ប្រវែងអ័ក្សធំ ៖* $2a = 6$
    - *ប្រវែងអ័ក្សតូច ៖* $2b = 2 sqrt(5)$
    - *កូអរដោនេនៃកំពូលទាំងពីរ ៖* #ans-box[$V_1(0, -3)$ និង $V_2(0, 3)$]
  ],
  [
    #q-head[១. ខ. សង់អេលីប $x^2 / 5 + y^2 / 9 = 1$]
    #align(center)[
      #v(0.15em)
      #let bval = calc.sqrt(5.0)
      #plot-graph(
        width: 205pt,
        height: 205pt,
        x-domain: (-4.0, 4.0),
        y-domain: (-4.0, 4.0),
        x-ticks: (-3, -2, -1, 1, 2, 3),
        y-ticks: (-3, -2, -1, 1, 2, 3),
        lines-list: (
          (p1: (-bval, -3), p2: (bval, -3), stroke: (paint: colors.border, thickness: 0.7pt, dash: "dashed")),
          (p1: (-bval, 3), p2: (bval, 3), stroke: (paint: colors.border, thickness: 0.7pt, dash: "dashed")),
          (p1: (-bval, -3), p2: (-bval, 3), stroke: (paint: colors.border, thickness: 0.7pt, dash: "dashed")),
          (p1: (bval, -3), p2: (bval, 3), stroke: (paint: colors.border, thickness: 0.7pt, dash: "dashed")),
        ),
        curves: (
          (fn: x => 3.0 * calc.sqrt(calc.max(0.0, 1.0 - (x * x) / 5.0)), range: (-bval, bval), steps: 200),
          (fn: x => -3.0 * calc.sqrt(calc.max(0.0, 1.0 - (x * x) / 5.0)), range: (-bval, bval), steps: 200),
        ),
        points: (
          (x: 0, y: 3, label: [$V_2(0, 3)$], dx: 5pt, dy: -13pt, color: colors.primary),
          (x: 0, y: -3, label: [$V_1(0, -3)$], dx: 5pt, dy: 3pt, color: colors.primary),
          (x: bval, y: 0, label: [$sqrt(5)$], dx: 4pt, dy: -13pt, color: colors.muted),
          (x: -bval, y: 0, label: [$-sqrt(5)$], dx: -24pt, dy: -13pt, color: colors.muted),
        ),
      )
    ]
  ],
)

== កំណែលំហាត់ទី V (២) និង VI ៖ វ៉ិចទ័រក្នុងលំហ និងសមីការឌីផេរ៉ង់ស្យែល

#set text(size: 14.2pt)
#show math.equation.where(block: true): set block(above: 0.45em, below: 0.4em)

#two-col(
  left-width: 1fr,
  right-width: 1.14fr,
  [
    #q-head[V. ២. វ៉ិចទ័រក្នុងលំហ និងប្រលេឡូក្រាម]
    គេមាន $M(2; 3; 4)$, $N(3; 5; 6)$, $P(4; 6; 7)$, $Q(3; 4; 5)$ ៖
    - *ក. រកកូអរដោនេនៃវ៉ិចទ័រ $arrow(M N)$ និង $arrow(Q P)$ ៖*
      $ arrow(M N) = (3 - 2; space 5 - 3; space 6 - 4) = (1; space 2; space 2) $
      $ arrow(Q P) = (4 - 3; space 6 - 4; space 7 - 5) = (1; space 2; space 2) $
      ដូចនេះ #ans-box[$arrow(M N) = (1; 2; 2)$ និង $arrow(Q P) = (1; 2; 2)$]

    #v(0.35em)
    - *ខ. ទាញបង្ហាញថា $M N P Q$ ជាប្រលេឡូក្រាម ៖* \
      ដោយ $arrow(M N) = (1; 2; 2)$ និង $arrow(Q P) = (1; 2; 2)$ យើងបាន៖
      $ arrow(M N) = arrow(Q P) => cases(M N parallel Q P, M N = Q P) $
      (ហើយ $arrow(M Q) = (1; 1; 1)$ មិនកូលីនេអ៊ែរនឹង $arrow(M N)$) \
      ដូចនេះ ចតុកោណ *$M N P Q$ ជាប្រលេឡូក្រាម* ។
  ],
  [
    #q-head[VI. សមីការឌីផេរ៉ង់ស្យែល $(E) : y'' + 2y' - 3y = 0$]
    - *ក. ដោះស្រាយសមីការ $(E)$ ៖* \
      សមីការសម្គាល់ $lambda^2 + 2 lambda - 3 = 0$ មានឫស $lambda_1 = 1$ និង #box[$lambda_2 = -3$ ។] \
      ចម្លើយទូទៅនៃ $(E)$ គឺ៖ #h(0.3em) #ans-box[$y = A e^x + B e^(-3x), quad A, B in RR$]

    #v(0.3em)
    - *ខ. រកចម្លើយពិសេសដែល $y(0) = 1$ និង $y'(1) = e$ ៖* \
      គណនាដេរីវេ $y'(x) = A e^x - 3B e^(-3x)$ រួចជំនួសលក្ខខណ្ឌ៖
      - $y(0) = 1 <=> A e^0 + B e^0 = 1 <=> A + B = 1$
      - $y'(1) = e <=> A e - 3B e^(-3) = e <=> -A + 3B e^(-4) = -1$
      បូកសមីការទាំងពីរអង្គនឹងអង្គ បាន៖
      $ B(1 + 3e^(-4)) = 0 => B = 0 => A = 1 $
      ដូចនេះ ចម្លើយពិសេសនៃ $(E)$ គឺ #ans-box[$y = e^x$]
  ],
)

== កំណែលំហាត់ទី VII (១–២) ៖ លីមីត ទីតាំងធៀប និងអថេរភាព

#set text(size: 13.8pt)
#set list(spacing: 0.42em)
#show math.equation.where(block: true): set block(above: 0.42em, below: 0.4em)

#block(
  width: 100%,
  inset: (bottom: 0.3em),
  below: 0.5em,
  stroke: (bottom: 0.6pt + colors.border),
  text(fill: colors.muted)[*អនុគមន៍ ៖* #h(0.3em) $f(x) = x + 2 - (4 e^x) / (e^x + 3)$ កំណត់លើ $RR = (-infinity, +infinity)$],
)

#two-col(
  left-width: 1fr,
  right-width: 1.15fr,
  [
    #q-head[១. លីមីត និងទីតាំងធៀបនឹងបន្ទាត់ $d_1$]
    - *1. a. គណនាលីមីតត្រង់ $-infinity$ និង $+infinity$ ៖*
      - ត្រង់ $-infinity$ ៖ ដោយ $lim_(x -> -infinity) (4 e^x) / (e^x + 3) = 0$ នោះ #ans-box[$lim_(x -> -infinity) f(x) = -infinity$]
      - ត្រង់ $+infinity$ ៖ បំបែក $(4 e^x) / (e^x (1 + 3 / e^x)) = 4 / (1 + 3 / e^x) -> 4$ ពេល $x -> +infinity$ \
        នោះ #ans-box[$lim_(x -> +infinity) f(x) = +infinity$]

    - *1. b. ទីតាំងនៃក្រាប $C$ ធៀបនឹង $d_1 : y = x + 2$ ៖*
      $ f(x) - (x + 2) = -(4 e^x) / (e^x + 3) < 0, quad forall x in RR $
      (ព្រោះ $e^x > 0$) ដូចនេះ ក្រាប $C$ ស្ថិតនៅ *ខាងក្រោម* បន្ទាត់ $d_1$ ជានិច្ច ។
  ],
  [
    #q-head[២. ដេរីវេ $f'(x)$ និងតារាងអថេរភាព]
    - *2. a.* ចំពោះគ្រប់ $x in RR$ ៖
      $ f'(x) &= 1 - 4 [ (e^x (e^x + 3) - e^x dot e^x) / (e^x + 3)^2 ] = ((e^x + 3)^2 - 12 e^x) / (e^x + 3)^2 \
      &= (e^(2x) - 6 e^x + 9) / (e^x + 3)^2 = ((e^x - 3) / (e^x + 3))^2 quad ("ពិត") $
    - *2. b.* ដោយ $f'(x) >= 0, forall x in RR$ និង $f'(x) = 0 <=> e^x = 3 <=> x = ln 3$ នោះ $f$ *ជាអនុគមន៍កើនលើ $RR$* ហើយគ្មានបរមាទេ ($f(ln 3) = ln 3$)៖
    #v(0.15em)
    #var-table(
      columns: (2.8em, 1fr, auto, 1fr),
      [$x$], [$-infinity$], [$ln 3$], [$+infinity$],
      [$f'(x)$], [$+$], [$0$], [$+$],
      [$f(x)$], [$-infinity quad arrow.tr$], [$ln 3$], [$arrow.tr quad +infinity$],
    )
  ],
)

== កំណែលំហាត់ទី VII (៣–៤a) ៖ បន្ទាត់ប៉ះ d₂ និង d₃

#set text(size: 14.2pt)
#set list(spacing: 0.45em)
#show math.equation.where(block: true): set block(above: 0.45em, below: 0.45em)

#two-col(
  left-width: 1.08fr,
  right-width: 1fr,
  [
    #q-head[៣. បន្ទាត់ប៉ះ $d_2$ ត្រង់ចំណុច $I$ និងទីតាំងធៀប]
    - *3. a. លក្ខណៈបន្ទាត់ប៉ះ $d_2$ ត្រង់ $I$ អាប់ស៊ីស $x = ln 3$ ៖* \
      ត្រង់ $x = ln 3$ យើងមាន $f'(ln 3) = 0$ និង $f(ln 3) = ln 3$ ។ \
      ដូចនេះ បន្ទាត់ប៉ះ $d_2$ ទៅនឹងក្រាប $C$ ត្រង់ $I(ln 3, ln 3)$ *ស្របនឹងអ័ក្សអាប់ស៊ីស $(x' O x)$* និងមានសមីការ៖ #h(0.4em) #ans-box[$d_2 : y = ln 3$]

    #v(0.25em)
    - *3. b. ទីតាំងនៃក្រាប $C$ ធៀបនឹងបន្ទាត់ប៉ះ $d_2$ ៖* \
      តាមតារាងអថេរភាព អនុគមន៍ $f$ កើនដាច់ខាតលើ $RR$ និង $f(ln 3) = ln 3$ ៖
      - បើ $x in (-infinity, ln 3) => f(x) < ln 3$ ៖ ក្រាប $C$ នៅ *ខាងក្រោម* $d_2$
      - បើ $x in (ln 3, +infinity) => f(x) > ln 3$ ៖ ក្រាប $C$ នៅ *ខាងលើ* $d_2$
      - ត្រង់ $x = ln 3$ ៖ ក្រាប $C$ *កាត់* បន្ទាត់ប៉ះ $d_2$ ត្រង់ $I(ln 3, ln 3)$
  ],
  [
    #q-head[៤. a. សមីការបន្ទាត់ប៉ះ $d_3$ ត្រង់អាប់ស៊ីស $x_0 = 0$]
    សមីការបន្ទាត់ប៉ះ $d_3$ ត្រង់ $x_0 = 0$ សរសេរ៖
    $ y - f(0) = f'(0)(x - 0) $
    - គណនាអរដោនេត្រង់ $x_0 = 0$ ៖
      $ f(0) = 0 + 2 - (4 e^0) / (e^0 + 3) = 2 - 4 / 4 = 1 $
    - គណនាមេគុណប្រាប់ទិស $f'(0)$ ៖
      $ f'(0) = ((e^0 - 3) / (e^0 + 3))^2 = ((1 - 3) / (1 + 3))^2 = (-1 / 2)^2 = 1 / 4 $
    ជំនួសចូលសមីការបន្ទាត់ប៉ះ បាន៖
    $ y - 1 = 1 / 4 (x - 0) <=> #ans-box[$d_3 : y = 1 / 4 x + 1$] quad ("ពិត") $
  ],
)

== កំណែលំហាត់ទី VII (៤b) ៖ សង់ក្រាប C និងបន្ទាត់ d₁, d₂, d₃

#set text(size: 13.8pt)
#set list(spacing: 0.42em)

#two-col(
  left-width: 1fr,
  right-width: 1.15fr,
  [
    #q-head[តារាងតម្លៃជំនួយ និងធាតុសំខាន់ៗ]
    - *តារាងតម្លៃលេខសម្រាប់សង់បន្ទាត់ $d_1$ និង $d_3$ ៖*
      #v(0.15em)
      #grid(
        columns: (auto, auto),
        column-gutter: 0.85em,
        var-table(
          columns: (auto, 2.2em, 2.2em),
          [$x$], [$-2$], [$0$],
          [$y = x + 2$], [$0$], [$2$],
        ),
        var-table(
          columns: (auto, 2.2em, 2.2em),
          [$x$], [$0$], [$2$],
          [$y = 1/4 x + 1$], [$1$], [$3/2$],
        ),
      )
      #v(0.18em)
    - *អាស៊ីមតូតទ្រេតត្រង់ $-infinity$ ៖* $d_1 : y = x + 2$
    - *ផ្ចិតឆ្លុះនៃក្រាប $C$ ៖* $I(ln 3, ln 3)$ ដោយ $ln 3 approx 1.1$
    - *បន្ទាត់ប៉ះដេកត្រង់ $I$ ៖* $d_2 : y = ln 3 approx 1.1$
    - *បន្ទាត់ប៉ះត្រង់ $A(0, 1)$ ៖* $d_3 : y = 1 / 4 x + 1$
    - *ចំណាំ ៖* តាមភាពឆ្លុះធៀបនឹង $I$ ក្រាបមានអាស៊ីមតូត $y = x - 2$ ត្រង់ $+infinity$
  ],
  [
    #align(center)[
      #let ln3 = calc.ln(3.0)
      #box(width: 272pt, height: 212pt)[
        #plot-graph(
          width: 272pt,
          height: 212pt,
          x-domain: (-3.5, 5.5),
          y-domain: (-2.5, 4.5),
          x-ticks: (-3, -2, -1, 1, 2, 3, 4, 5),
          y-ticks: (-2, -1, 1, 2, 3, 4),
          lines-list: (
            // d1: y = x + 2
            (p1: (-3.5, -1.5), p2: (2.5, 4.5), stroke: (paint: rgb("#475569"), thickness: 1pt, dash: "dashed")),
            // symmetric asymptote at +inf: y = x - 2 (light dotted helper)
            (p1: (-0.5, -2.5), p2: (5.5, 3.5), stroke: (paint: rgb("#94a3b8"), thickness: 0.8pt, dash: "dotted")),
            // d2: y = ln(3)
            (p1: (-3.5, ln3), p2: (5.5, ln3), stroke: (paint: rgb("#0f766e"), thickness: 1pt, dash: "dashed")),
            // d3: y = 0.25x + 1
            (p1: (-3.5, 0.125), p2: (5.5, 2.375), stroke: (paint: rgb("#b45309"), thickness: 1pt, dash: "densely-dotted")),
          ),
          curves: (
            (fn: x => x + 2.0 - (4.0 * calc.exp(x)) / (calc.exp(x) + 3.0), range: (-3.5, 5.5), steps: 220),
          ),
          points: (
            (x: ln3, y: ln3, label: [$I(ln 3, ln 3)$], dx: 5pt, dy: 4pt, color: rgb("#0f766e")),
            (x: 0, y: 1, label: [$A(0, 1)$], dx: -38pt, dy: -16pt, color: rgb("#b45309")),
          ),
        )
        #place(top + left, dx: 112pt, dy: 14pt, text(size: 8.8pt, fill: rgb("#475569"))[$d_1 : y = x + 2$])
        #place(top + left, dx: 204pt, dy: 118pt, text(size: 8.5pt, fill: rgb("#64748b"))[$y = x - 2$])
        #place(top + left, dx: 10pt, dy: 89pt, text(size: 8.8pt, fill: rgb("#0f766e"))[$d_2$])
        #place(top + left, dx: 246pt, dy: 53pt, text(size: 8.8pt, fill: rgb("#b45309"))[$d_3$])
        #place(top + left, dx: 238pt, dy: 22pt, text(size: 9.5pt, fill: colors.primary)[$(C)$])
      ]
      #v(0.15em)
      #text(size: 11pt, fill: colors.muted)[ក្រាប $(C)$ និងបន្ទាត់ $d_1 : y = x + 2$, $d_2 : y = ln 3$, $d_3 : y = 1/4 x + 1$]
    ]
  ],
)
