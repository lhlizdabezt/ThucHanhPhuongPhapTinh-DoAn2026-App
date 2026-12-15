#import "style.typ": ma, rule
#import "@preview/codly:1.3.0": codly

#let source-lines(file) = {
  let src = read("../matlab/" + file).replace("\r", "").replace(regex("\n+$"), "")
  src.split("\n")
}

#let dong(n, note) = (n, n, note)

#let code-title(title) = heading(
  level: 3, numbering: none, outlined: false, title,
)

#let code-notes(rows) = {
  set text(size: 11.5pt)
  set par(first-line-indent: 0pt, justify: false, leading: 0.36em)
  table(
    columns: (1.92cm, 1fr),
    stroke: rule,
    inset: (x: 5pt, y: 2.9pt),
    fill: (_, row) => if row == 0 { luma(94%) },
    table.header([*Dòng*], [*Thao tác và mục đích*]),
    ..rows.flatten(),
  )
}

#let code-fragment(selected, first, notes) = {
  let last = first + selected.len() - 1
  let covered = ()
  let rows = ()
  for (lo, hi, note) in notes {
    assert(lo >= first and hi >= lo and hi <= last,
      message: "Dòng chú giải ngoài đoạn mã: " + str(lo) + "–" + str(hi))
    assert(covered.len() == 0 or covered.last() < lo,
      message: "Chú giải bị trùng hoặc đảo thứ tự ở dòng " + str(lo))
    covered += range(lo, hi + 1)
    rows.push((if lo == hi { [#lo] } else { box[#lo–#hi] }, note))
  }
  for (line, code) in selected.enumerate(start: first) {
    assert(line in covered or code.trim() in ("", "end"),
      message: "Thiếu chú giải cho dòng " + str(line) + ": " + code)
  }
  {
    show raw.where(block: true): set text(size: 9.2pt)
    codly(inset: (x: 0.30em, y: 0.18em))
    ma(selected.join("\n"), first: first)
  }
  code-notes(rows)
}

#let code-part(lines, first, last, notes) = {
  code-fragment(lines.slice(first - 1, last), first, notes)
}

#let code-file(file, notes) = {
  let lines = source-lines(file)
  code-part(lines, 1, lines.len(), notes)
}
