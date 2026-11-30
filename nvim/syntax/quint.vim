" Vim syntax file
" Language: Quint
" Maintainer: Igor Konnov, Informal Systems, igor at informal.systems
" Source: https://github.com/informalsystems/quint/tree/main/editor-plugins/vim

if exists("b:current_syntax")
  finish
endif

let b:current_syntax = "quint"

" Comments
syn match quintComment "//.*$"
syn region quintComment start="/\*" end="\*/" fold

" Identifiers
syn match quintIdent "[a-zA-Z_][a-zA-Z0-9_]*"

" Numbers and strings
syn match quintNumber '-\?\(0x[0-9a-fA-F]\([0-9a-fA-F]\|_[0-9a-fA-F]\)*\|0\|[1-9]\([0-9]\|_[0-9]\)*\)'
syn region quintString start='"' end='"'

" Types and values
syn keyword quintType int str bool Set List Rec Tup
syn keyword quintTypedef type
syn keyword quintValue Bool Int Nat
syn keyword quintBoolValue false true

" Language declarations and conditionals
syn keyword quintCond if else
syn keyword quintDecl module import from export const var val def pure nondet action temporal assume run

" Standard operators
syn keyword quintStd Set List Map Rec Tup
syn keyword quintStd not and or iff implies all any as leadsTo
syn match quintOper "\^\|-\|+\|\*\|/\|%\|\.\|<-\|<\|>\|<=\|>=\|==\|!=\|=>\|->"
syn match quintDelim "[,;:]"

" Balanced delimiters
syn region quintBlock start="{" end="}" fold transparent contains=ALLBUT,quintCurlyError
syn match quintCurlyError "}"
syn region quintParen start="(" end=")" fold transparent contains=ALLBUT,quintParenError
syn match quintParenError ")"
syn region quintBrace start="\[" end="\]" fold transparent contains=ALLBUT,quintBraceError
syn match quintBraceError "\]"

hi def link quintComment Comment
hi def link quintIdent Identifier
hi def link quintType Type
hi def link quintTypedef Typedef
hi def link quintString String
hi def link quintNumber Number
hi def link quintBoolValue Boolean
hi def link quintValue Constant
hi def link quintDecl StorageClass
hi def link quintStd Statement
hi def link quintOper Operator
hi def link quintCond Conditional
hi def link quintDelim Delimiter
hi def link quintParenError Error
hi def link quintBraceError Error
hi def link quintCurlyError Error
