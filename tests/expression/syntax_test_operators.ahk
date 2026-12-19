; SYNTAX TEST "Packages/AutoHotkey/AutoHotkey.sublime-syntax"

 !== == != ~= <= >=
;^^^ source.ahk > keyword.operator.comparison.ahk
;    ^^ source.ahk > keyword.operator.comparison.ahk
;       ^^ source.ahk > keyword.operator.comparison.ahk
;          ^^ source.ahk > keyword.operator.comparison.ahk
;             ^^ source.ahk > keyword.operator.comparison.ahk
;                ^^ source.ahk > keyword.operator.comparison.ahk

 -= += /= *= ^= &= |= .= := >>>= <<= >>= //=
;^^ source.ahk > keyword.operator.assignment.ahk
;   ^^ source.ahk > keyword.operator.assignment.ahk
;      ^^ source.ahk > keyword.operator.assignment.ahk
;         ^^ source.ahk > keyword.operator.assignment.ahk
;            ^^ source.ahk > keyword.operator.assignment.ahk
;               ^^ source.ahk > keyword.operator.assignment.ahk
;                  ^^ source.ahk > keyword.operator.assignment.ahk
;                     ^^ source.ahk > keyword.operator.assignment.ahk
;                        ^^ source.ahk > keyword.operator.assignment.ahk
;                           ^^^^ source.ahk > keyword.operator.assignment.ahk
;                                ^^^ source.ahk > keyword.operator.assignment.ahk
;                                    ^^^ source.ahk > keyword.operator.assignment.ahk
;                                        ^^^ source.ahk > keyword.operator.assignment.ahk

 ++ -- // ** - + / *
;^^ source.ahk > keyword.operator.arithmetic.ahk
;   ^^ source.ahk > keyword.operator.arithmetic.ahk
;      ^^ source.ahk > keyword.operator.arithmetic.ahk
;         ^^ source.ahk > keyword.operator.arithmetic.ahk
;            ^ source.ahk > keyword.operator.arithmetic.ahk
;              ^ source.ahk > keyword.operator.arithmetic.ahk
;                ^ source.ahk > keyword.operator.arithmetic.ahk
;                  ^ source.ahk > keyword.operator.arithmetic.ahk

 ?? && || ! IS OR NOT AND
;^^ source.ahk > keyword.operator.logical.ahk
;   ^^ source.ahk > keyword.operator.logical.ahk
;      ^^ source.ahk > keyword.operator.logical.ahk
;         ^ source.ahk > keyword.operator.logical.ahk
;           ^^ source.ahk > keyword.operator.logical.ahk
;              ^^ source.ahk > keyword.operator.logical.ahk
;                 ^^^ source.ahk > keyword.operator.logical.ahk
;                     ^^^ source.ahk > keyword.operator.logical.ahk

 >>> >> << & | ^ ~
;^^^ source.ahk > keyword.operator.bitwise.ahk
;    ^^ source.ahk > keyword.operator.bitwise.ahk
;       ^^ source.ahk > keyword.operator.bitwise.ahk
;          ^ source.ahk > keyword.operator.bitwise.ahk
;            ^ source.ahk > keyword.operator.bitwise.ahk
;              ^ source.ahk > keyword.operator.bitwise.ahk
;                ^ source.ahk > keyword.operator.bitwise.ahk

 < > =
;^ source.ahk > keyword.operator.comparison.ahk
;  ^ source.ahk > keyword.operator.comparison.ahk
;    ^ source.ahk > keyword.operator.comparison.ahk

 .
;^ source.ahk > keyword.operator.concatenation.ahk
