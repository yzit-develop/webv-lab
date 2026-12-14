# webv-lab — Webシステム開発Ⅴ Linux演習（GitHub Codespaces）

このリポジトリは、**ブラウザ上の Linux（GitHub Codespaces）** で
Linux の基礎を実際に操作する演習用です。コマ29・30 で使います。

> この授業のハンズオンは3つに分かれています。
> - **攻撃・探索** … 教員が用意する演習サイト（ブラウザで開くだけ）
> - **サーバー設定・コード修正** … 各自PCの XAMPP
> - **Linux の実操作** … ここ（Codespaces） ← 本リポジトリ
>
> ここには攻撃対象アプリは置きません。XAMPP（Windows）では扱えない
> **ファイル権限と Linux コマンド**だけを扱います。

## 使い方

1. このリポジトリの緑の **「Code」→「Codespaces」→「Create codespace」** を押す。
2. 数十秒〜数分で、ブラウザ上に VS Code と Linux 環境が立ち上がる
   （初回に Apache のセットアップが自動で走る）。
3. 演習を進める:
   - **コマ29**: [lesson29/README.md](lesson29/README.md) — ファイル・ディレクトリと権限
   - **コマ30**: [lesson30/README.md](lesson30/README.md) — ログを読む（フィルタ系）
4. ターミナルは **Terminal → New Terminal**。
   Web ページは **PORTS タブ**のポート80、またはプレビューで開く（コマ29で使用）。

## ⚠️ 使い終わったら必ず停止する

Codespace は起動時間で無料枠を消費します。**演習が終わったら必ず停止**してください。

- 画面右下の緑の枠 →「Stop Current Codespace」、または
- https://github.com/codespaces で該当 Codespace を Stop。

放置してもしばらくで自動停止しますが、こまめに停止する習慣をつけてください。

## 収録内容

```
webv-lab/
├── .devcontainer/
│   ├── devcontainer.json   PHP + Apache 入りの環境定義
│   └── setup.sh            初回セットアップ（Apacheの公開先を lesson29 に向ける）
├── lesson29/                権限演習（Apacheが webroot/ を公開）
│   ├── webroot/            ← 公開フォルダ。ここで chmod を試す
│   ├── private/            ← 公開フォルダの外（Webから見えない例）
│   └── README.md
└── lesson30/                ログ読解演習
    ├── logs/               攻撃の痕跡を仕込んだサンプルログ
    └── README.md
```

## 注意

- ここで学ぶ内容は、自分のこの環境以外で悪用しないこと。
- サンプルログのIP・ユーザー名などは演習用のダミーです。
- 授業では GitHub Classroom 経由で配布される場合があります（教員の指示に従う）。
