" grep設定
set grepprg=grep\ -rnIH\ --exclude-dir=.svn\ --exclude-dir=.git
autocmd QuickfixCmdPost grep copen
nnoremap <expr> <Space>g ':sil grep! ' . expand('<cword>') . ' * --include=*.c --include=*.h --include=*.cpp --include=*.hpp -nw'
nnoremap <expr> <Space>f ':sil grep! ' . expand('<cword>') . ' * --include=*.h -nw'
nnoremap <expr> <Space>G ':sil grep! -nia ' . @" . " " . @%
nnoremap <expr> <Space><C-g> ':sil grep! ' . @" . ' * --include=*.c --include=*.h --include=*.cpp -nw'
"vnoremap <expr> <Space>G ':sil grep! ' . @z . ' *'

" 選択範囲を検索
vnoremap <Space>g "zy:<C-u>sil grep! <C-r>=shellescape(@z, 1)<CR> * --include=*.c --include=*.h --include=*.cpp --include=*.hpp -nw
