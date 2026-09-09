#!/bin/bash

if [ $# -ne 1 ]
then
    echo "Argumentos erroneos . Uso: ./ejercicio2.sh <fichero_libros>."
    exit -1
fi

fichero=$1

while read linea
do
    echo "$linea" | sed -rne "s/^(Título|Tittle): (.+)/Título: \2/p"
    echo "$linea" | sed -rne "s/^(Autor|Author): (.+)/| -> Autor: \2/p"
    echo "$linea" | sed -rne "s/^(Año|Year): (.+)/| -> Año: \2/p"
    echo "$linea" | sed -rne "s/^(Precio|Price): (.+)/| -> Precio: \2/p"
    echo "$linea" | sed -rne "s/^\[(Género: .+)\]/| -> \1/p"
done < "$fichero"
echo

exit 0