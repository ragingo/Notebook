# modern-swift

このパッケージでは Swiftly で Swift の `main` ブランチ snapshot を検証します。
`.swift-version` には日付付きの snapshot を記録し、チーム内で同じ toolchain を
使えるようにします。Xcode に付属する Swift は置き換えず、パッケージ外では
Xcode の toolchain を使います。

## 初回セットアップ

Swiftly の pkg をダウンロードして、現在のユーザーのホームにインストールします。

```sh
curl -fL https://download.swift.org/swiftly/darwin/swiftly-1.1.2.pkg \
  -o "$HOME/Downloads/swiftly-1.1.2.pkg"
installer -pkg "$HOME/Downloads/swiftly-1.1.2.pkg" \
  -target CurrentUserHomeDirectory
```

初期化はパッケージ外（例: ホームディレクトリ）で実行します。
`--skip-install` で不要な stable toolchain のダウンロードを省きます。

```sh
cd ~
~/.swiftly/bin/swiftly init --skip-install
source ~/.swiftly/env.sh
swiftly use xcode --global-default
```

通常の初期化ではシェルの profile に Swiftly の PATH 設定が追加されます。
これは Swiftly の shim を使うための設定で、Xcode のインストールや toolchain は
変更しません。グローバル既定を `xcode` にすることで、パッケージ外では選択中の
Xcode の Swift が使われます。

## このパッケージで nightly を使う

以下の `cd` はリポジトリのルートで実行してください。

```sh
cd src/2026/Swift/modern-swift
swiftly install main-snapshot
swiftly use main-snapshot
swift --version
swift run
```

`swiftly use main-snapshot` は、インストール済みの最新 snapshot を日付付きで
`.swift-version` に記録します。このディレクトリ以下ではその snapshot が選ばれ、
通常どおり `swift run` できます。

## 最新 snapshot への更新

新しい nightly を試すときは、このディレクトリで再度実行します。
`.swift-version` も新しい日付に更新されます。

```sh
swiftly install main-snapshot
swiftly use main-snapshot
swift --version
swift run
```

## シェル profile を変更しない場合

Swiftly の初期化時に `--no-modify-profile` も指定します。以後は Swiftly を
明示的に呼び出すため、通常の `swift` コマンドや shell profile は変更されません。

```sh
cd ~
~/.swiftly/bin/swiftly init --skip-install --no-modify-profile
~/.swiftly/bin/swiftly use xcode --global-default

cd src/2026/Swift/modern-swift
~/.swiftly/bin/swiftly install main-snapshot
~/.swiftly/bin/swiftly use main-snapshot
~/.swiftly/bin/swiftly run swift --version
~/.swiftly/bin/swiftly run swift run
```
