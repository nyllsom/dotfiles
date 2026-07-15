set tabstop=2
set softtabstop=2
set shiftwidth=2
set expandtab
set number

augroup IndentSettings
  autocmd!
  autocmd FileType c,cpp,lua  setlocal ts=2 sts=2 sw=2 noet
  autocmd FileType python     setlocal ts=4 sts=4 sw=4 et
augroup END
