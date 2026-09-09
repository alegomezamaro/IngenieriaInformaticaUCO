#!/bin/bash

# ==============================================================================
# Se dispone de un directorio que contiene una serie de ficheros de texto que 
# almacenan la asistencia de una serie de alumnos a las clases prácticas de la 
# asignatura. El nombre de los ficheros se corresponde con el nombre de cada 
# alumno y cada línea del mismo contiene la asistencia a una de las sesiones, 
# siendo 0 si no ha asistido o 1 en caso de que sí haya asistido.
# 
# Desarrolla un script que permita calcular el número de alumnos que han 
# asistido a cada una de las clases prácticas de la asignatura. Se debe asumir 
# que todos los ficheros tendrán el mismo número de líneas. En caso contrario, 
# finalizará la ejecución e indicará que hay un error en alguno de los ficheros. 
# Para obtener el número de asistentes por sesión, el script deberá sumar por 
# separado cada una de las líneas de todos los ficheros, de manera que se 
# obtenga el total de alumnos que han asistido a cada sesión. Por ejemplo, el 
# resultado de sumar la primera línea de cada fichero, representará la 
# asistencia a la sesión 1. El script recibirá un único argumento que será el 
# directorio donde se encuentran los ficheros.
# ==============================================================================

if [ $# -ne 1 ]; then #Comprueba si el número de argumentos es 1

    echo "Error: No se proporcionó un argumento. $0 <directorio>"
    exit 1
fi

directorio=$1

if [ ! -d "$directorio" ]; then #Comprueba si el directorio existe

    echo "El directorio origen no existe"
    exit 1
fi

ficheros=$(find $directorio -type f) #Busca todos los ficheros (-type f) de "directorio"
primerFichero=$(find $directorio -type f | head -n 1) #Coge el primer fichero de la lista
lineas=$(cat $primerFichero | wc -l) #Cuenta las líneas del primer fichero
total=0
media=0

for ((i=1; i<=$lineas; i=$i+1)); do #Recorremos todas las líneas

    asistencia=0

    for fichero in $ficheros; do #Recorremos todos los ficheros

        lineaFichero=$(cat $fichero | head -n $i | tail -n 1) #Head lee las "i" primeras lineas y tail coge la ultima de ellas
        let asistencia=($asistencia+$lineaFichero) #Sumamos el número de asistencias en dicha sesion
    done
    
    echo "Asistieron $asistencia personas a la sesión $i"
    let total=($total+$asistencia) #Sumamos las asistencias totales

done

let media=($total/$lineas) #Calculamos la media de asistencia  
echo
echo "La media de asistencia es: $media"

echo
echo "Ejercicio finalizado correctamente"
exit 0 #Salir
