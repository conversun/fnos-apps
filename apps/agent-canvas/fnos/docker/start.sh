#!/bin/bash
# Run the upstream entrypoint as the fnOS app user. Keeping the image's
# "openhands" account name means git, ssh and sudo still find a passwd entry.
set -euo pipefail

home=/home/openhands
for id in "$APP_UID" "$APP_GID"; do
    if [[ ! $id =~ ^[1-9][0-9]*$ ]]; then
        printf '%s\n' '飞牛分配的应用用户无效，已停止启动。' >&2
        exit 1
    fi
done

# Upstream exports the agent server's key only when it generates one itself, so
# LOCAL_BACKEND_API_KEY alone leaves /api, including the shell, open to anyone.
# https://github.com/OpenHands/OpenHands/issues/17763
if [ "${#LOCAL_BACKEND_API_KEY}" -lt 16 ]; then
    printf '%s\n' '访问密钥缺失或少于 16 位，已停止启动。' >&2
    exit 1
fi
export OH_SESSION_API_KEYS_0="$LOCAL_BACKEND_API_KEY"

groupmod -o -g "$APP_GID" openhands
# usermod walks the home directory when the uid changes. Point it elsewhere so
# a large project history does not slow every start; ownership is set below.
usermod -d /nonexistent openhands
usermod -o -u "$APP_UID" -g "$APP_GID" openhands
usermod -d "$home" openhands

for file in .bashrc .profile .bash_logout; do
    [ -e "$home/$file" ] || cp "/etc/skel/$file" "$home/$file"
done
for dir in "$home" "$home/.openhands"; do
    if [ "$(stat -c '%u:%g' "$dir")" != "$APP_UID:$APP_GID" ]; then
        chown -R "$APP_UID:$APP_GID" "$dir"
    fi
    chmod 700 "$dir"
done
chown "$APP_UID:$APP_GID" "$home"/.bashrc "$home"/.profile "$home"/.bash_logout

export HOME="$home" USER=openhands LOGNAME=openhands
cd /projects
exec setpriv --reuid "$APP_UID" --regid "$APP_GID" --init-groups \
    /opt/agent-canvas/entrypoint.sh
