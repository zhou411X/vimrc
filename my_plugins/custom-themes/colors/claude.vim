" Claude. Use :set background=light or :set background=dark to switch.
" Like the Claude Light/Mirage editor themes, build on Ayu's syntax groups.
runtime colors/AyuMirage.vim
let g:colors_name = 'claude'

let s:none = ['NONE', 'NONE']
let s:clay = ['#d97757', 173]
let s:ink = ['#141413', 233]
let s:paper = ['#faf9f5', 231]

" Pair each RGB color with its xterm-256 equivalent.
if &background ==# 'light'
  let s:fg      = s:ink
  let s:bg      = s:paper
  let s:panel   = ['#f5f4ed', 255]
  let s:popup   = ['#ffffff', 231]
  let s:line    = ['#f0eee6', 254]
  let s:border  = ['#e8e6dc', 253]
  let s:muted   = ['#6b6962', 241]
  let s:select  = ['#f3ddcf', 224]
  let s:search  = ['#fae8b6', 223]
  let s:match   = ['#efb49a', 216]
  let s:accent  = ['#a64323', 130]
  let s:red     = ['#b53333', 124]
  let s:green   = ['#526b32', 58]
  let s:blue    = ['#28618a', 25]
  let s:gold    = ['#89550e', 94]
  let s:violet  = ['#795491', 96]
  let s:teal    = ['#246a64', 23]
  let s:added   = ['#e2edd7', 194]
  let s:removed = ['#f9dfdc', 224]
  let s:changed = ['#dfeaf3', 153]
  let s:diff    = ['#b9d6ea', 152]
else
  let s:fg      = s:paper
  let s:bg      = ['#262624', 235]
  let s:panel   = ['#1f1e1d', 234]
  let s:popup   = ['#30302e', 236]
  let s:line    = ['#32312e', 236]
  let s:border  = ['#3d3d3a', 237]
  let s:muted   = ['#b0aea5', 248]
  let s:select  = ['#533a31', 95]
  let s:search  = ['#59482f', 58]
  let s:match   = ['#773f2c', 88]
  let s:accent  = ['#ee9771', 209]
  let s:red     = ['#f28b82', 210]
  let s:green   = ['#bcd1a2', 151]
  let s:blue    = ['#8fc0e6', 110]
  let s:gold    = ['#efc27e', 222]
  let s:violet  = ['#d4b6e6', 182]
  let s:teal    = ['#8bcec4', 116]
  let s:added   = ['#303e2c', 22]
  let s:removed = ['#4c302e', 52]
  let s:changed = ['#2b3b48', 23]
  let s:diff    = ['#364f65', 60]
endif

function! s:Hi(group, fg, bg, style) abort
  execute 'highlight' a:group
        \ 'guifg=' . a:fg[0] 'guibg=' . a:bg[0] 'gui=' . a:style
        \ 'ctermfg=' . a:fg[1] 'ctermbg=' . a:bg[1] 'cterm=' . a:style
        \ 'term=' . a:style
endfunction

call s:Hi('Normal', s:fg, s:bg, 'NONE')
call s:Hi('Cursor', s:ink, s:clay, 'NONE')
call s:Hi('CursorLine', s:none, s:line, 'NONE')
call s:Hi('ColorColumn', s:none, s:border, 'NONE')
call s:Hi('LineNr', s:muted, s:panel, 'NONE')
call s:Hi('CursorLineNr', s:accent, s:line, 'bold')
call s:Hi('SignColumn', s:fg, s:panel, 'NONE')
call s:Hi('Folded', s:muted, s:line, 'italic')
call s:Hi('NonText', s:muted, s:none, 'NONE')
call s:Hi('VertSplit', s:border, s:panel, 'NONE')
call s:Hi('StatusLine', s:fg, s:border, 'bold')
call s:Hi('TabLineSel', s:accent, s:bg, 'bold')
highlight! link FoldColumn LineNr
highlight! link Conceal NonText
highlight! link StatusLineNC LineNr
highlight! link TabLine LineNr
highlight! link TabLineFill TabLine
highlight! link ToolbarLine SignColumn

call s:Hi('Visual', s:fg, s:select, 'NONE')
call s:Hi('Search', s:fg, s:search, 'NONE')
call s:Hi('IncSearch', s:ink, s:clay, 'bold')
call s:Hi('MatchParen', s:fg, s:match, 'bold')
call s:Hi('Pmenu', s:fg, s:popup, 'NONE')
call s:Hi('PmenuSel', s:fg, s:select, 'bold')
call s:Hi('PmenuSbar', s:none, s:border, 'NONE')
call s:Hi('PmenuThumb', s:none, s:muted, 'NONE')
call s:Hi('PmenuMatch', s:accent, s:popup, 'bold')
call s:Hi('PmenuMatchSel', s:accent, s:select, 'bold')
call s:Hi('FloatBorder', s:muted, s:popup, 'NONE')
highlight! link VisualNOS Visual
highlight! link ToolbarButton PmenuSel
highlight! link NormalFloat Pmenu

" Use a darker clay for small text on paper and a lighter tint on charcoal.
call s:Hi('Comment', s:muted, s:none, 'italic')
call s:Hi('Identifier', s:fg, s:none, 'NONE')
call s:Hi('Statement', s:accent, s:none, 'NONE')
call s:Hi('Type', s:blue, s:none, 'NONE')
call s:Hi('Function', s:gold, s:none, 'NONE')
call s:Hi('Constant', s:violet, s:none, 'NONE')
call s:Hi('String', s:green, s:none, 'NONE')
call s:Hi('Special', s:teal, s:none, 'NONE')
call s:Hi('Todo', s:accent, s:line, 'bold')
call s:Hi('Title', s:accent, s:none, 'bold')
call s:Hi('Underlined', s:blue, s:none, 'underline')
call s:Hi('ErrorMsg', s:red, s:none, 'bold')
call s:Hi('Error', s:red, s:none, 'underline')
highlight! link SpecialComment Comment
highlight! link Delimiter Identifier
highlight! link Operator Statement
highlight! link Keyword Statement
highlight! link Conditional Statement
highlight! link Repeat Statement
highlight! link Exception Statement
highlight! link StorageClass Statement
highlight! link Label Type
highlight! link Structure Type
highlight! link Typedef Type
highlight! link Number Constant
highlight! link Float Constant
highlight! link Boolean Constant
highlight! link Character String
highlight! link SpecialChar Special
highlight! link PreProc Special
highlight! link Include PreProc
highlight! link PreCondit PreProc
highlight! link Define PreProc
highlight! link Macro PreProc
highlight! link Directory Type
highlight! link Question Title
highlight! link MoreMsg Title
highlight! link ModeMsg Title
highlight! link WarningMsg Statement
highlight! link Ignore NonText
highlight! link DiagnosticError ErrorMsg
highlight! link DiagnosticWarn WarningMsg
highlight! link DiagnosticInfo Type
highlight! link DiagnosticHint Comment

call s:Hi('DiffAdd', s:none, s:added, 'NONE')
call s:Hi('DiffDelete', s:red, s:removed, 'NONE')
call s:Hi('DiffChange', s:none, s:changed, 'NONE')
call s:Hi('DiffText', s:fg, s:diff, 'bold')
highlight! link diffAdded String
highlight! link diffRemoved ErrorMsg
highlight! link diffChanged Type
highlight! link diffLine Constant
highlight! link GitSignsAdd diffAdded
highlight! link GitSignsChange diffChanged
highlight! link GitSignsDelete diffRemoved
