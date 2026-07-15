set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab
set number

augroup IndentSettings
  autocmd!
  autocmd FileType c,cpp,lua  setlocal ts=4 sts=4 sw=4 noet
  autocmd FileType python     setlocal ts=4 sts=4 sw=4 et
augroup END
