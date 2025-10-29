"{Il|1}, {QO0}, {S5}, {Z2} Ilegali1 = O0o -_--|"""""""""""""""""""""""""""""""$
let g:loaded_python_provider=1
let g:loaded_python3_provider = 1
let g:loaded_ruby_provider = 1
let g:loaded_node_provider = 1
let loaded_gzip=1
let loaded_man=1
let g:loaded_tutor_mode_plugin=1
let g:loaded_vimballPlugin=1
let g:loaded_tarPlugin=1
let loaded_logiPat=1
let g:loaded_netrw=1
let g:loaded_netrwPlugin=1
let loaded_rrhelper=1
let loaded_spellfile_plugin=1
let g:loaded_zipPlugin=1
let g:loaded_getscriptPlugin=1
let g:loaded_2html_plugin=1
let $PAGER=''
let @/ = "" " clear the last used search

set backspace=indent,eol,start
set backupcopy=yes
set backupdir=~/.local/share/nvim/backup
set cedit=<Esc>
set clipboard^=unnamedplus
set cmdwinheight=1
set colorcolumn=79
set cpo+=y
set cursorcolumn
set cursorline
set directory=~/.local/share/nvim/swap
set dictionary=~/dot/dic.txt
set encoding=utf-8
set expandtab
set grepprg=rg\ --vimgrep
set guicursor=n:block,v:block,ve:block,o:ver100,i:hor100-CursorIM,r:hor100,c:block,ci:hor100,cr:hor100,sm:ver100
set hidden
set hlsearch
set ignorecase
set inccommand=nosplit
set incsearch
set laststatus=1
set lazyredraw
set listchars=tab:├─,extends:╼,precedes:╾,nbsp:╳,space:░
set maxmempattern=2000000
set modelines=0
set mouse=
set mousehide
set nofoldenable
set nolisp
set nomodeline
set nowrap
set nrformats=alpha,octal,hex,bin
set number
set omnifunc=syntaxcomplete#Complete
set path+=**
set re=1
set relativenumber
set ruler
set rulerformat=%35(%l,%c%V%=%P%)
set scrolloff=1
set shiftround
set shiftwidth=2
set showcmd
set showmatch
set smartcase
set softtabstop=2
set splitbelow
set splitright
set tabstop=2
set textwidth=79
set title
set wildmenu
set cpoptions=fF
set formatoptions=l
set noautoindent
set nocindent
set nosmartindent
set equalalways
set eadirection=hor

""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""$
nnoremap <nowait> <CR> :w<CR>
nnoremap <nowait> <Space>q :q<CR>
nnoremap <nowait> <Space>[ [c<Bar>zz
nnoremap <nowait> <Space>] ]c<Bar>zz

noremap <nowait> <Bslash><Bslash> :%retab<bar>%s/\\s\\+$//ge<bar>%le<CR>gg=G `` zz
noremap <nowait> <Bslash>w :set wrap!<CR>
augroup dummy
  au!
  au FileType * setlocal formatoptions=l
  au FileType python
        \ setlocal tabstop=4 shiftwidth=4 softtabstop=4
  au FileType python nnoremap<buffer> <silent> <Bslash><Bslash> :%!black
        \ --line-length 79
        \ --pyi
        \ --quiet
        \ --skip-string-normalization
        \ --target-version py38 - <CR> G
  au FileType html,mako,fsharp,css setlocal tabstop=2 shiftwidth=2 softtabstop=2
  au FileType html nnoremap<buffer> <silent> <Bslash><Bslash> :silent %!pup
        \ --pre  --indent 2  --plain<CR>
  au FileType json setlocal tabstop=2 shiftwidth=2 softtabstop=2
  au FileType json nnoremap<buffer> <Bslash><Bslash> :%!jj -p <CR>

  au FileType javascript,javascriptreact nnoremap<buffer>
        \ <silent> <nowait> <Bslash><Bslash> :%!jfx<CR>

  au FileType cs nnoremap<buffer>
        \ <silent> <nowait> <Bslash><Bslash> :!csfx -racsa '%:p' > /dev/null<CR><Bar><CR>

  au FileType sql nnoremap<buffer> <silent> <Bslash><Bslash> :%!pg_format
        \ --function-case 1
        \ --no-extra-line
        \ --spaces 2
        \ --keyword-case 1
        \ --type-case 1
        \ --no-space-function - <CR> G
augroup END

syntax enable

if $TERM == 'linux'
  set background=dark
  set notermguicolors
  colorscheme default
else
  set termguicolors

  "set background=dark
  "colorscheme papx

  set background=light
  colorscheme nvl

  "colorscheme papl
  "colorscheme nightvision
endif

nnoremap <F3> :call ShowHi()<CR>
noremap zx zz
noremap zz zt
noremap Y y$
noremap  n nzz
noremap  N Nzz
noremap  J gJ
inoremap <C-l> <Esc>
map ' `
nnoremap Q q
nnoremap q g;zz

nnoremap s :let @/='\\<' . expand('<cword>') . '\\>'<CR>nzz
noremap <silent> <nowait> <C-l> :nohlsearch<CR><C-l>
nnoremap <nowait> g; g;zz
nnoremap <nowait> <C-w><C-f> <C-w><C-f><Bar><C-w>L:wincmd p<Bar>vertical resize 83<Bar>:wincmd p<CR>
nnoremap <nowait> <C-W>q :echo 'win close'<CR>
nnoremap <nowait> <C-W>c :echo 'close'<CR>
nnoremap <nowait> <C-W><C-Q> :keepalt bd<CR>
nnoremap <nowait> <C-W><C-A> :%bd<CR>

