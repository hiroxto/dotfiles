# dotfiles

UNIX / Linux / macOS 用の設定ファイル。

## 必要な環境

- Git
- Zsh
- cURL (自動インストールの場合)

## インストール

### 手動インストール

このリポジトリを `~/dotfiles` に clone してセットアップ用スクリプトを実行する。

```bash
$ git clone https://github.com/hiroxto/dotfiles.git ~/dotfiles
$ cd ~/dotfiles
$ zsh initialize.zsh
```

### 自動インストール

`scripts/utils/auto-install.bash` を使うと手動インストール相当の処理を自動で行える。

```bash
$ bash -c "$(curl -s https://raw.githubusercontent.com/hiroxto/dotfiles/refs/heads/main/scripts/utils/auto-install.bash)"
```

## ログインシェルの切り替え

ログインシェルが `zsh` になっていない場合，`chsh` を使って `zsh` に切り替える。
切り替え後は一旦ログアウトする。

```bash
$ which zsh
$ chsh
```

## .gitconfig の追加設定

`.gitconfig.local` に設定を書くことで，dotfiles で同期せずにローカルのみの設定を行える。

### GitHub CLI の設定

GitHub への接続に HTTPS を使う場合は設定を推奨する。

`gh auth login` でログインした後，`.gitconfig.local` に以下を追記する。

```gitconfig
[credential "https://github.com"]
    helper =
    helper = !gh auth git-credential
[credential "https://gist.github.com"]
    helper =
    helper = !gh auth git-credential
```

### PGP 署名の設定

dotfiles で設定される `.gitconfig` には PGP 署名の設定が含まれていない。
コミットを作成する環境では PGP 署名を有効にするため，必ず設定する。

`.gitconfig.local` に `user.signingkey`，`gpg.program`，`commit.gpgsign`，`tag.gpgsign` を設定すると PGP 署名ができるようになる。
```gitconfig
[user]
    signingkey = <signingkey>
[gpg]
    program = /opt/homebrew/bin/gpg
[commit]
    gpgsign = true
[tag]
    gpgsign = true
```

### Organization ごとの user 設定

仕事などで Organization のリポジトリにコミットを作成する場合は，その Organization で使うメールアドレスなどを必ず別途設定する。

`.gitconfig.local` で，特定のディレクトリ以下に対して別の設定を読み込むようにする。
`ghq` でリポジトリを管理する場合は以下のようになる。

```gitconfig
[includeIf "gitdir:~/ghq/github.com/your-organization"]
    path = ~/.gitconfig.organization
```

`.gitconfig.organization` を作成し，Organization 用の設定項目を書く。

```gitconfig
[user]
    name = Foo Bar
    email = foo@example.com
```

## 更新

`bin-dotfiles/pull-dotfiles` コマンドを実行すると，dotfiles 本体と dotfiles でインストールされているツール一式が更新される。
`bin-dotfiles/` にはパスが通っているため，`pull-dotfiles` だけで実行できる。

```bash
$ pull-dotfiles
```
