#!/bin/bash

if [ $# -lt 1 ]
then
    echo "Por favor, proporciona el archivo de acceso."
    exit -1
fi

fichero=$1

if [ $# -ne 2 ]
then
    echo "Por favor, proporciona la opcion 'repite-si' o 'repite-no'."
    exit -1
fi

repite=$2

if [[ $repite != "repite-si" && $repite != "repite-no" ]]
then
    echo "Modo no valido. Usa 'repite-si' o 'repite-no'."
    exit -1
fi

if [ $repite == "repite-si" ]
then
    cat $fichero | sed -rne "s/(.+) - - \[.+\] \".+ (.+) .+\" .+ .+/\1 \2/p"
fi

if [ $repite == "repite-no" ]
then
    cat $fichero | sed -rne "s/(.+) - - \[.+\] \".+ (.+) .+\" .+ .+/\1 \2/p" | sort | uniq -c | sed -rne "s/^ +([0-9]+) ([1-9].+)$/\2 --> \1 veces/p"
fi

exit 0



# #!/bin/bash

# if [ $# -ne 2 ] && [ $# -ne 3 ]
# then
#     echo "Argumentos erróneos. Uso: ./ejercicio3_examen.sh <fichero_log> <codigo|4xx|5xx> [umbral]."
#     exit -1
# fi

# fichero=$1
# codigoBuscar=$2
# umbral=$3

# if [ ! -e $fichero ]
# then 
#     echo "Error, el fichero $fichero no existe."
#     exit -1
# fi
# tam=$(stat -c "%s" $fichero)
# if [ $tam -eq 0 ]
# then
#     echo "Error, el fichero $fichero está vacío."
#     exit -1
# fi

# # if [ "$codido" != "4"* ] && [ "$codido" != "5"* ]
# # then
# #     echo "Error, el código debe ser un número válido: [4**] ó [5**]"
# #     exit -1
# # fi

# errorCodigo=$(echo $codigoBuscar | grep -E "^[45]..")
# if [ -z $errorCodigo ]
# then
#     echo "Código no válido. Debes indicar un código de tres dígitos (por ejemplo, 404) o un rango (4xx o 5xx)."
#     exit -1
# fi 

# if [ -z $umbral ]
# then
#     umbral=3
# else
#     if [[ ! $umbral =~ ^[0-9]+$ ]]
#     then
#         echo "El umbral debe ser un número entero positivo."
#         exit -1
#     fi
# fi

# ficheroTemporal=$(mktemp)
# descartadas=0
# while read linea
# do
#     #192.168.1.10 - - [17/Mar/2025:09:33:50 +0000] "GET /home HTTP/1.1" 200 1043
#     num1=$(echo $linea | sed -rne "s/^([0-9]+)\.([0-9]+)\.([0-9]+)\.([0-9]+) .+/\1/p")
#     num2=$(echo $linea | sed -rne "s/^([0-9]+)\.([0-9]+)\.([0-9]+)\.([0-9]+) .+/\2/p")
#     num3=$(echo $linea | sed -rne "s/^([0-9]+)\.([0-9]+)\.([0-9]+)\.([0-9]+) .+/\3/p")
#     num4=$(echo $linea | sed -rne "s/^([0-9]+)\.([0-9]+)\.([0-9]+)\.([0-9]+) .+/\4/p")

#     if [ -z $num1 ] || [ -z $num2 ] || [ -z $num3 ] || [ -z $num4 ] || [ $num1 -lt 0 ] || [ $num1 -gt 255 ] || [ $num2 -lt 0 ] || [ $num2 -gt 255 ] || [ $num3 -lt 0 ] || [ $num3 -gt 255 ] || [ $num4 -lt 0 ] || [ $num4 -gt 255 ]
#     then
#         let descartadas=$descartadas+1
#     else
#         echo $linea >> $ficheroTemporal
#     fi
# done < "$fichero"

# echo "Se han descartado $descartadas líneas del fichero"
# totalPeticiones=0
# totalClientes=0
# sospechosas=0
# ficheroTemporal2=$(mktemp)
# while read linea
# do
#     ip=$(echo $linea | sed -rne "s/(.+) - - \[.+\] \".+ (.+) .+\" [0-9]+ [0-9]+/\1/p")
#     codigo=$(echo $linea | sed -rne "s/(.+) - - \[.+\] \".+ (.+) .+\" ([0-9]+) [0-9]+$/\3/p")
#     if [ $codigo -eq $codigoBuscar ]
#     then
#         veces=$(cat $ficheroTemporal | grep -E -c "^$ip .+")
#         todos_bytes=$(cat access.log | sed -rne "s/^$ip .+ ([0-9]+)$/\1/p")
#         sumaBytes=0
#         for x in $todos_bytes
#         do  
#             let sumaBytes=$sumaBytes+$x
#         done
#         primeraFecha=$(cat access.log | grep -E "^$ip .+" | head -n1 | sed -rne "s/^.+ \[(.+):..:..:.+\].+$/\1/p")
#         listaUrl=$(cat access.log | sed -rne "s/^$ip .+ \"....? (.+) HTTP.+$/\1/p" | tr '\n' ' ')

#         if [ $veces -ge $umbral ]
#         then
#             let totalPeticiones=$totalPeticiones+$veces
#             let totalClientes=$totalClientes+1

#             echo -e "$ip\t$veces\t$sumaBytes bytes\t$primeraFecha\t$listaUrl" >> $ficheroTemporal2

#             echo "$ip" >> "sospechosas_$codigoBuscar.txt"
#             let sospechosas=$sospechosas+1
#         fi
#     fi
    
# done < "$ficheroTemporal" 

# cat $ficheroTemporal2 | sort

# echo "Total: $totalPeticiones peticiones realizadas por $totalClientes clientes distintos."

# if [ $sospechosas -gt 0 ]
# then
#     echo "Se han detectado $sospechosas IPs sospechosas. Consulta el fichero sospechosas_$codigoBuscar.txt."
# else
#     echo "No se ha detectado ninguna IP sospechosa."
# fi

# rm $ficheroTemporal
# rm $ficheroTemporal2

# exit 0



# #!/bin/bash

# if [ $# -ne 2 ]
# then
#     echo "Argumentos erróneos. Uso: ./pr2.sh <fichero_log> <ip|url>"
#     exit -1
# fi

# fichero=$1
# buscar=$2

# if [ ! -f "$fichero" ]; then
#     echo "Error: El archivo '$fichero' no existe."
#     exit 1
# fi

# if [[ "$fichero" != *.log ]]; then
#     echo "Se esperaba un fichero del tipo log."
#     exit 1
# fi

# if ! echo "$buscar" | grep -qE "^192\.168\.1\.([0-9]|[1-9][0-9]|100)$";
# then

#     if ! echo "$buscar" | grep -qE "(^\/[a-z]+$|^\/[a-z]+\.html$)$";
#     then
#         echo "El ítem recibido no se ajusta a los formatos esperados:"
#         echo " formato IP: 192.168.1.x (desde 192.168.1.0 hasta 192.168.1.100)."
#         echo " formato URL: /x o bien /x.html donde x es una cadena de longitud indeterminada de caracteres alfabéticos en minúsculas."
#         exit 1
#     fi

#     buscarsinbarra="${buscar#/}"

#     echo "Solicitudes exitosas de tipo GET producidas desde el segundo 30 al 59 para la URL: $buscar"
#     sed -rne "s#^(.+\..+\..+\..+) - - \[(.+/.+/.+):(.+):(.+):([0-5][0-9]) \+0000\] \"GET $buscar HTTP/1\.1\" 200 .+#IP: \1 accedió el día \2 a las \3 horas \4 minutos y \5 segundos.#p" "$fichero" | sort -n
# #IP: 192.168.1.1 accedió el día 17/May/2025 a las 08 horas 45 minutos y 32 segundos.
# #192.168.1.1 - - [17/Mar/2025:08:45:32 +0000] "GET /index.html HTTP/1.1" 200 1043

#     exit 0
# fi
# echo "Solicitudes exitosas de tipo GET producidas desde el segundo 0 al 29 para la IP: $buscar"
# cat $fichero | sed -rne "s/^$buscar - - \[(.+\/.+\/.+):(.+):(.+):([0-2][0-9]) \+0000\] \"GET (\/.+) HTTP\/1\.1\" 200 .+$/URL: \"\5\" accedida el día \1 a las \2 horas \3 minutos y \4 segundos\./p" | sort
# #URL: "/index.html" accedida el día 17/Jan/2022 a las 09 horas 24 minutos y 00 segundos.

# exit 0