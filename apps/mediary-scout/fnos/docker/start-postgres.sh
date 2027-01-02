#!/bin/sh
# Prepare Mediary's data directories and secrets, then start PostgreSQL.
set -eu
umask 077

secrets=/appdata/credentials
mkdir -p "$secrets" /appdata/data "$PGDATA"

new_secret() {
    value=$(od -An -N32 -tx1 -v /dev/urandom | tr -d ' \n')
    [ "${#value}" -eq 64 ] || exit 1
    printf '%s\n' "$value" > "$secrets/$1.tmp"
    mv "$secrets/$1.tmp" "$secrets/$1"
}

if [ ! -s "$secrets/db_password" ]; then
    # A new password would not match an existing database.
    if [ -e "$PGDATA/PG_VERSION" ]; then
        echo '缺少数据库密码文件 credentials/db_password，请从备份恢复。' >&2
        exit 1
    fi
    new_secret db_password
fi
[ -s "$secrets/worker_secret" ] || new_secret worker_secret

exec docker-entrypoint.sh postgres
