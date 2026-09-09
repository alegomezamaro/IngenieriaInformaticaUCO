#!/bin/bash

# ==============================================================================
# Crea un script que reciba como único argumento la ruta de un directorio. El 
# script deberá mostrar de forma recursiva todos los archivos que se encuentren 
# dentro del directorio especificado. Es decir, deberán mostrarse los ficheros 
# que estén inmediatamente dentro de dicho directorio, pero también aquellos que 
# se encuentren dentro de algún subdirectorio. Sin embargo, los subdirectorios 
# no deberán mostrarse. Por cada fichero, se deberá mostrar:
#   1. El nombre del fichero sin la ruta.
#   2. La ruta absoluta del fichero.
#   3. La fecha de modificación expresada en segundos desde la Época.
#   4. Tamaño en bytes.
#   5. La cadena de permisos del fichero.
# 
# La información de cada fichero se mostrará en una fila y cada campo estará 
# separado por un tabulador. La lista de ficheros deberá estar ordenada 
# ascendentemente por la fecha de modificación. El script deberá recibir un 
# único argumento que será el directorio a listar. Si el directorio no existe, 
# se deberá mostrar un mensaje de error y finalizar el script.
# ==============================================================================

if [ $# -ne 1 ]; then #Comprueba si el número de argumentos es 1

    echo "Uso: $0 <directorio>"
    exit 1
fi

directorio=$1

if [ ! -d "$directorio" ]; then #Comprueba si el directorio origen existe

    echo "Error: El directorio no existe"
    exit 1
fi

ficheros=$(find $directorio -type f) #Almacena todos los archivos dentro de $directorio

for fichero in $ficheros; do  #Para cada fichero

    nombre=$(basename $fichero) #Nombre del fichero
    ruta=$(realpath $fichero) #Ruta del fichero
    tam=$(stat -c %s $fichero) #Tamaño del fichero
    #%s     Tamaño en bytes del fichero

    permisos=$(stat -c %A $fichero) #Permisos del fichero
    #%A     Permisos (-rwxr-xr--)
    
    fecha_mod=$(stat -c %Y $fichero) #Fecha de modificación
    #%Y     Timestamp unix (cuando fue modificado en segundos desde 1970)

    echo -e "$nombre\t$ruta\t$tam bytes\t$permisos\t$fecha_mod" #Imprime dividiento en tabuladores (\t)
done | sort -k5 -n  #Ordena por fecha de modificación
#sort -k5 -n    Ordena por el quinto campo (fecha_mod) en por formato numérico

echo
echo "Ejercicio finalizado correctamente"
exit 0
