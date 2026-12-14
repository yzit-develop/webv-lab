# lesson30 ログを読む（Linux基礎②）

攻撃の痕跡を仕込んだサンプルログ（`logs/access.log` / `logs/error.log`）を、
Linux のフィルタ系コマンドで読み解く。2025年度の板書の一言がこの回の主題:

> ログや通信のキャプチャは、平常時を知らなければ異常を見つけられない。

VS Code のメニュー **Terminal → New Terminal** で開き、`cd lesson30` してから進める。
（この回は Web ページは使わない。ログファイルを読むだけ。）

---

## 0. パイプとリダイレクト（道具）

- パイプ `|` … 前のコマンドの出力を次のコマンドの入力へ渡す
- リダイレクト `>` `>>` … 出力をファイルへ（上書き / 追記）、`2>` は標準エラー

## 1. まず全体を眺める

```bash
cd lesson30
wc -l logs/access.log            # 行数（アクセス件数）
head -n 5 logs/access.log        # 先頭5行
tail -n 5 logs/access.log        # 末尾5行
```

## 2. grep で絞り込む（基本）

```bash
grep " 404 " logs/access.log             # 404 になったアクセス
grep -c " 404 " logs/access.log          # 404 の件数だけ
grep -v " 200 " logs/access.log          # 200 以外（-v は反転）
grep -i "curl" logs/access.log           # 大文字小文字を無視(-i)
grep -n "passwd" logs/access.log         # 行番号つき(-n)
```

## 3. 攻撃の痕跡を探す（この回の本題）

次を自分で実行し、「誰が」「何を」やろうとしたかを説明できるようにする。

```bash
# (a) ディレクトリ・トラバーサルの試み（../ や URLエンコード %2f）
grep -E "\.\./|%2f" logs/access.log

# (b) SQLインジェクションの試み（UNION SELECT / OR '1'='1）
grep -Ei "union select|or '1'='1|%27" logs/access.log

# (c) XSS の試み（<script>）
grep -i "script" logs/access.log

# (d) ディレクトリ探索（存在しないパスへの 404 連発）と、その送信元IP
grep " 404 " logs/access.log | cut -d' ' -f1 | sort | uniq -c | sort -rn

# (e) ログイン総当たり（同一IPからの POST /login 連発）
grep "POST /login" logs/access.log | cut -d' ' -f1 | sort | uniq -c | sort -rn
```

`cut -d' ' -f1` は「スペース区切りの1列目＝IP」を取り出す。
`sort | uniq -c | sort -rn` は「同じ行を数えて多い順に並べる」定番の組み合わせ。

## 4. エラーログも見る

```bash
grep -i "warning\|error\|fatal" logs/error.log
grep -i "authentication" logs/error.log        # 認証の失敗と成功
```

`error.log` を見ると、トラバーサルやSQLiがアプリ側で警告・例外になった様子と、
総当たりの末に **authentication SUCCESS**（突破された可能性）が分かる。

## 5. 調査結果をまとめる（リダイレクトの練習）

```bash
grep -E "\.\./|union select|script|POST /login" logs/access.log > findings.txt
cat findings.txt
```

---

## 確認（説明できるようにする）

- パイプ `|` とリダイレクト `>` の違い。
- `grep`（`-i -n -v -c -E`）、`head`/`tail`、`wc -l`、`cut`、`sort`、`uniq -c` の役割。
- サンプルログから、トラバーサル・SQLi・XSS・ディレクトリ探索・ログイン総当たりの
  痕跡をそれぞれ挙げ、送信元IPと「何をされたか」を説明できる。
- どのIPが攻撃者か、総当たりは成功したかを、根拠（ログの行）とともに言える。

> このログ調査は、コマ37「ログを**出す**側の設計」と対になる（こちらは**読む**側）。
> 個別コマンドの暗記は試験範囲外。「ログに何が残り、そこから何が分かるか」が対象。

## 終わったら
Codespace は使い終わったら**必ず停止**する（右下やダッシュボードから Stop）。
無料枠を無駄に消費しないため、停止し忘れに注意。
