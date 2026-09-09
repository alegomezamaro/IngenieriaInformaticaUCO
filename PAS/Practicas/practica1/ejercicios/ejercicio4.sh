#!/bin/bash

# ==============================================================================
# Desarrolla un script que permita generar una cadena de caracteres aleatoria 
# de una longitud N concreta. El script dará la posibilidad de generar tres 
# tipos diferentes de cadenas en función de los caracteres que podrán contener:
#   1. Solo letras mayúsculas o minúsculas.
#   2. Solo números.
#   3. Letras mayúsculas, minúsculas y números.
# 
# El script recibirá dos argumentos:
#   1. Longitud de la cadena (N).
#   2. Tipo de cadena (alfa, num o alfanum).
# 
# El segundo argumento será opcional, por lo que se podrá ejecutar solo 
# introduciendo el primero o indicando ambos. En el caso de que no se 
# introduzca el tipo de cadena que se debe generar, el script deberá pedirle 
# este dato al usuario por teclado. Si el usuario introduce un valor inválido, 
# se le deberá volver a pedir. Recuerda realizar cualquier otro control de 
# errores que estimes oportuno.
# ==============================================================================

if [ $# -lt 1 ] || [ $# -gt 2 ]; then #Comprueba si el número de argumentos es menos de 1 o mas de 2

    echo "Uso: $0 <longitud de la cadena> [tipo de cadena]"
    exit 1
fi

longitud=$1
tipo=$2

while [[ -z "$tipo" || ( "$tipo" != "alfa" && "$tipo" != "num" && "$tipo" != "alfanum" ) ]]; do
#Mientras tipo este vacio o no tenga un valor válido

    read -p "Introduce el tipo de cadena (alfanum, alfa o num): " tipo #Almacena la respuesta en $tipo
done

case "$tipo" in #Según el tipo de cadena

    alfa) #Alfabético
        tr -dc 'a-zA-Z' < /dev/urandom | head -c "$longitud";;

    num) #Numérico
        tr -dc '0-9' < /dev/urandom | head -c "$longitud";;

    alfanum) #Alfanumérico
        tr -dc 'a-zA-Z0-9' < /dev/urandom | head -c "$longitud";;

esac
    #tr -dc 'a-zA-Z0-9'     Elimina todos los caracteres que no esten en el dominio dado
    #< /dev/urandom         Secuencia aleatoria de bytes
    #head -c "$longitud"    Coge los $longitud primeros bytes

echo
echo "Ejercicio finalizado correctamente"
exit 0