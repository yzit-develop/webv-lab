#!/usr/bin/env bash
# Codespace 作成時に一度だけ走る。Apache の公開フォルダを lesson29/webroot に向ける。
# これにより「ファイルの権限を落とすと Apache が読めなくなる（403）」を実体験できる。
set -e

WS="$(pwd)"                        # 例: /workspaces/webv-lab
DOCROOT="$WS/lesson29/webroot"

# Apache(www-data) が公開フォルダまでたどれるように、経路の実行権(o+x)を確保する。
sudo chmod o+x "$WS" "$WS/lesson29" "$DOCROOT" 2>/dev/null || true

# DocumentRoot を演習フォルダに設定。
sudo tee /etc/apache2/sites-available/000-default.conf >/dev/null <<CONF
<VirtualHost *:80>
    DocumentRoot ${DOCROOT}
    <Directory ${DOCROOT}>
        Options +Indexes +FollowSymLinks
        AllowOverride All
        Require all granted
    </Directory>
    ErrorLog \${APACHE_LOG_DIR}/error.log
    CustomLog \${APACHE_LOG_DIR}/access.log combined
</VirtualHost>
CONF

sudo a2enmod autoindex >/dev/null 2>&1 || true
sudo service apache2 restart 2>/dev/null || sudo service apache2 start 2>/dev/null || true

echo "----------------------------------------------------------------"
echo " 準備完了。ポート80のプレビュー（またはPORTSタブ）でWebページを開けます。"
echo " 演習の進め方は lesson29/README.md と lesson30/README.md を読んでください。"
echo "----------------------------------------------------------------"
