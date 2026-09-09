#!/bin/bash

if [ $# -ne 1 ]
then
    echo "Error..."
    exit -1
fi

fichero=$1

echo "1) Años de los libros publicados entre 1950 y 2020:"
anios=$(cat $fichero | grep -E "Año: [0-9]+" | grep -E -o "[0-9]{4,4}")
for x in $anios
do
    if [ $x -ge 1950 ] && [ $x -le 2020 ]
    then
        echo $x
    fi
done

echo "4) Palabras de al menos 8 caracteres que empiezan por consonante y terminan por vocal:"
# cat libros.txt | tr ' ' '\n' Pone las palabras una debajo de otra
#  grep -E -v "^[aeiouAEIOU0-9]" Que no empiece por vocal ni número
#  tr -d '[]:' Elimino los caracteres indicados
#  grep -E "." Elimina las lineas vacías
#  grep -E "[aeiouAEIOU]$" que acaben por vocal
#  grep -E ".{8,}" Al menos 8 caracteres
cat $fichero | tr ' ' '\n' | grep -E -v "^[aeiouAEIOU0-9]" | tr -d '[]:' | grep -E "[aeiouAEIOU]$" | grep -E ".{8,}"

echo "7) Títulos de libros cuyo precio termina en ,99€:"
cat $fichero | grep -E -B 3 --no-group-separator "^Precio: [0-9]+,99€" | grep -E "^Título"