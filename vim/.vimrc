syntax on
colorscheme molokai
" cool kék a homescreenen:
" colorscheme atom-dark
set termguicolors
set number
set relativenumber

" make current/focused line number yellow:
"set number
"set cursorline
"set cursorlineopt=number
"highlight CursorLineNr ctermfg=Yellow guifg=#FFFF00 gui=bold

set ruler
set is hls
autocmd BufNewFile,BufRead *.school_aliases,*.git_aliases set syntax=sh
let g:monokai_term_italic = 1
let g:monokai_gui_italic = 1
cmap w!! w !sudo tee % > /dev/null
set re=0 "needed for TypeScript files throwing: 'redrawtime' exceeded, syntax highlighting disabled
" after Primeagen DSA course:
set autoindent
set tabstop=4
set colorcolumn=80

" 42 Header, invoke with F1 or !Stdheader
let g:user42 = "borban"
let g:mail42 = "borban@student.42.fr"
