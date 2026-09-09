#!/bin/bash

# Ejercicio 1 - Apartado 3
cat libros.txt | sed -rne "s/\[Género: (.+)\]/\1/p" | sort | uniq #quita los repetidos
cat libros.txt | sed -rne "s/\[Género: (.+)\]/\1/p" | sort | uniq -c #quita los repetidos y los cuenta
cat libros.txt | sed -rne "s/\[Género: (.+)\]/\1/p" | sort | uniq -c | sed -rne "s/^ +([0-9]+) (.+)$/\2 aparece \1 veces/p"

# EJercicio 1 - Apartado 8
libros=$(cat libros.txt | sed -rne "s/Año: (1...)/\1/p")
cont=0
for x in $libros
do
    let cont=$cont+1
done

cat libros.txt | grep -E "Año: 1..." | wc -l