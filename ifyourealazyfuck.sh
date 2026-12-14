#!/usr/bin/env bash
set -euo pipefail

DEST_DIR="/etc/keyd"
DEST_FILE="$DEST_DIR/fighting68backup.conf"

sudo mkdir -p "$DEST_DIR"

sudo tee "$DEST_FILE" > /dev/null << 'EOF'
[ids]
0c45:8030

[main]
capslock = overload(num_layer, timeout(oneshot(tap1), 250, noop))

[tap1]
capslock = toggle(f_layer)

[num_layer]
q = 1
w = 2
e = 3
r = 4
t = 5
y = 6
u = 7
i = 8
o = 9
p = 0
leftbrace = minus
rightbrace = equal
backspace = backslash
h = left
j = down
k = up
l = right
esc = tab

[f_layer]
capslock = overload(num_layer, timeout(oneshot(tap1), 250, noop))
q = f1
w = f2
e = f3
r = f4
t = f5
y = f6
u = f7
i = f8
o = f9
p = f10
leftbrace = f11
rightbrace = f12
esc = grave
k = pageup
j = pagedown
enter = insert
backspace = delete
EOF

sudo chmod 644 "$DEST_FILE"
