#!/bin/sh
set -eu

umask 077
chmod 700 /data
mkdir -p /data/backups

key_file=/data/.app-key
if [ ! -s "$key_file" ]; then
    if [ -e "$key_file" ] || [ -s "$DB_DATABASE" ]; then
        printf '%s\n' '应用密钥缺失或为空，请从私有备份恢复 /data/.app-key。' >&2
        exit 1
    fi

    # Publish the complete key without overwriting a concurrent initialization.
    tmp_key=$(mktemp /data/.app-key.XXXXXX)
    trap 'rm -f "$tmp_key"' EXIT
    php -r 'echo "base64:", base64_encode(random_bytes(32)), PHP_EOL;' > "$tmp_key"
    ln "$tmp_key" "$key_file" 2>/dev/null || [ -s "$key_file" ]
    rm -f "$tmp_key"
    trap - EXIT
fi

chmod 600 "$key_file"
APP_KEY=$(cat "$key_file")
export APP_KEY
if ! php <<'PHP'
<?php
$key = getenv('APP_KEY');
$bytes = str_starts_with($key, 'base64:') ? base64_decode(substr($key, 7), true) : false;
exit(is_string($bytes) && strlen($bytes) === 32 ? 0 : 1);
PHP
then
    printf '%s\n' '应用密钥格式无效，请从私有备份恢复 /data/.app-key。' >&2
    exit 1
fi

exec /usr/local/bin/start.sh
