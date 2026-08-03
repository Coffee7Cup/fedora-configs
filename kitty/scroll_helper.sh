#!/bin/bash
tmpfile=$(mktemp /tmp/kitty-scroll-XXXXXX)

cat - | sed \
  -e 's/\x1b\[[0-9;:]*[mGKHFJA-Za-z]//g' \
  -e 's/\x1b\][^\x07]*\x07//g' \
  -e 's/\x1b[()][AB]//g' \
  -e 's/\]133;[^\\]*\\//g' \
  -e 's/\[22;//g' \
  -e 's/\[m//g' \
  -e 's/\r//g' \
  >"$tmpfile"

nvim -c "setlocal buftype=nofile noswapfile nomodifiable" "$tmpfile"
rm "$tmpfile"
