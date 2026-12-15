#import "@preview/codly:1.3.0": codly, codly-init

#let ink = rgb("#15181C")
#let blue = rgb("#0B4DBB")
#let rule = 0.5pt + rgb("#78838D")
#let body-spacing = 0.72em

#let report-style(body) = {
  set page(
    paper: "a4",
    margin: (left: 2.5cm, right: 2cm, top: 2cm, bottom: 2cm),
  )
  set text(
    font: "Times New Roman",
    size: 13pt,
    lang: "vi",
    top-edge: 0.8em,
    bottom-edge: -0.2em,
    fill: ink,
    overhang: false,
  )
  set par(
    justify: true,
    leading: 0.5em,
    spacing: body-spacing,
    first-line-indent: (amount: 1.25cm, all: true),
  )
  set heading(numbering: "1.1.1")
  show heading.where(level: 1): it => block(width: 100%, sticky: true)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.28em)
    #align(center)[
      #if it.numbering != none [
        #text(size: 16pt, weight: "bold")[CHƯƠNG #counter(heading).display()]
        #v(4pt)
      ]
      #text(size: 16pt, weight: "bold")[#it.body]
      #v(2pt)
      #line(length: 5.5cm, stroke: 0.65pt + ink)
    ]
  ]
  show heading.where(level: 2): it => block(
    sticky: true,
    above: 0.95em,
    below: 0.48em,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.3em)
    #set text(weight: "bold", size: 13.5pt)
    #if it.numbering != none { [#counter(heading).display(). ] }#it.body
  ]
  show heading.where(level: 3): it => block(
    sticky: true,
    above: 0.75em,
    below: 0.36em,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.3em)
    #set text(weight: "bold", style: "italic")
    #if it.numbering != none { [#counter(heading).display(). ] }#it.body
  ]
  show math.equation: set text(font: "Cambria Math")
  set math.equation(numbering: "(1)", supplement: [Công thức])
  show link: set text(fill: blue)
  show link: underline
  show ref: set text(fill: blue)
  set figure(gap: 0.32em)
  set figure.caption(separator: [: ])
  show figure.caption: it => [
    #set par(first-line-indent: 0pt, justify: true, leading: 0.36em)
    #context text(size: 10.8pt)[
      #strong[#it.supplement #it.counter.display(
          it.numbering,
        )]#it.separator#it.body
    ]
    #v(0.10cm)
  ]
  show raw: set text(font: "Times New Roman")
  show raw.where(block: false): it => box(
    fill: luma(96%),
    stroke: 0.4pt + luma(89%),
    radius: 1.4pt,
    inset: (x: 2.4pt, y: 0.75pt),
  )[#text(size: 0.95em)[#it]]
  show: codly-init.with()
  codly(
    languages: (matlab: (name: "MATLAB", color: blue)),
    display-name: true,
    display-icon: false,
    fill: luma(98%),
    stroke: 0.55pt + rgb("#777777"),
    radius: 2pt,
    breakable: true,
  )
  body
}

#let course-header = [
  #set par(first-line-indent: 0pt, justify: false, leading: 0.28em)
  #text(10.8pt, style: "italic")[
    #grid(
      columns: (1fr, auto),
      [Trường Đại học Khoa học Tự nhiên], [Khoa Điện tử – Viễn thông],
    )
  ]
  #v(1.5pt)
  #line(length: 100%, stroke: 0.5pt + ink)
]

#let report-footer = context [
  #set par(first-line-indent: 0pt, justify: false)
  #text(10.8pt)[
    #grid(
      columns: (1fr, auto),
      [_Báo cáo Thực hành Phương pháp tính – 2026_], [#counter(page).display()],
    )
  ]
]

#let front-footer = context align(right)[#text(10.8pt)[#counter(
  page,
).display()]]

#let tom-tat-heading(name, outlined: true) = heading(
  level: 1,
  numbering: none,
  outlined: outlined,
  name,
)

#let bang(headers, rows, columns: auto) = {
  set text(size: 11.5pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.36em)
  table(
    columns: if columns == auto { headers.len() } else { columns },
    stroke: rule,
    inset: (x: 5pt, y: 4.2pt),
    fill: (_, y) => if y == 0 { luma(94%) },
    table.header(..headers.map(item => strong(item))),
    ..rows.flatten(),
  )
}

#let bang-co-chu-thich(body, caption) = figure(
  body,
  kind: table,
  supplement: [Bảng],
  caption: figure.caption(position: top, caption),
)

#let hinh(body, caption) = figure(
  body,
  kind: image,
  supplement: [Hình],
  caption: caption,
)

#let ma(src, first: 1) = {
  set text(size: 10.1pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.27em)
  codly(offset: first - 1)
  raw(src, lang: "matlab", block: true)
}

#let giai-thich(rows) = bang(
  ([Dòng], [Thao tác và mục đích]),
  rows,
  columns: (1.45cm, 1fr),
)

#let codelink(dest, name) = link(dest)[#raw(name)]
#let codecomma(name, dest: none) = box[
  #if dest == none { raw(name) } else { codelink(dest, name) },
]
