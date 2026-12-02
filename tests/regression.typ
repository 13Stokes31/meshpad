// Regression battery for meshpad.
// Compile-only check: `typst compile --root .. tests/regression.typ out.pdf`
// must succeed and each page must match the expected result in the comment.
#import "../lib.typ": grid-paper
#set page(width: auto, height: auto, margin: 1cm)

// 1. square, defaults (both directions, no majors)
#grid-paper(size: (6, 4), kind: "square", step: 0.5)
#pagebreak()

// 2. square, major-every
#grid-paper(size: (6, 4), kind: "square", step: 0.5, major-every: 2)
#pagebreak()

// 3. square, lines: horizontal (ruled paper)
#grid-paper(size: (6, 4), kind: "square", step: 0.5, lines: "horizontal")
#pagebreak()

// 4. square, lines: vertical
#grid-paper(size: (6, 4), kind: "square", step: 0.5, lines: "vertical")
#pagebreak()

// 5. dot grid, no majors
#grid-paper(size: (6, 4), kind: "dot", step: 0.5)
#pagebreak()

// 6. dot grid, major-every
#grid-paper(size: (6, 4), kind: "dot", step: 0.5, major-every: 2)
#pagebreak()

// 7. background + custom line/major colors
#grid-paper(
  size: (6, 4), kind: "square", step: 0.5, major-every: 2,
  background: rgb("#fffbe6"), color: rgb("#f0c419"), major-color: rgb("#c9950a"),
)
#pagebreak()

// 8. frame: false
#grid-paper(size: (6, 4), kind: "square", step: 0.5, frame: false)
#pagebreak()

// 9. non-square size, step that doesn't divide it evenly (edge coverage)
#grid-paper(size: (7, 3), kind: "square", step: 0.6, major-every: 3)
#pagebreak()

// 10. small step (density check)
#grid-paper(size: (4, 3), kind: "dot", step: 0.2)
#pagebreak()

// 11. explicit Typst length units instead of plain numbers
#grid-paper(size: (5cm, 3cm), kind: "square", step: 5mm, major-every: 2)
#pagebreak()

// 12. dot grid with a leftover strip: no dots past the last full step
#grid-paper(size: (7, 3), kind: "dot", step: 0.6, major-every: 3)
#pagebreak()

// 13. dot grid in explicit lengths: same result as (5, 3) with step 0.5
#grid-paper(size: (5cm, 3cm), kind: "dot", step: 5mm, major-every: 2)
#pagebreak()

// 14. full page of dots, 1 mm apart: must compile in well under a second
#grid-paper(size: (21, 29.7), kind: "dot", step: 0.1, major-every: 10)
#pagebreak()

// 15. Both intervals exceed the grid, so only the first major dot appears.
#let sparse-dots(every) = grid-paper(size: (5, 2), kind: "dot", step: 0.5, major-every: every)
#context assert.eq(measure(sparse-dots(12)), measure(sparse-dots(1000)))
#sparse-dots(1000)

// The cases that must FAIL are not here: a document that cannot compile cannot
// share a file with documents that must. They live in `tests/errors.sh`, which
// checks each one gives its `meshpad:` message — run it with `sh tests/errors.sh`.
