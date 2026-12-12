# myvimrc

個人用の Vim 設定。

## 別の環境で使う

必要なもの: `vim`, `git`, `curl`

```sh
git clone https://github.com/yakimolokoshi/myvimrc.git ~/myvimrc
~/myvimrc/install.sh --ctags
```

- `--ctags` は関数一覧に使う universal-ctags も入れる（apt と sudo を使う）。不要なら外す
- 既存の `~/.vimrc` は `~/.vimrc.<日時>.bak` に退避する
- クローンした場所は、導入後に動かさない（動かしたら `install.sh` を再実行する）

## 更新を反映する

```sh
cd ~/myvimrc && git pull && ./install.sh
```

## 構成

- `vimrc`: 入口。プラグインの一覧（`~/.vimrc` のリンク先）
- `plugin/`: 表示やキー操作などの設定本体
- `install.sh`: 導入と更新
- `~/.vim/plugged/`: プラグインの導入先（[vim-plug](https://github.com/junegunn/vim-plug) が管理）

## 任意のツール

- `ctags`: 関数一覧（`Ctrl-f`）とタグ移動
- `gtags`（GNU GLOBAL）: `gi`, `gu`, `gk`, `gj`。`install.sh` では入らない

## 元に戻す

```sh
rm ~/.vimrc                                # リンクだけが消える
mv ~/.vimrc.<日時>.bak ~/.vimrc            # 退避した設定がある場合
rm -r ~/.vim/plugged ~/.vim/autoload/plug.vim
```
