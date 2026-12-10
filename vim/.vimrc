set nocompatible
filetype plugin indent on
syntax enable

let mapleader = " "
let g:vim_markdown_folding_disabled = 1
let g:mkdp_open_to_the_world = 0
let g:mkdp_refresh_slow = 0

function! OpenMarkdownPreview(url)
  call system('open -a ' . shellescape('Google Chrome') . ' -n --args --new-window ' . shellescape(a:url) . ' >/dev/null 2>&1 &')
endfunction

let g:mkdp_browserfunc = 'OpenMarkdownPreview'

function! MarkdownPreview()
  if empty(expand('%:p'))
    echoerr 'Save the Markdown buffer before opening a preview'
    return
  endif
  execute '!glow --pager ' . shellescape(expand('%:p'))
endfunction

autocmd FileType markdown nnoremap <buffer> <leader>mp :call MarkdownPreview()<CR>
autocmd FileType markdown nnoremap <buffer> <leader><leader>p :MarkdownPreview<CR>

call plug#begin()

" List your plugins here
Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && npx --yes yarn install' }

call plug#end()
