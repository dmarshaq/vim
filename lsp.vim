" Enable diagnostics highlighting
let lspOpts = #{autoHighlightDiags: v:true}
autocmd User LspSetup call LspOptionsSet(lspOpts)

let lspServers = []

if executable('clangd')
    call add(lspServers, #{
                \ name: 'clangd',
                \ filetype: ['c', 'cpp'],
                \ path: exepath('clangd'),
                \ args: has('win32') && executable('gcc')
                \     ? ['--query-driver=' . substitute(fnamemodify(exepath('gcc'), ':h'), '\\', '/', 'g') . '/*']
                \     : []
                \ })
endif

if executable('typescript-language-server')
    call add(lspServers, #{
                \ name: 'typescriptlang',
                \ filetype: ['javascript', 'typescript'],
                \ path: exepath('typescript-language-server'),
                \ args: []
                \ })
endif

if executable('jdtls')
    call add(lspServers, #{
                \ name: 'jdtls',
                \ filetype: ['java'],
                \ path: exepath('jdtls'),
                \ args: []
                \ })
endif

if executable('pyright-langserver')
    call add(lspServers, #{
                \ name: 'pyright',
                \ filetype: ['python'],
                \ path: exepath('pyright-langserver'),
                \ args: ['--stdio']
                \ })
endif

if executable('ruff')
    call add(lspServers, #{
                \ name: 'ruff',
                \ filetype: ['python'],
                \ path: exepath('ruff'),
                \ args: ['server']
                \ })
endif

if executable('texlab')
    call add(lspServers, #{
                \ name: 'texlab',
                \ filetype: ['tex', 'bib'],
                \ path: exepath('texlab'),
                \ args: []
                \ })
endif

if executable('verible-verilog-ls')
    call add(lspServers, #{
                \ name: 'verible',
                \ filetype: ['verilog', 'systemverilog'],
                \ path: exepath('verible-verilog-ls'),
                \ args: []
                \ })
endif

" HLSL. Kept out of PATH on purpose: it ships its own dxcompiler.dll/dxil.dll,
" which could otherwise be picked up by D3D12 programs.
let s:shader_ls = exepath('shader-language-server')
if empty(s:shader_ls)
    let s:shader_ls = expand('~/.local/share/shader-language-server/shader-language-server')
                \ . (has('win32') ? '.exe' : '')
endif

if executable(s:shader_ls)
    call add(lspServers, #{
                \ name: 'shader-ls',
                \ filetype: ['hlsl'],
                \ path: s:shader_ls,
                \ args: ['--stdio', '--hlsl'],
                \ workspaceConfig: {'shader-validator': {'severity': 'warning'}}
                \ })
endif

" Vim only detects *.hlsl by default.
autocmd BufNewFile,BufRead *.hlsli setfiletype hlsl

autocmd User LspSetup call LspAddServer(lspServers)

" Key mappings
nnoremap gd :LspGotoDefinition<CR>
nnoremap gr :LspShowReferences<CR>
nnoremap K  :LspHover<CR>
nnoremap <leader>ld :LspDiag current<CR>
nnoremap ca :LspCodeAction<CR>
nnoremap <leader>nd :LspDiag next \| LspDiag current<CR>
nnoremap <leader>pd :LspDiag prev \| LspDiag current<CR>
inoremap <silent> <C-Space> <C-x><C-o>

" Set omnifunc for completion
autocmd FileType php setlocal omnifunc=lsp#complete

" Custom diagnostic sign characters
autocmd User LspSetup call LspOptionsSet(#{
    \   diagSignErrorText: '✘',
    \   diagSignWarningText: '▲',
    \   diagSignInfoText: '»',
    \   diagSignHintText: '⚑',
    \ })





