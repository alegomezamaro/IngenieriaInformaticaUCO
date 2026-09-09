#!/bin/bash

df -h | grep -E "^.+ +.+ +.+ +.+ +.+% +.+$"

# ^([^ ]+) +[^ ]+[GM] +[^ ]+ +[^ ]+ +([^ ]+%) +([^ ]+)$

f -h | sed -rne "s/^([^ ]+) +[^ ]+[GM] +[^ ]+ +[^ ]+ +([^ ]+%) +([^ ]+)$/\1 está montado en \3 y ha usado el \2 de su capacidad/p"

[^ caracter]  <-- esto sirve para negar un caracter
[^a] <-- cualquier cosa que no sea una a
[^ ] <-- cualquier cosa que no sea un espacio

