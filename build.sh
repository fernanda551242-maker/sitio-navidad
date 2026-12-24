#!/bin/sh
set -e
mkdir -p public
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -in sitio.enc -out /tmp/s.zip -pass env:CLAVE
python3 -m zipfile -e /tmp/s.zip public
