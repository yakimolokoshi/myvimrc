#!/usr/bin/env bash
# myvimrc を使えるようにする。何度実行してもよい。
#   ./install.sh          設定とプラグインを導入・更新する
#   ./install.sh --ctags  universal-ctags も導入する（apt と sudo を使う）
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
plug="$HOME/.vim/autoload/plug.vim"
with_ctags=0

case "${1:-}" in
  "") ;;
  --ctags) with_ctags=1 ;;
  *) echo "使い方: $0 [--ctags]" >&2; exit 2 ;;
esac

for c in vim git curl; do
  command -v "$c" >/dev/null || { echo "エラー: $c がありません" >&2; exit 1; }
done

# ctags（プラグインの構成に影響するので最初に行う）
if ! command -v ctags >/dev/null; then
  if [ "$with_ctags" = 1 ]; then
    command -v apt-get >/dev/null || { echo "エラー: apt 以外の環境では ctags を手動で入れてください" >&2; exit 1; }
    # 再起動の案内画面で止まらないようにする
    sudo env DEBIAN_FRONTEND=noninteractive NEEDRESTART_SUSPEND=1 \
      apt-get install -y universal-ctags
  else
    echo "注意: ctags がないため関数一覧は使えません（導入: $0 --ctags）"
  fi
fi

# ~/.vimrc をこのリポジトリへのリンクにする。既存のものは残す
if [ "$(readlink -f "$HOME/.vimrc" || true)" != "$repo/vimrc" ]; then
  if [ -e "$HOME/.vimrc" ] || [ -L "$HOME/.vimrc" ]; then
    backup="$HOME/.vimrc.$(date +%Y%m%d-%H%M%S).bak"
    mv "$HOME/.vimrc" "$backup"
    echo "既存の ~/.vimrc を退避: $backup"
  fi
  ln -s "$repo/vimrc" "$HOME/.vimrc"
fi

# vim-plug
if [ ! -f "$plug" ]; then
  curl -fsSL --create-dirs -o "$plug" \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
fi

# プラグイン（導入済みのものは更新）
echo "プラグインを導入しています..."
vim -es -u "$HOME/.vimrc" --noplugin -i NONE \
  -c 'PlugUpdate --sync' -c 'qa!' </dev/null >/dev/null 2>&1 || true

# 失敗を見逃さないよう、設定のエラーと、プラグインのフォルダの有無を確かめる
result="$(mktemp)"
trap 'rm -f "$result"' EXIT
echo "設定を確認できませんでした" >"$result"
vim -es -u "$HOME/.vimrc" --noplugin -i NONE \
  -c "call writefile((empty(v:errmsg) ? [] : [v:errmsg]) + keys(filter(copy(g:plugs), '!isdirectory(v:val.dir)')), '$result')" \
  -c 'qa!' </dev/null >/dev/null 2>&1 || true
if [ -s "$result" ]; then
  echo "エラー: 設定の読み込みか、次のプラグインの導入に失敗しました" >&2
  cat "$result" >&2
  exit 1
fi
echo "完了しました"
