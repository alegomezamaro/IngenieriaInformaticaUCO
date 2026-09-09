#!/bin/bash

if [ $# -ne 2 ] && [ $# -ne 3 ]
then
    echo "Argumentos erróneos. Uso: ./ejercicio3_examen.sh <fichero_log> <codigo|4xx|5xx> [umbral]."
    exit -1
fi

fichero=$1
codigoBuscar=$2
umbral=$3

if [ ! -e $fichero ]
then 
    echo "Error, el fichero $fichero no existe."
    exit -1
fi
tam=$(stat -c "%s" $fichero)
if [ $tam -eq 0 ]
then
    echo "Error, el fichero $fichero está vacío."
    exit -1
fi

# if [ "$codido" != "4"* ] && [ "$codido" != "5"* ]
# then
#     echo "Error, el código debe ser un número válido: [4**] ó [5**]"
#     exit -1
# fi

errorCodigo=$(echo $codigoBuscar | grep -E "^[45]..")
if [ -z $errorCodigo ]
then
    echo "Código no válido. Debes indicar un código de tres dígitos (por ejemplo, 404) o un rango (4xx o 5xx)."
    exit -1
fi 

if [ -z $umbral ]
then
    umbral=3
else
    if [[ ! $umbral =~ ^[0-9]+$ ]]
    then
        echo "El umbral debe ser un número entero positivo."
        exit -1
    fi
fi

ficheroTemporal=$(mktemp)
descartadas=0
while read linea
do
    #192.168.1.10 - - [17/Mar/2025:09:33:50 +0000] "GET /home HTTP/1.1" 200 1043
    num1=$(echo $linea | sed -rne "s/^([0-9]+)\.([0-9]+)\.([0-9]+)\.([0-9]+) .+/\1/p")
    num2=$(echo $linea | sed -rne "s/^([0-9]+)\.([0-9]+)\.([0-9]+)\.([0-9]+) .+/\2/p")
    num3=$(echo $linea | sed -rne "s/^([0-9]+)\.([0-9]+)\.([0-9]+)\.([0-9]+) .+/\3/p")
    num4=$(echo $linea | sed -rne "s/^([0-9]+)\.([0-9]+)\.([0-9]+)\.([0-9]+) .+/\4/p")

    if [ -z $num1 ] || [ -z $num2 ] || [ -z $num3 ] || [ -z $num4 ] || [ $num1 -lt 0 ] || [ $num1 -gt 255 ] || [ $num2 -lt 0 ] || [ $num2 -gt 255 ] || [ $num3 -lt 0 ] || [ $num3 -gt 255 ] || [ $num4 -lt 0 ] || [ $num4 -gt 255 ]
    then
        let descartadas=$descartadas+1
    else
        echo $linea >> $ficheroTemporal
    fi
done < "$fichero"

echo "Se han descartado $descartadas líneas del fichero"
totalPeticiones=0
totalClientes=0
sospechosas=0
ficheroTemporal2=$(mktemp)
while read linea
do
    ip=$(echo $linea | sed -rne "s/(.+) - - \[.+\] \".+ (.+) .+\" [0-9]+ [0-9]+/\1/p")
    codigo=$(echo $linea | sed -rne "s/(.+) - - \[.+\] \".+ (.+) .+\" ([0-9]+) [0-9]+$/\3/p")
    if [ $codigo -eq $codigoBuscar ]
    then
        veces=$(cat $ficheroTemporal | grep -E -c "^$ip .+")
        todos_bytes=$(cat access.log | sed -rne "s/^$ip .+ ([0-9]+)$/\1/p")
        sumaBytes=0
        for x in $todos_bytes
        do  
            let sumaBytes=$sumaBytes+$x
        done
        primeraFecha=$(cat access.log | grep -E "^$ip .+" | head -n1 | sed -rne "s/^.+ \[(.+):..:..:.+\].+$/\1/p")
        listaUrl=$(cat access.log | sed -rne "s/^$ip .+ \"....? (.+) HTTP.+$/\1/p" | tr '\n' ' ')

        if [ $veces -ge $umbral ]
        then
            let totalPeticiones=$totalPeticiones+$veces
            let totalClientes=$totalClientes+1

            echo -e "$ip\t$veces\t$sumaBytes bytes\t$primeraFecha\t$listaUrl" >> $ficheroTemporal2

            echo "$ip" >> "sospechosas_$codigoBuscar.txt"
            let sospechosas=$sospechosas+1
        fi
    fi
    
done < "$ficheroTemporal" 

cat $ficheroTemporal2 | sort

echo "Total: $totalPeticiones peticiones realizadas por $totalClientes clientes distintos."

if [ $sospechosas -gt 0 ]
then
    echo "Se han detectado $sospechosas IPs sospechosas. Consulta el fichero sospechosas_$codigoBuscar.txt."
else
    echo "No se ha detectado ninguna IP sospechosa."
fi

rm $ficheroTemporal
rm $ficheroTemporal2

exit 0