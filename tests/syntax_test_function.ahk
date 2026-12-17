; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

 function_declaration(&param1? := true, &param*) ; comment
;^^^^^^^^^^^^^^^^^^^^ source.ahk > meta.function.ahk > entity.name.function.ahk
;                    ^ source.ahk > meta.function.parameters.ahk > punctuation.section.parameters.begin.ahk
;                     ^ source.ahk > meta.function.parameters.ahk > keyword.operator.reference.ahk
;                      ^^^^^^ source.ahk > meta.function.parameters.ahk > variable.parameter.ahk
;                            ^ source.ahk > meta.function.parameters.ahk > storage.modifier.optional.ahk
;                              ^^ source.ahk > meta.function.parameters.ahk > keyword.operator.assignment.ahk
;                                 ^^^^ source.ahk > meta.function.parameters.ahk > constant.language.boolean.true.ahk
;                                     ^ source.ahk > meta.function.parameters.ahk > punctuation.separator.parameters.ahk
;                                       ^ source.ahk > meta.function.parameters.ahk > keyword.operator.reference.ahk
;                                        ^^^^^ source.ahk > meta.function.parameters.ahk > variable.parameter.ahk
;                                             ^ source.ahk > meta.function.parameters.ahk > keyword.operator.variadic.ahk
;                                              ^ source.ahk > meta.function.parameters.ahk > punctuation.section.parameters.end.ahk
{
; <- source.ahk > meta.function.ahk > meta.block.ahk > punctuation.section.block.begin.ahk
  ; comment
; ^^^^^^^^^ source.ahk > meta.function.ahk > meta.block.ahk > comment.line.ahk
  variable := 1
; ^^^^^^^^ source.ahk > meta.function.ahk > meta.block.ahk > variable.other.readwrite.ahk
}
; <- source.ahk > meta.function.ahk > meta.block.ahk > punctuation.section.block.end.ahk

 function_call(&arg1?, true, 1, "string", args*)
;^^^^^^^^^^^^^ source.ahk > meta.function-call.identifier.ahk > variable.function.ahk
;             ^ source.ahk > meta.function-call.arguments.ahk > punctuation.section.arguments.begin.ahk
;              ^ source.ahk > meta.function-call.arguments.ahk > keyword.operator.reference.ahk
;               ^^^^ source.ahk > meta.function-call.arguments.ahk > variable.other.readwrite.ahk
;                   ^ source.ahk > meta.function-call.arguments.ahk > storage.modifier.optional.ahk
;                    ^ source.ahk > meta.function-call.arguments.ahk > punctuation.separator.arguments.ahk
;                      ^^^^ source.ahk > meta.function-call.arguments.ahk > constant.language.boolean.true.ahk
;                          ^ source.ahk > meta.function-call.arguments.ahk > punctuation.separator.arguments.ahk
;                            ^ source.ahk > meta.function-call.arguments.ahk > meta.number.integer.decimal.ahk constant.numeric.value.ahk
;                             ^ source.ahk > meta.function-call.arguments.ahk > punctuation.separator.arguments.ahk
;                               ^^^^^^^^ source.ahk > meta.function-call.arguments.ahk > meta.string.ahk > string
;                                       ^ source.ahk > meta.function-call.arguments.ahk > punctuation.separator.arguments.ahk
;                                         ^^^^ source.ahk > meta.function-call.arguments.ahk > variable.other.readwrite.ahk
;                                             ^ source.ahk > meta.function-call.arguments.ahk > keyword.operator.variadic.ahk
;                                              ^ source.ahk > meta.function-call.arguments.ahk > punctuation.section.arguments.end.ahk