nnoremap <nowait> <C-W><C-e> :vertical resize 83<CR>
noremap <expr> <nowait> <C-W><C-o> (len(getwininfo()) == 1) ?
      \":ball\<CR> \<C-W>\<C-=>" : "\<C-W>\<C-o>"
nnoremap <silent> <nowait> <C-q> :e#<CR>
nnoremap <silent> <nowait> <C-j> :Files<CR>
nnoremap <silent> <nowait> <C-k> :Buffers<CR>
nnoremap <silent> <nowait> <Up> :ls<CR>
nnoremap <silent> <nowait> <Left> :bp<CR>
nnoremap <silent> <nowait> <Down> :e#<CR>
nnoremap <silent> <nowait> <Right> :bn<CR>
noremap <nowait><Space>; "_
noremap <nowait><Space>' "a
noremap <nowait> <Space>/ :call ClrReg()<CR>
noremap <nowait> <Space>a "A
noremap <nowait> <Space><Space> :
noremap  <nowait> <Space>f :e .fdignore<CR>
noremap  <nowait> <Space>k :vs err.yml<Bar>wincmd p<Bar>vertical resize 83<Bar>wincmd p<CR>
noremap <silent> <nowait> <Space>0 :e $VIM/sysinit.vim<CR>
nnoremap <nowait> <Space>1  :so $VIM/sysinit.vim<CR>
nnoremap <nowait> <Space>2 :%s/<[^>]*>/\r&\r/g <Bar> g/^$/d<CR>
nnoremap <nowait> <Space>7  /"_.*ass\&.*ass
nnoremap <nowait> <Space>b :ball <CR> <C-W><C-p>
nnoremap <nowait> <Space>d :delm! <Bar> delm A-Z0-9 <Bar> echo 'DESTROYED ALL MARKS'<CR>
nnoremap <nowait> <Space>e :e <C-R>=expand("%:p:h") . "/" <CR>
nnoremap <nowait> <Space>v :vs <C-R>=expand("%:p:h") . "/" <CR>
nnoremap <nowait> <Space>w :w <C-R>=expand("%:p:h") . "/" <CR>
nnoremap <nowait> <Space>l :set list!<CR>
nnoremap <nowait> <Space>r :e<CR>
nnoremap <nowait> <Space>s :sp <C-R>=expand("%:p:h") . "/" <CR>
nnoremap <nowait> <Space>W :w <C-R>=expand("%:p") <CR>

" html
nnoremap <silent> <Space>-h :.!tail -n +2  /usr/share/nvim/snip.txt <Bar>
      \ head -n 10 <CR>
" shell
nnoremap <silent> <Space>-s :.!tail -n +13 /usr/share/nvim/snip.txt <Bar>
      \ head -n 19<CR>
" py
nnoremap <silent> <Space>-p :.!tail -n +33 /usr/share/nvim/snip.txt <Bar>
      \ head -n 1<CR>
" nod
nnoremap <silent> <Space>-n :.!tail -n +35 /usr/share/nvim/snip.txt <Bar>
      \ head -n 3<CR>
" jsx
nnoremap <silent> <Space>-j :.!tail -n +39 /usr/share/nvim/snip.txt <Bar>
      \ head -n 11<CR>

" FZF stuff
command! -bang -nargs=* W :echo 'rm -rf FZF*'
let s:fzf_options = "--multi --tabstop 4 --no-reverse --no-margin
      \ --preview '[[ $(file --mime {}) =~ binary ]] &&
      \ echo BINARY || < {}' --preview-window top:37%"
" files
let s:files_source = 'fd -HILp -t f -c never
      \ -E "*.swp" -E ".en" -E ".ex" -E ".git/" -E ".github/" -E ".gitignore"
      \ -E "__pycache__/" -E "node_modules/" -E ".env/"
      \ -E "*.jpg" -E "*.png" -E "*.gif" -E "*.jpeg" -E "*.webp"
      \ -E "*.ttf" -E "*.woff"
      \ --ignore-file .fdignore --ignore-file .gitignore 2> /dev/null'

command! -nargs=* -complete=file_in_path Files call fzf#run(fzf#wrap('files',
      \ {'source': s:files_source.shellescape(<q-args>),
      \ 'options': s:fzf_options}, 0))
" buffer
command! -nargs=* Buffers call fzf#run(fzf#wrap('buffers',
      \ {'source':map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), 'bufname(v:val)'),
      \ 'options': s:fzf_options}, 0))

function! ShowHi()
  echo 'hi<'.synIDattr(synID(line('.'),col('.'),1),'name').'>
        \trans<'.synIDattr(synID(line('.'),col('.'),0),'name').'>
        \lo<'.synIDattr(synIDtrans(synID(line('.'),col('.'),1)),'name').'>'
endfun

function! ClrReg()
  let regs=split('abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789/-"', '\zs')
  for r in regs
    call setreg(r, [])
  endfor
  echo 'REGISTERS RESET'
endfun

"┌────────┬───────────┬──────────┐
"│        │lookbehind │lookahead │
"├────────┼───────────┼──────────┤
"│positive│(atom)\@<= │(atom)\@= │
"├────────┼───────────┼──────────┤
"│negative│(atom)\@<! │(atom)\@! │
"└────────┴───────────┴──────────┘
"{I, l, 1}, {Q, O, 0}, {S, 5}, {Z, 2}"""Illegal1 = O0o""""""""""""""""""""""""$
