#!/usr/bin/env bash
set -euo pipefail

config_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
parent_socket=${WAYLAND_DISPLAY:?Run this from your Hyprland session}
if [[ $parent_socket != /* ]]; then
    parent_socket="${XDG_RUNTIME_DIR:?}/$parent_socket"
fi
if [[ ! -S $parent_socket ]]; then
    printf 'Wayland socket not found: %s\n' "$parent_socket" >&2
    exit 1
fi

# The shell daemon uses fixed paths in /tmp and can signal processes by name.
# Give it its own runtime, process IDs, home directory, and session bus.
exec bwrap --die-with-parent --unshare-pid \
    --ro-bind / / --proc /proc --dev /dev --dev-bind-try /dev/dri /dev/dri \
    --tmpfs /tmp --tmpfs "/run/user/$(id -u)" --tmpfs /run/dbus \
    --dir /tmp/umbriel-home --perms 0700 --dir /tmp/umbriel-runtime \
    --ro-bind "$parent_socket" /tmp/umbriel-parent \
    --ro-bind "$config_dir" /tmp/umbriel-config \
    --setenv HOME /tmp/umbriel-home \
    --setenv XDG_RUNTIME_DIR /tmp/umbriel-runtime \
    --unsetenv XDG_CONFIG_HOME --unsetenv XDG_DATA_HOME \
    --unsetenv XDG_CACHE_HOME --unsetenv XDG_STATE_HOME \
    --unsetenv WAYLAND_SOCKET --unsetenv HYPRLAND_INSTANCE_SIGNATURE \
    --unsetenv DBUS_SESSION_BUS_ADDRESS --unsetenv DBUS_SYSTEM_BUS_ADDRESS \
    --setenv WAYLAND_DISPLAY /tmp/umbriel-parent --setenv WLR_BACKENDS wayland \
    --chdir /tmp/umbriel-home \
    bash -euc '
        mkdir -p "$HOME/.config/serpantinum"
        cp /tmp/umbriel-config/settings.json "$HOME/.config/serpantinum/settings.json"
        exec dbus-run-session -- umbriel -c /tmp/umbriel-config/config.toml
    '
