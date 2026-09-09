#!/bin/bash

if [ $# -ne 1 ]
then
    echo "Argumentos erroneos . Uso: ./ejercicio1.sh <fichero_libros>."
    exit -1
fi

fichero=$1

echo "1) Títulos de libros que empiecen por un artículo determinado (“El”, “La”, “Los” o “Las”):"
cat $fichero | sed -rne "s/^(Título|Tittle): ((El|La|Los|Las).*)$/\2/p"
echo

echo "2) 2. Años de los libros publicados en la década de 1960:"
cat $fichero | grep -E "^(Año|Year): (196[0-9])$" | grep -E -o "[0-9]{4,4}"
echo

echo "3) Extraer y mostrar los precios inferiores a 18 euros:"
cat $fichero | grep -E "^(Precio|Price): ([1-9],[0-9]{2,}|1[0-7],[0-9]{2,}|18,00)€$" | sed -rne "s/.+ (.*)/\1/p"
echo

echo "4) Contar cuántos libros hay publicados en cada década, mostrando el resultado ordenado de forma ascendente:"          
cat $fichero | sed -rne "s/(Año|Year): 1.(.)./\2/p" | sort | uniq -c | sed -rne "s/^ +([0-9]+) ([1-9])$/19\20 --> \1 veces/p"
cat $fichero | sed -rne "s/(Año|Year): 2.(.)./\2/p" | sort | uniq -c | sed -rne "s/^ +([0-9]+) ([1-9])$/20\20 --> \1 veces/p"

echo

echo "5) Mostrar los títulos que contengan al menos un dígito:"
cat $fichero | grep -E "^(Título|Tittle): .*[0-9].*"
echo

echo "6) Mostrar las líneas de autor cuyo nombre contenga iniciales abreviadas, es decir, una letra mayúscula seguida de un punto. :"
cat $fichero | grep -E "^(Autor|Author): .*[A-Z]\..*$"
echo

echo "7) Mostrar las líneas de autor formadas exactamente por dos palabras:"
cat $fichero | grep -E "^(Autor|Author): [A-Z][a-z]{1,} [A-Z][a-z]{1,}$"
echo

echo "8) Mostrar, sin repeticiones, los géneros formados por una única palabra (es decir, sin espacios ni guiones):"
cat $fichero | sed -rne "s/^\[Género: ([A-Za-z]{1,})\]$/\1/p" | sort -u
echo

echo "9) Contar cuántos libros tienen un precio superior a 20 euros: "
cat $fichero | grep -E "(Precio|Price): [2-9].+," | wc -l
echo

echo "10) Generos con una palabra compuesta:"
cat $fichero | grep -E "Género: [A-Za-z]{1,}-[A-Za-z]" | sort -u
echo

exit 0