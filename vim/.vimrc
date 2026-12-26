" Set correct encoding.
scriptencoding utf-8
set encoding=utf-8

" Enable line numbers and syntax highlighting.
set number
syntax enable
filetype on
filetype plugin on

" Show and configure listchars.
set list
set listchars=trail:·,tab:→\ ,lead:·,nbsp:◦

" Configure spaces for intentation.
set tabstop=8 softtabstop=0
set shiftwidth=4
set smarttab
set expandtab

" Break at words.
set linebreak

" Enable cursorline.
set cursorline
colorscheme onehalfdark

" Whitespace highlighting.
highlight SpecialKey ctermfg=241 ctermbg=NONE guifg=#5c6370 guibg=NONE
highlight Trail ctermfg=NONE ctermbg=168 guifg=NONE guibg=#e06c75
autocmd InsertEnter * match Trail //
autocmd VimEnter,WinEnter,InsertLeave * match Trail /\s\+$/

" Set termguicolors if available.
if exists("+termguicolors") && exists("$COLORTERM")
    let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
    let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
    set termguicolors
endif

" Use fancy cursors in supporting terminals.
if &term =~ "tmux-.*" || &term =~ "xterm-.*" || &term =~ "alacritty"
    let &t_SI = "\<Esc>[6 q"
    let &t_SR = "\<Esc>[4 q"
    let &t_EI = "\<Esc>[2 q"
endif

" "TODO" highlighting
highlight Todo cterm=underline ctermfg=73 ctermbg=NONE gui=underline guifg=#56b6c2 guibg=NONE
syntax match Todo /TODO/

" configure status line
set laststatus=2
set statusline=%<\ %f\ %h%w%m%r%=%a\ B\ %n\ ::\ %Y\ @\ %(%l:%c%)\ %P\ 

" Configure color column.
set colorcolumn=+1
