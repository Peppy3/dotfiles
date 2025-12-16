" Vim syntax file
" Language:     x86 gnu assembly
" Maintainer:   No one
" Last Change:  2025 Dec 4
"
" Options: 
"   g:x86gas_custom_highlight       Use custom source highlighting
"   

if exists("b:current_syntax")
  finish
endif

syn clear

syn case ignore

syn match x86Escape display contained "\\\%(\o\+\|[Xx]\x\+\|.\)"
syn region x86String start=/\"/ end=/\"/ skip=/\\\\\|\\/ contains=x86Escape excludenl extend

syn match x86Char "'\\\=." contains=x86Escape

syn keyword x86Todo contained TODO FIXME XXX NOTE
syn region x86Comment start="/\*" end="\*/" contains=x86Todo,@Spell extend

" C++/C99 signle line comments in gnu assmebly are undocumented. 
" You can not use a backslash to continue the comment on the next line
syn region x86Comment start="^\s*\zs//" end="$" keepend contains=x86Todo,@Spell

syn match x86Macargs contained "\\\%([A-Za-z_][A-Za-z0-9_]*\|@\)"hs=s+1

syn match x86Symbol "\<[A-Za-z_.][A-Za-z0-9_.]*\>"
syn match x86LabelDef "[A-Za-z_.][A-Za-z0-9_.]*:"he=e-1

syn match x86Number "\<0\o\+\>"
syn match x86Number "\<\d\+\>"
syn match x86Number "\<0x\x\+\>"
syn match x86Number "\<0b[01]*\>"
syn match x86Number "\<0[edfghprs][+-]\=\d*\%(\.\d\=\)\%(e[+-]\=\d\+\)\=}\>"
syn match x86Number "[+-]\=Inf\|\<NaN\>"

syn match x86Opcode "^\s*\($\k\|.$+:\)\=\zs[A-Za-z][A-Za-z0-9]*\ze\(\s\|$\)"

syn region x86Macro
    \ matchgroup=x86MacroStart start="^\.macro"
    \ matchgroup=x86MacroEnd end="^\.endm$"
    \ contains=ALL


syn keyword x86Register al bl cl dl sil dil spl bpl r8b r9b r10b r11b r12b r13b r14b r15b
syn keyword x86Register ah bh ch dh
syn keyword x86Register ax bx cx dx si di sp bp r8w r9w r10w r11w r12w r13w r14w r15w ip
syn keyword x86Register eax ebx ecx edx esi edi esp ebp r8d r9d r10d r11d r12d r13d r14d r15d eip
syn keyword x86Register rax rbx rcx rdx rsi rdi rsp rbp r8 r9 r10 r11 r12 r13 r14 r15 rip

syn keyword x86Register xmm0 xmm1 xmm2 xmm3 xmm4 xmm5 xmm6 xmm7 xmm8 xmm9 xmm10 xmm11 xmm12 xmm13 xmm14 xmm15
syn keyword y86Register ymm0 ymm1 ymm2 ymm3 ymm4 ymm5 ymm6 ymm7 ymm8 ymm9 ymm10 ymm11 ymm12 ymm13 ymm14 ymm15
syn keyword z86Register zmm0 zmm1 zmm2 zmm3 zmm4 zmm5 zmm6 zmm7 zmm8 zmm9 zmm10 zmm11 zmm12 zmm13 zmm14 zmm15

syn keyword x86IntelType BYTE WORD DWORD QWORD XMMWORD YMMWORD ZMMWORD PTR

syn match x86Directive "\.intel_syntax\>"

syn match x86Define "\.equiv\>"
syn match x86Define "\.equ\>"
syn match x86Define "\.set\>"

syn match x86Type "\.ascii\>"
syn match x86Type "\.asciz\>"
syn match x86Type "\.byte\>"
syn match x86Type "\.double\>"
syn match x86Type "\.float\>"
syn match x86Type "\.hword\>"
syn match x86Type "\.int\>"
syn match x86Type "\.long\>"
syn match x86Type "\.octa\>"
syn match x86Type "\.quad\>"
syn match x86Type "\.short\>"
syn match x86Type "\.single\>"
syn match x86Type "\.sleb128\>"
syn match x86Type "\.string\>"
syn match x86Type "\.word\>"


syn match x86Section "\.section\>"
syn match x86Section "\.text\>"
syn match x86Section "\.data\>"
syn match x86Section "\.rodata\>"
syn match x86Section "\.bss\>"

