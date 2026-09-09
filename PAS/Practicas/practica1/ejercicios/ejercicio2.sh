#!/bin/bash

# ==============================================================================
# Desarrolla un script que permita realizar una copia de seguridad de un 
# determinado directorio, archivándola en un fichero tar. El script permitirá 
# la opción de archivar y comprimir o solo archivar el fichero. Es decir, si se 
# indica que solo se archive, se creará un fichero .tar, mientras que si se 
# indica que se comprima, se creará un fichero .tar.gz. Además, el script 
# también permitirá indicar si se debe sobreescribir la copia en caso de que ya 
# exista el fichero de destino. Por lo tanto, el script deberá recibir cuatro 
# argumentos:
#   1. Directorio que se va a copiar.
#   2. Directorio donde se almacenará la copia comprimida. Si no existe, se deberá crear.
#   3. Valor 0 o 1 que indicará si la copia debe comprimirse o solo archivarse.
#   4. Valor 0 o 1 que indicará si la copia se deberá sobreescribir en caso de que ya exista.
# 
# El nombre del fichero de copia resultante deberá seguir el formato:
# nombredirectoriooriginal_usuario_fecha.tar[.gz], donde usuario es el nombre 
# del usuario que está realizando la copia y fecha es la fecha actual en 
# formato AñoMesDía (por ejemplo: 20250115). La extensión deberá ser .tar cuando 
# solo se archive o .tar.gz cuando también se comprima.
# ==============================================================================

if [ $# -ne 4 ]; then #Comprueba si el número de argumentos es 1

    echo "Uso: $0 <directorio_origen> <directorio_destino> <compresion> <sobrescribir>"
    exit 1
fi

origen=$1
destino=$2
comprimir=$3
sobrescribir=$4

if [ ! -d "$origen" ]; then #Comprueba si el directorio origen existe

    echo "El directorio origen no existe"
    exit 1
fi

if [ "$comprimir" != "0" ] && [ "$comprimir" != "1" ]; then #Comprueba si comprimir es 0 o 1

    echo "El valor de compresion debe ser 0 o 1"
    exit 1
fi

if [ "$sobrescribir" != "0" ] && [ "$sobrescribir" != "1" ]; then #Comprueba si sobrescribir es 0 o 1

    echo "El valor de sobrescribir debe ser 0 o 1"
    exit 1
fi

mkdir -p "$destino" #Crea el directorio destino con la ruta dada
usuario=$(whoami) #Almacena el nombre del usuario
fecha=$(date +%Y%m%d) #Almacena la fecha en la que estamos
nombrecopia=$(basename "$origen")"_"$usuario"_"$fecha #Formato "nombreOrigen_usuario_fecha" para la copia

if [ "$comprimir" -eq 1 ]; then #Si comprimir es 1

    nombrecopia="$nombrecopia.tar.gz" #Nombre de la copia comprimida

else #Si comprimir es 0

    nombrecopia="$nombrecopia.tar" #Nombre de la copia sin comprimir
fi

rutacopia="$destino/$nombrecopia" #Asignamos una ruta a la copia

if [ -f "$rutacopia" ] && [ "$sobrescribir" -eq 0 ]; then #Si existe un archivo con esa ruta y sobrescribir es 0

    echo "No se sobrescribirá la copia."
    exit 0
fi

if [ "$comprimir" -eq 1 ]; then #Si comprimir es 1

    tar -czf "$rutacopia" -P "$origen" #Comprime el archivo en tar.gz

else #Si comprimir es 0

    tar -cf "$rutacopia" -P "$origen" #No comprime el archivo en tar
fi

echo "Copia realizada en $rutacopia"

echo
echo "Ejercicio finalizado correctamente"
exit 0