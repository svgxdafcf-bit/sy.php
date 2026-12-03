#!/bin/sh
set -e

# Run Apache workers as the host user (uid 1001 by default) so files created
# by the file manager stay editable from the host.
RUN_UID="${FM_UID:-1001}"
RUN_GID="${FM_GID:-1001}"
export APACHE_RUN_USER="#${RUN_UID}"
export APACHE_RUN_GROUP="#${RUN_GID}"

# Root-owned runtime files from earlier runs would be unreadable/unwritable
# for the worker; hand them over to the runtime user.
if [ "$(id -u)" = "0" ]; then
    find /var/www/html -xdev -user 0 -exec chown "${RUN_UID}:${RUN_GID}" {} + 2>/dev/null || true
fi

exec "$@"
