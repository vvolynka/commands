#!/bin/bash
mkdir -p ~/.config/fuzzel
cat << 'EOF' > ~/.config/fuzzel/fuzzel.ini
[main]
font=DejaVu Sans Mono:size=12
dpi-aware=yes
icons-enabled=no
width=35
lines=12
horizontal-pad=20
vertical-pad=12
inner-pad=8

[colors]
background=1a1b26ee
text=c0caf5ff
prompt=7aa2f7ff
placeholder=565f89ff
input=c0caf5ff
match=7aa2f7ff
selection=283457ff
selection-text=c0caf5ff
selection-match=7dcfffff
counter=565f89ff
border=7aa2f7ff

[border]
width=2
radius=8
EOF
