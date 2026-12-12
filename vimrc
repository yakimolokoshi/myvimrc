" myvimrc の入口。~/.vimrc からこのファイルへリンクを張って使う（install.sh が行う）
" 表示やキー操作などの設定本体は plugin/ にある
set encoding=utf-8
scriptencoding utf-8

" このリポジトリの場所（リンク元をたどって求める）
let s:repo = fnamemodify(resolve(expand('<sfile>:p')), ':h')

if empty(globpath(&runtimepath, 'autoload/plug.vim'))
  echomsg 'vim-plug がありません。次を実行してください: ' . s:repo . '/install.sh'
  finish
endif

call plug#begin('~/.vim/plugged')

" 操作
Plug 'preservim/nerdtree'               " ディレクトリのツリー表示
Plug 't9md/vim-quickhl'                 " 単語のハイライト
Plug 'tpope/vim-obsession'              " セッションの自動保存

" Git・差分
Plug 'tpope/vim-fugitive'
Plug 'chrisbra/vim-diff-enhanced'

" コード
Plug 'dense-analysis/ale'               " 構文チェック
Plug 'Shougo/neosnippet.vim'
Plug 'Shougo/neosnippet-snippets'
Plug 'lighttiger2505/gtags.vim'
if executable('ctags')
  Plug 'vim-scripts/taglist.vim'        " 関数一覧（ctags がないと警告が出る）
endif

" 表示
Plug 'aklt/plantuml-syntax'
Plug 'vim-scripts/AnsiEsc.vim'

" このリポジトリの plugin/ を読み込む（Plug には s: 変数を直接渡せない）
execute 'Plug' string(s:repo)

call plug#end()
