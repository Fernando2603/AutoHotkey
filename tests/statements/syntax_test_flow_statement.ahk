; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

 goto ; comment
;^^^^ source.ahk > keyword.control.flow.goto.ahk
;     ^^^^^^^^^ comment.line.ahk

 goto label ; comment
;^^^^ source.ahk > keyword.control.flow.goto.ahk
;     ^^^^^ source.ahk > entity.name.label.ahk
;           ^^^^^^^^^ comment.line.ahk

 goto("label")
;^^^^ source.ahk > keyword.control.flow.goto.ahk
;     ^ source.ahk > meta.group.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.begin.ahk
;      ^^^^^ source.ahk > meta.group.ahk > meta.string.ahk > string.quoted.double.ahk
;           ^ source.ahk > meta.group.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.end.ahk

 goto(dynamic_label)
;^^^^ source.ahk > keyword.control.flow.goto.ahk
;     ^^^^^^^^^^^^^ source.ahk > meta.group.ahk > variable.other.ahk

goto( ; comment
;     ^^^^^^^^^ comment.line.ahk
  ; comment
; ^^^^^^^^^ comment.line.ahk
  "with_comment" ; comment
; ^^^^^^^^^^^^^^ source.ahk - invalid.illegal.label.ahk
;                ^^^^^^^^^ comment.line.ahk
  ; comment
; ^^^^^^^^^ comment.line.ahk
  /* block comment */
; ^^^^^^^^^^^^^^^^^^^ comment.block.ahk
)

goto( ; comment
;     ^^^^^^^^^ comment.line.ahk
  ; comment
; ^^^^^^^^^ comment.line.ahk
  with_comment ; comment
; ^^^^^^^^^^^^ source.ahk - invalid.illegal.label.ahk
;              ^^^^^^^^^ comment.line.ahk
  ; comment
; ^^^^^^^^^ comment.line.ahk
  /* block comment */
; ^^^^^^^^^^^^^^^^^^^ comment.block.ahk
)

 break ; comment
;^^^^^ source.ahk > keyword.control.flow.break.ahk
;     ^^^^^^^^^^ source.ahk

 break 1 ; comment
;^^^^^ source.ahk > keyword.control.flow.break.ahk
;      ^ source.ahk > meta.number.integer.decimal.ahk > constant.numeric.value.ahk
;       ^^^^^^^^^^ source.ahk

 break label
;^^^^^ source.ahk > keyword.control.flow.break.ahk
;      ^^^^^ source.ahk > entity.name.label.ahk

 break(1)
;^^^^^ source.ahk > keyword.control.flow.break.ahk
;     ^ source.ahk > meta.group.ahk > punctuation.section.group.begin.ahk
;      ^ source.ahk > meta.group.ahk > meta.number.integer.decimal.ahk > constant.numeric.value.ahk
;       ^ source.ahk > meta.group.ahk > punctuation.section.group.end.ahk

 break("label")
;^^^^^ source.ahk > keyword.control.flow.break.ahk
;     ^ source.ahk > meta.group.ahk > punctuation.section.group.begin.ahk
;      ^ source.ahk > meta.group.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.begin.ahk
;       ^^^^^ source.ahk > meta.group.ahk > meta.string.ahk > string.quoted.double.ahk
;            ^ source.ahk > meta.group.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.end.ahk
;             ^ source.ahk > meta.group.ahk > punctuation.section.group.end.ahk


break( ; comment
;      ^^^^^^^^^ comment.line.ahk
  ; comment
; ^^^^^^^^^ comment.line.ahk
  "with_comment" ; comment
; ^^^^^^^^^^^^^^ source.ahk - invalid.illegal.label.ahk
;                ^^^^^^^^^ comment.line.ahk
  ; comment
; ^^^^^^^^^ comment.line.ahk
  /* block comment */
; ^^^^^^^^^^^^^^^^^^^ comment.block.ahk
)

 break (1)
