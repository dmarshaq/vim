" Essential options.
set number
set relativenumber

filetype plugin indent on
set expandtab
set shiftwidth=4
set softtabstop=4
set tabstop=4
set smartindent
set incsearch
set scrolloff=10

syntax on

" For window resizing
autocmd VimResized * wincmd =

" Vim 9.1+ highlight on yank.
silent! packadd! hlyank
