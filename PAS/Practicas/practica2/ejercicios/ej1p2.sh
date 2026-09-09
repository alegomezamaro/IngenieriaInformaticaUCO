#!/bin/bash

if [ $# -ne 1 ]
then
    echo "Argumentos erroneos . Uso: ./ejercicio1.sh <fichero_libros>."
    exit -1
fi

fichero=$1

echo "1) Años de los libros publicados entre 1950 y 2020:"
cat $fichero | grep -E "^(Año|Year): (19[5-9][0-9]|20[0-1][0-9]|2020)$" | grep -E -o "[0-9]{4,4}"
#anios=$(cat $fichero | grep -E "^Año: 19[5-9][0-9]|^Year: 19[5-9][0-9]|^Año: 20[0-1][0-9]|^Year: 20[0-1][0-9]|^Año: 2020|^Year: 2020" | grep -E -o "[0-9]{4,4}")
#for x in $anios
#do
#    if [ $x -ge 1950 ] && [ $x -le 2020 ]
#    then
#        echo $x
#    fi
#done
echo

echo "2) Precios superiores a 20 euros:"
cat $fichero | grep -E "^(Precio|Price): ([2-9][0-9],[0-9]{2,}|[0-9]{3,},[0-9]{2,})€$" | sed -rne "s/.+ (.*)/\1/p"
echo

echo "3) Numero de libros por genero:"
cat $fichero | sed -rne "s/^\[Género: (.+)\]$/\1/p" | sort | uniq -c | sed -rne "s/^ +([0-9]+) (.+)$/\2 aparece \1 veces/p"
echo

echo "4) Palabras de al menos 8 caracteres que empiezan por consonante y terminan por vocal:"          
cat $fichero | tr ' ' '\n' | grep -E -v "^[aeiouAEIOU0-9]" | tr -d '[]:' | grep -E "[aeiouAEIOU]$" | grep -E ".{8,}"
# cat libros.txt | tr ' ' '\n' Pone las palabras una debajo de otra
#  grep -E -v "^[aeiouAEIOU0-9]" Que no empiece por vocal ni número
#  tr -d '[]:' Elimino los caracteres indicados
#  grep -E "." Elimina las lineas vacías
#  grep -E "[aeiouAEIOU]$" que acaben por vocal
#  grep -E ".{8,}" Al menos 8 caracteres
echo

echo "5) Lineas de autor cuyo nombre o apellido contiene una doble "l":"
cat $fichero | grep -E "^(Autor|Author): .*ll.*$"
echo

echo "6) Titulos de libros con mas de tres palabras:"
cat $fichero | grep -E "^(Título|Tittle): [A-ZÑa-zñ]{1,} [A-ZÑa-zñ]{1,} [A-ZÑa-zñ]{1,}"
echo

echo "7) Títulos de libros cuyo precio termina en ,99€:"
cat $fichero | grep -E -B 3 --no-group-separator "^(Precio|Price): [0-9]+,99€$" | grep -E "^Título"
echo

echo "8) Numero de libros con año de publicacion anterior a 2000:"
cat $fichero | grep -E "(Año|Year): 1..." | wc -l
echo

echo "9) Lineas con dos *TRES* o mas palabras con mayuscula consecutivas: "
cat $fichero | grep -E "[A-Z][a-z]* [A-Z][a-z]* [A-Z]"
echo

echo "10) Generos con una palabra compuesta:"
cat $fichero | grep -E "Género: [A-Za-z]{1,}-[A-Za-z]" | sort -u
echo

exit 0



# #!/bin/bash

# if [ $# -ne 1 ]
# then
#     echo "Argumentos erroneos . Uso: ./ejercicio1.sh <fichero_libros>."
#     exit -1
# fi

# fichero=$1

# echo "1) Títulos de libros que empiecen por un artículo determinado (“El”, “La”, “Los” o “Las”):"
# cat $fichero | sed -rne "s/^(Título|Tittle): ((El|La|Los|Las).*)$/\2/p"
# echo

# echo "2) 2. Años de los libros publicados en la década de 1960:"
# cat $fichero | grep -E "^(Año|Year): (196[0-9])$" | grep -E -o "[0-9]{4,4}"
# echo

# echo "3) Extraer y mostrar los precios inferiores a 18 euros:"
# cat $fichero | grep -E "^(Precio|Price): ([1-9],[0-9]{2,}|1[0-7],[0-9]{2,}|18,00)€$" | sed -rne "s/.+ (.*)/\1/p"
# echo

# echo "4) Contar cuántos libros hay publicados en cada década, mostrando el resultado ordenado de forma ascendente:"          
# cat $fichero | sed -rne "s/(Año|Year): 1.(.)./\2/p" | sort | uniq -c | sed -rne "s/^ +([0-9]+) ([1-9])$/19\20 --> \1 veces/p"
# cat $fichero | sed -rne "s/(Año|Year): 2.(.)./\2/p" | sort | uniq -c | sed -rne "s/^ +([0-9]+) ([1-9])$/20\20 --> \1 veces/p"

# echo

# echo "5) Mostrar los títulos que contengan al menos un dígito:"
# cat $fichero | grep -E "^(Título|Tittle): .*[0-9].*"
# echo

# echo "6) Mostrar las líneas de autor cuyo nombre contenga iniciales abreviadas, es decir, una letra mayúscula seguida de un punto. :"
# cat $fichero | grep -E "^(Autor|Author): .*[A-Z]\..*$"
# echo

# echo "7) Mostrar las líneas de autor formadas exactamente por dos palabras:"
# cat $fichero | grep -E "^(Autor|Author): [A-Z][a-z]{1,} [A-Z][a-z]{1,}$"
# echo

# echo "8) Mostrar, sin repeticiones, los géneros formados por una única palabra (es decir, sin espacios ni guiones):"
# cat $fichero | sed -rne "s/^\[Género: ([A-Za-z]{1,})\]$/\1/p" | sort -u
# echo

# echo "9) Contar cuántos libros tienen un precio superior a 20 euros: "
# cat $fichero | grep -E "(Precio|Price): [2-9].+," | wc -l
# echo

# echo "10) Generos con una palabra compuesta:"
# cat $fichero | grep -E "Género: [A-Za-z]{1,}-[A-Za-z]" | sort -u
# echo

# exit 0



# #!/bin/bash

# if [ $# -lt 2 ] || [ $# -gt 3 ]
# then
#     echo "Argumentos erroneos . Uso: ./ejercicio1.sh <fichero_libros> <centimos-precio> <cambio-centimos-*opcional*>."
#     exit -1
# fi

# fichero=$1
# centimos=$2

# if [ ! -f "$fichero" ]; then
#     echo "Error: El archivo '$fichero' no existe."
#     exit 1
# fi

# if [[ "$fichero" != *.txt ]]; then
#     echo "Error: El archivo debe tener extensión .txt."
#     exit 1
# fi

# if [ $# -eq 2 ]
# then
#     echo "Títulos de libros cuyo precio termina en ,$centimos€:"
#     tr -s ' ' < $fichero | tr '\n' '|' | tr ']' '\n' | sed -rne "s/^\|\|(Título|Tittle): (.+)\|(Autor|Author): (.+)\|(Año|Year): (.*)\|(Precio|Price): (.+,$centimos)€\|\[(Género: .+)$/Título: \2\n\tAutor: \4\n\tAño: \6\n\tPrecio: \8€\n\t\9/p"
#     echo
# fi

# if [ $# -eq 3 ]
# then
#     cambiocent=$3
    
#     echo "Títulos de libros cuyo precio termina en ,$centimos€ y que han sido cambiados a ,$cambiocent€:"
#     tr -s ' ' < $fichero | tr '\n' '|' | tr ']' '\n' | sed -rne "s/^\|\|(Título|Tittle): (.+)\|(Autor|Author): (.+)\|(Año|Year): (.*)\|(Precio|Price): (.+),$centimos€\|\[(Género: .+)$/Título: \2\n\tAutor: \4\n\tAño: \6\n\tPrecio: \8,$cambiocent€\n\t\9/p"
#     echo
# fi

# exit 0

# # if [ $# -ne 2 ] && [ $# -ne 3 ]
# # then
#     # echo "Error en línea de argumentos..."
#     # exit -1
# # fi
# # 
# # fichero=$1
# # precioBuscar=$2
# # precioSustituir=$3
# # 
# # if [ ! -e $fichero ]
# # then
#     # echo "Error, el fichero $fichero no existe"
#     # exit -1
# # fi
# # 
# # ficheroTemporal=$(mktemp)
# # ficheroTemporal2=$(mktemp)
# # ficheroTemporal3=$(mktemp)
# # ficheroTemporal4=$(mktemp)
# # 
# # #Eliminar las líneas vacías
# # cat $fichero | grep . > $ficheroTemporal
# # 
# # #Filtrar solo los libros que emparejen con el precio
# # cat $ficheroTemporal | grep -E -A 1 -B 3 --no-group-separator ",$precioBuscar€" > $ficheroTemporal2
# # 
# # #Traduzco lo que venga en inglés al español de España
# # cat $ficheroTemporal2 | sed -re "s/Tittle:/Título:/" | sed -re "s/Author:/Autor:/" | sed -re "s/Year:/Año:/" | sed -re "s/Price:/Precio:/" > $ficheroTemporal3
# # 
# # #Elimino los espacios seguidos innecesarios
# # cat $ficheroTemporal3 | sed -re "s/ {2,}/ /"  > $ficheroTemporal4
# # 
# # #Si he pasado el precio a sustituir, lo sustituyo
# # if [ ! -z "$precioSustituir" ]
# # then
#     # cat $ficheroTemporal4 | sed -re "s/,..€/,$precioSustituir€/"
# # else
#     # cat $ficheroTemporal4  
# # fi
# # 
# # #Muestro cuántos libros se han procesado
# # lineas=$(cat $ficheroTemporal4  | grep -E "Título:" | wc -l)
# # echo "Se han procesado $lineas libros"
# # 
# # exit 0