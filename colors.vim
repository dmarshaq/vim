" Windows console Vim defaults to 16 colors, which mangles 256-color schemes.
" Windows Terminal supports 24-bit color, so use the gui colors instead.
if has('win32') && !has('gui_running') && has('termguicolors')
    set termguicolors
endif

colorscheme gruber
set laststatus=2
