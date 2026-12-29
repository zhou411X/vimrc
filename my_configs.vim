if has('termguicolors')
  set termguicolors
endif

set background=dark
"set background=light
"set notermguicolors
"let g:solarized_termcolors = 256
"colorscheme solarized
"colorscheme peaksea
"colorscheme papercolor
colorscheme claude
"colorscheme gruvbox
"colorscheme TokyoNight
"colorscheme TokyoNightStorm
"colorscheme NightOwlNoItalics
"colorscheme FaultySchematics
"colorscheme DragonBeige
"colorscheme ClawBeige
"colorscheme Breadog
"colorscheme RetroTheme
"colorscheme Ayu
"colorscheme AyuMirage
"colorscheme monokai
"colorscheme VintageLight

set signcolumn=no
set nu
set hls
set ic
set mouse=a

" Use two spaces for indentation in user-specific settings.
set expandtab
set shiftwidth=2
set tabstop=2
set softtabstop=2

" Disable automatic insertion of matching brackets and quotes.
let g:AutoPairs = {}
" Keep native backspace behavior, including on Vim comment-only lines.
let g:AutoPairsMapBS = 0
let g:AutoPairsMapCh = 0

 " C/C++ 括号内换行时，与左括号后的第一个字符对齐。
 autocmd FileType c,cpp setlocal cinoptions+=(0

" Jump directly for one tag; list candidates when multiple tags match.
nnoremap <C-]> g<C-]>
