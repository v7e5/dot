if exists("g:did_load_filetypes")
  finish
endif

augroup filetypedetect
  au BufRead,BufNewFile *.sh,/usr/local/bin/XXX,PKGBUILD setfiletype zsh
  au BufRead,BufNewFile *.js,*.mjs,*.ts,/usr/local/bin/NNN setfiletype javascript
  au BufRead,BufNewFile *.lua,/usr/local/bin/LOO setfiletype lua
  au BufRead,BufNewFile *.css setfiletype css
  au BufRead,BufNewFile /etc/nginx/*.conf setfiletype nginx
  au BufRead,BufNewFile *.conf setfiletype confini
  au BufRead,BufNewFile *.html setfiletype html
  au BufRead,BufNewFile *.py setfiletype python
  au BufRead,BufNewFile *.md setfiletype markdown
  au BufRead,BufNewFile *.diff setfiletype diff
  au BufRead,BufNewFile *.cs,*.csx setfiletype cs
  au BufRead,BufNewFile *.fs,*.fsx setfiletype fsharp
  au BufRead,BufNewFile *.lua setfiletype lua
  au BufRead,BufNewFile *.yml setfiletype yaml
  au BufRead,BufNewFile *.json setfiletype json
  au BufRead,BufNewFile *.vim setfiletype vim
  au BufRead,BufNewFile *.sql setfiletype sql
  au BufRead,BufNewFile *.xml,*.config,*.svg,*.csproj,*.fsproj,*.xaml setfiletype xml
  au BufRead,BufNewFile *.razor,*.cshtml setfiletype razor
  au BufRead,BufNewFile *.jsx,*.tsx setfiletype javascriptreact
  au BufRead,BufNewFile .gitignore,.fdignore setfiletype gitignore
  au BufRead,BufNewFile COMMIT_EDITMSG setfiletype gitcommit
augroup END

let g:did_load_filetypes = 1