;^^^^^ source.ahk > keyword.control.flow.break.ahk
;      ^^^ source.ahk > invalid.illegal.label.ahk


 continue ; comment
;^^^^^^^^ source.ahk > keyword.control.flow.continue.ahk
;         ^^^^^^^^^^ source.ahk

 continue 1 ; comment
;^^^^^^^^ source.ahk > keyword.control.flow.continue.ahk
;         ^ source.ahk > meta.number.integer.decimal.ahk > constant.numeric.value.ahk
;           ^^^^^^^^^^ source.ahk

 continue label
;^^^^^^^^ source.ahk > keyword.control.flow.continue.ahk
;         ^^^^^ source.ahk > entity.name.label.ahk

 continue(1)
;^^^^^^^^ source.ahk > keyword.control.flow.continue.ahk
;        ^ source.ahk > meta.group.ahk > punctuation.section.group.begin.ahk
;         ^ source.ahk > meta.group.ahk > meta.number.integer.decimal.ahk > constant.numeric.value.ahk
;          ^ source.ahk > meta.group.ahk > punctuation.section.group.end.ahk

 continue("label")
;^^^^^^^^ source.ahk > keyword.control.flow.continue.ahk
;        ^ source.ahk > meta.group.ahk > punctuation.section.group.begin.ahk
;         ^ source.ahk > meta.group.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.begin.ahk
;          ^^^^^ source.ahk > meta.group.ahk > meta.string.ahk > string.quoted.double.ahk
;               ^ source.ahk > meta.group.ahk > meta.string.ahk > string.quoted.double.ahk > punctuation.definition.string.end.ahk
;                ^ source.ahk > meta.group.ahk > punctuation.section.group.end.ahk


continue( ; comment
;         ^^^^^^^^^ comment.line.ahk
  ; comment
; ^^^^^^^^^ comment.line.ahk
  "with_comment" ; comment
; ^^^^^^^^^^^^^^ source.ahk - invalid.illegal.label.ahk
;                ^^^^^^^^^ comment.line.ahk
  ; comment
; ^^^^^^^^^ comment.line.ahk
  /* block comment */
; ^^^^^^^^^^^^^^^^^^^ comment.block.ahk
)

 continue (1)
;^^^^^^^^ source.ahk > keyword.control.flow.continue.ahk
;         ^^^ source.ahk > invalid.illegal.label.ahk


 return
;^^^^^^ source.ahk > keyword.control.flow.return.ahk

 return 1 + 2
;^^^^^^ source.ahk > keyword.control.flow.return.ahk
;       ^ source.ahk > meta.number.integer.decimal.ahk > constant.numeric.value.ahk
;       ^^^^^ source.ahk

 return(1)
;^^^^^^ source.ahk > keyword.control.flow.return.ahk
;      ^ source.ahk > meta.group.ahk > punctuation.section.group.begin.ahk
;       ^ source.ahk > meta.group.ahk > meta.number.integer.decimal.ahk > constant.numeric.value.ahk
;        ^ source.ahk > meta.group.ahk > punctuation.section.group.end.ahk

 return (1)
;^^^^^^ source.ahk > keyword.control.flow.return.ahk
;       ^ source.ahk > meta.group.ahk > punctuation.section.group.begin.ahk
;        ^ source.ahk > meta.group.ahk > meta.number.integer.decimal.ahk > constant.numeric.value.ahk
;         ^ source.ahk > meta.group.ahk > punctuation.section.group.end.ahk

 return (
;^^^^^^ source.ahk > keyword.control.flow.return.ahk
;       ^ source.ahk > meta.group.ahk > punctuation.section.group.begin.ahk
  1
; ^ source.ahk > meta.group.ahk > meta.number.integer.decimal.ahk > constant.numeric.value.ahk
)
; <- source.ahk > meta.group.ahk > punctuation.section.group.end.ahk

 throw ValueError("message")
;^^^^^ source.ahk > keyword.control.flow.throw.ahk
