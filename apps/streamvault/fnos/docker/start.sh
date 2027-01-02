#!/bin/sh
# Upstream creates the admin account with a password published in its README.
# Replace it with the one from the install wizard before the server listens.
set -eu

auth=/data/auth
# Upstream removes initial_admin_password.txt once the password is changed.
if [ ! -e "$auth/nas_admin.json" ] || [ -e "$auth/initial_admin_password.txt" ]; then
    python - <<'PY'
import os
import sys
from pathlib import Path

from streamvault.auth import INITIAL_ADMIN_PASSWORD, AdminAuth

auth = AdminAuth(Path("/data"))
if auth.login(auth.username, INITIAL_ADMIN_PASSWORD):
    try:
        changed = auth.change_password(INITIAL_ADMIN_PASSWORD, os.environ["FNOS_ADMIN_PASSWORD"])
    except ValueError as exc:
        sys.exit(f"无法设置管理员密码：{exc}")
    if not changed:
        sys.exit("无法设置管理员密码，已停止启动。")
PY
fi
unset FNOS_ADMIN_PASSWORD

exec python -u run.py --headless --host 0.0.0.0 --port 8765
