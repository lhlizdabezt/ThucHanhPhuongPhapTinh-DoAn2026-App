#import "style.typ": *
#import "front.typ": *

#set document(
  title: de-tai,
  author: ho-ten,
  keywords: ("Numerical Methods", "MATLAB App Designer"),
)
#show: report-style

#cover()
#pagebreak()
#cover(inner: true)
#pagebreak()

#set page(numbering: "i", footer: front-footer)
#counter(page).update(1)
#front-text()
#pagebreak()
#heading(level: 1, numbering: none, outlined: false, bookmarked: true)[MỤC LỤC]
#{
  set text(size: 11pt)
  set par(first-line-indent: 0pt, leading: 0.3em, spacing: 0.34em)
  outline(title: none, depth: 2)
}

#pagebreak(weak: true)
#abbreviations()
#pagebreak()
#tom-tat-heading([DANH SÁCH HÌNH])
#{
  set text(size: 11.1pt)
  set par(first-line-indent: 0pt, leading: 0.42em)
  outline(title: none, target: figure.where(kind: image))
}
#pagebreak(weak: true)
#tom-tat-heading([DANH SÁCH BẢNG])
#{
  set text(size: 11.1pt)
  set par(first-line-indent: 0pt, leading: 0.42em)
  outline(title: none, target: figure.where(kind: table))
}

#pagebreak()
#set page(numbering: "1", header: course-header, footer: report-footer)
#counter(page).update(1)
#counter(heading).update(0)

#include "introduction.typ"
#pagebreak(weak: true)
#include "methods.typ"
#pagebreak(weak: true)
#include "operation.typ"
#pagebreak(weak: true)
#include "validation.typ"
#include "quadrature_study.typ"
#pagebreak(weak: true)
#include "conclusion.typ"

#pagebreak(weak: true)
#heading(
  level: 1,
  numbering: none,
)[PHỤ LỤC A. GIẢI THÍCH MÃ MATLAB] <phu-luc-ma>
#include "code.typ"
