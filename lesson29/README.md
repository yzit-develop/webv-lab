# lesson29 ファイル・ディレクトリと権限（Linux基礎①）

XAMPP（Windows）では扱えなかった「本物の Linux の権限」を、ここで実際に操作する。

VS Code のメニュー **Terminal → New Terminal** でターミナルを開いて進める。
Webページは、下の「ポート」タブ（またはポート80のプレビュー）で開く。

---

## 1. まず見る：ディレクトリとパス

```bash
pwd                 # 今いる場所（カレントディレクトリ）
ls -la              # 隠しファイル(.)も含めて詳細表示
cd lesson29/webroot  # 相対パスで移動
pwd
cd /                # 絶対パスで一番上へ
cd -                # 直前の場所に戻る
```

`ls -la` の左端 `-rw-r--r--` が**権限**。左から
「種別 / 所有者(u) / グループ(g) / その他(o)」の rwx（読=r 書=w 実行=x）。

## 2. 権限を落とすと Apache が読めなくなる

`report.txt` は今 `644`（所有者rw、その他r）で、Apache(www-data)も**その他**として読める。

```bash
cd ~/../workspaces/*/lesson29/webroot    # webroot へ（またはVS Codeで cd）
ls -la report.txt                        # 現在の権限を確認
chmod 600 report.txt                     # その他の読み(r)を外す
ls -la report.txt
```

ブラウザで `report.txt` を再読み込み → **403 Forbidden**。
Apache は www-data として動くが、その他(o)に読み権が無いので読めない。

```bash
chmod 644 report.txt                     # 読み権を戻す
```

再読み込みすると、また読める。**「Webサーバーが読めるかどうかは権限で決まる」**を体験する。

## 3. ディレクトリの実行権(x)

ディレクトリの `x` は「中に入れる（たどれる）」権限。

```bash
chmod 700 secret        # その他から r と x を外す
```

ブラウザで `secret/` を開く → 403。

```bash
chmod 755 secret        # 戻す
```

## 4. 誰が動かしている？（www-data と最小権限）

```bash
whoami                  # あなた（vscode）
ps aux | grep apache    # apache は www-data で動いている
id www-data
```

Web サーバーは **www-data** という専用ユーザーで動く。もし Apache が
書き込み権や余計な権限を持っていると、脆弱性を突かれた時の被害が大きくなる。
→ **必要最小限の権限しか与えない（最小権限の原則）**。

`chown`（所有者変更）は管理者権限が要る:

```bash
sudo chown www-data:www-data report.txt   # 所有者を www-data に
ls -la report.txt
sudo chown vscode:vscode report.txt        # 戻す
```

## 5. 公開フォルダの外に置く

`lesson29/private/notes.txt` は DocumentRoot（webroot）の外にある。
ブラウザからは開けない。**機密ファイルは公開フォルダの外に置く**の実例。

---

## 確認（説明できるようにする）

- `rwx` は誰の何の権限か。`644` と `755` の意味。
- ファイルの権限を落とすと Apache の応答がどう変わるか、なぜか。
- ディレクトリの `x` は何を許す権限か。
- Web サーバーがなぜ専用ユーザー(www-data)・最小権限で動くべきか。

> 個別コマンドのオプションの暗記は試験範囲外。**権限と最小権限の考え方**が対象。

## 終わったら
権限を元（report.txt=644, secret=755, 所有者=vscode）に戻しておく。
Codespace は使い終わったら**必ず停止**する（右下やダッシュボードから Stop）。