syn match x86Condition "\.if\>"
syn match x86Condition "\.ifdef\>"
syn match x86Condition "\.ifndef\>"
syn match x86Condition "\.ifnotdef\>"
syn match x86Condition "\.else\>"
syn match x86Condition "\.endif\>"

syn match x86Directive "\.align\>"
syn match x86Directive "\.balign\>"
syn match x86Directive "\.balignw\>"
syn match x86Directive "\.balignl\>"
syn match x86Directive "\.comm\>"
syn match x86Directive "\.data\>"
syn match x86Directive "\.def\>"
syn match x86Directive "\.desc\>"
syn match x86Directive "\.dim\>"
syn match x86Directive "\.eject\>"
syn match x86Directive "\.endef\>"
syn match x86Directive "\.err\>"
syn match x86Directive "\.extern\>"
syn match x86Directive "\.file\>"
syn match x86Directive "\.fill\>"
syn match x86Directive "\.global\>"
syn match x86Directive "\.globl\>"
syn match x86Directive "\.ident\>"
syn match x86Directive "\.include\>"
syn match x86Directive "\.irp\>"
syn match x86Directive "\.irpc\>"
syn match x86Directive "\.lcomm\>"
syn match x86Directive "\.lflags\>"
syn match x86Directive "\.line\>"
syn match x86Directive "\.linkonce\>"
syn match x86Directive "\.ln\>"
syn match x86Directive "\.mri\>"
syn match x86Directive "\.list\>"
syn match x86Directive "\.nolist\>"
syn match x86Directive "\.org\>"
syn match x86Directive "\.p2align\>"
syn match x86Directive "\.psize\>"
syn match x86Directive "\.rept\>"
syn match x86Directive "\.sbttl\>"
syn match x86Directive "\.size\>"
syn match x86Directive "\.skip\>"
syn match x86Directive "\.space\>"
syn match x86Directive "\.stabd\>"
syn match x86Directive "\.symver\>"
syn match x86Directive "\.tag\>"
syn match x86Directive "\.type\>"
syn match x86Directive "\.val\>"
syn match x86Directive "\.weak\>"


syn case match

if exists('g:x86gas_custom_highlight') && g:x86gas_custom_highlight
    hi x86Number ctermbg=NONE ctermfg=magenta cterm=NONE
    hi x86Type ctermbg=NONE ctermfg=lightgreen cterm=NONE
    hi x86Section ctermbg=NONE ctermfg=yellow cterm=NONE
    hi x86Condition ctermbg=NONE ctermfg=blue cterm=NONE
    hi x86MacroStart ctermbg=NONE ctermfg=blue cterm=NONE
    hi x86MacroEnd ctermbg=NONE ctermfg=blue cterm=NONE
    hi x86Macargs ctermbg=NONE ctermfg=green cterm=NONE
    hi x86Define ctermbg=NONE ctermfg=lightblue cterm=NONE
    hi x86Escape ctermbg=NONE ctermfg=blue cterm=NONE
    hi x86String ctermbg=NONE ctermfg=magenta cterm=NONE
    hi x86Char ctermbg=NONE ctermfg=magenta cterm=NONE
    hi x86Directive ctermbg=NONE ctermfg=yellow cterm=NONE
    hi x86Todo ctermbg=NONE ctermfg=white cterm=bold
    hi x86Comment ctermbg=NONE ctermfg=grey cterm=NONE
    hi x86Symbol ctermbg=NONE ctermfg=NONE cterm=bold
    hi x86LabelDef ctermbg=NONE ctermfg=lightblue cterm=bold
    hi x86Register ctermbg=NONE ctermfg=lightblue cterm=bold
    hi x86IntelType ctermbg=NONE ctermfg=NONE cterm=NONE
    hi x86Opcode ctermbg=NONE ctermfg=NONE cterm=NONE
else
    hi def link x86Number       Number
    hi def link x86Type         Type
    hi def link x86Section      Statement
    hi def link x86Condition    PreCondit
    hi def link x86MacroStart   Macro
    hi def link x86MacroEnd     Macro
    hi def link x86Macargs      Identifier
    hi def link x86Define       Statement
    hi def link x86Escape       SpecialChar
    hi def link x86String       String
    hi def link x86Char         Character
    hi def link x86Directive    Statement
    hi def link x86Todo         Todo
    hi def link x86Comment      Comment
    hi def link x86Symbol       Identifier
    hi def link x86LabelDef     Identifier
    hi def link x86Register     Identifier
    "hi def link x86IntelType    NONE
    "hi def link x86Opcode       NONE
endif

if !exists("b:current_syntax")
  let b:current_syntax = "x86gas"
endif
