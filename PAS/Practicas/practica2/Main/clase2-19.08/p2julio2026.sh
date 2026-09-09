#ENUNCIADO PRÁCTICA 2 PAS JULIO 2026
#Este ejercicio es una modificación del ejercicio 3 de la práctica 2.
#Este ejercicio consiste en utilizar sed y grep para analizar un archivo de acceso web de un servidor
#Apache, como viene en el fichero access-exam.log.
#El archivo de acceso contiene registros de solicitudes HTTP a un servidor Apache, y cada línea sigue
#el formato estándar de acceso de Apache, que incluye la dirección IP, fecha y hora, tipo de solicitud,
#URL solicitada, código de respuesta HTTP, y tamaño de la respuesta en bytes.
#El objetivo de este ejercicio es crear un script en bash utilizando sed y grep que realice lo siguiente:

#1. Recibir por línea de comandos un ítem concreto a buscar en el archivo de acceso y comprobar que el
#ítem se ajusta a uno de los dos formatos esperados, mostrando un mensaje informativo cuando no sea así.
#Los formatos esperados son los dos siguientes:
#   • Formato ítem IP: 192.168.1.x (desde 192.168.1.0 hasta 192.168.1.100).
#   • Formato ítem URL: /x o bien /x.html (siendo x una cadena de longitud indeterminada de caracteres
#     alfabéticos en minúsculas).

#2. Filtrar las líneas que contienen solicitudes exitosas (código de respuesta HTTP 200) de tipo GET y
#el ítem a buscar, teniendo en cuenta además la siguiente restricción al filtrar dichas solicitudes:
#   • Cuando el ítem sea una IP: solo se tendrán en cuenta las solicitudes producidas en la primera
#     mitad de cada minuto (desde el segundo 0 hasta el 29, ambos inclusive).
#   • Cuando el ítem sea una URL: solo se tendrán en cuenta las solicitudes producidas en la segunda
#     mitad de cada minuto (desde el segundo 30 hasta el 59, ambos inclusive).

#3. Extraer la fecha (dd/Mmm/yyyy) y la hora (hh:mm:ss) de la solicitud y la dirección IP o la URL
#solicitada de esas líneas. Ordenar de forma numérica las solicitudes por dirección IP cuando el ítem
#a buscar sea una URL y de forma alfanumérica por URL cuando el ítem a buscar sea una IP. En función
#de tipo de ítem recibido (IP o URL) el formato de salida será el que aparece en los ejemplos de
#ejecución.

#4. Para llevar a cabo tareas auxiliares se pueden utilizar los comandos echo, exit, sort y cat, y el
#esquema condicional if-then-else-fi.


#EJECUCIÓN DEL SCRIPT
#El script debe ejecutarse de la siguiente manera:
#./pr2.sh archivo_de_acceso.log item_a_buscar
#Donde archivo_de_acceso.log es el archivo que contiene los registros de acceso del servidor Apache
#e item_a_buscar es el ítem concreto (IP o URL) a buscar.

#EJEMPLOS DE EJECUCIÓN
#i32goora@VTS2:~/pas/2526/p2/exam$ ./pr2.sh
#Argumentos erróneos. Uso: ./pr2.sh <fichero_log> <ip|url>

#i32goora@VTS2:~/pas/2526/p2/exam$ ./pr2.sh access-exam.xlsx url
#Se esperaba un fichero del tipo log.

#i32goora@VTS2:~/pas/2526/p2/exam$ ./pr2.sh access-exam.log url
#El ítem recibido no se ajusta a los formatos esperados:
#formato IP: 192.168.1.x (desde 192.168.1.0 hasta 192.168.1.100).
#formato URL: /x o bien /x.html donde x es una cadena de longitud indeterminada de caracteres
#alfabéticos en minúsculas.

#i32goora@VTS2:~/pas/2526/p2/exam$ ./pr2.sh access-exam.log /index.html
#Solicitudes exitosas de tipo GET producidas desde el segundo 30 al 59 para la URL: /index.html
#IP: 192.168.1.1 accedió el día 17/Mar/2024 a las 08 horas 52 minutos y 50 segundos.
#IP: 192.168.1.1 accedió el día 17/May/2025 a las 08 horas 45 minutos y 32 segundos.

#i32goora@VTS2:~/pas/2526/p2/exam$ ./pr2.sh access-exam.log /about
#Solicitudes exitosas de tipo GET producidas desde el segundo 30 al 59 para la URL: /about
#IP: 192.168.1.1 accedió el día 21/Apr/2022 a las 09 horas 07 minutos y 30 segundos.
#IP: 192.168.1.6 accedió el día 07/Mar/2025 a las 09 horas 25 minutos y 30 segundos.

#i32goora@VTS2:~/pas/2526/p2/exam$ ./pr2.sh access-exam.log 192.168.10.10
#El ítem recibido no se ajusta a los formatos esperados:
#formato IP: 192.168.1.x (desde 192.168.1.0 hasta 192.168.1.100).
#formato URL: /x o bien /x.html donde x es una cadena de longitud indeterminada de caracteres
#alfabéticos en minúsculas.

#i32goora@VTS2:~/pas/2526/p2/exam$ ./pr2.sh access-exam.log 192.168.1.1
#Solicitudes exitosas de tipo GET producidas desde el segundo 0 al 29 para la IP: 192.168.1.1
#URL: "/about" accedida el día 10/Mar/2026 a las 09 horas 32 minutos y 10 segundos.
#URL: "/contact" accedida el día 17/Jul/2024 a las 08 horas 50 minutos y 12 segundos.
#URL: "/index.html" accedida el día 17/Mar/2022 a las 09 horas 18 minutos y 00 segundos.
#URL: "/products" accedida el día 17/Mar/2025 a las 08 horas 58 minutos y 13 segundos.

#i32goora@VTS2:~/pas/2526/p2/exam$ ./pr2.sh access-exam.log 192.168.1.3
#Solicitudes exitosas de tipo GET producidas desde el segundo 0 al 29 para la IP: 192.168.1.3
#URL: "/index.html" accedida el día 17/Jan/2022 a las 09 horas 24 minutos y 00 segundos.
#URL: "/index.html" accedida el día 23/Mar/2023 a las 08 horas 57 minutos y 09 segundos.

#CRITERIOS DE EVALUACIÓN
#1. Evaluación funcionalidad filtrado por IP:
#   • Expresión regular para comprobar que el ítem recibido es una IP que cumple con el formato
#     esperado: 1,50 puntos si funciona correctamente, 0 puntos en caso contrario.
#   • Expresiones regulares para implementar la restante funcionalidad filtrado por IP: 3,20 puntos
#     (en función de la completitud y corrección de la implementación realizada).

#2. Evaluación funcionalidad filtrado por URL:
#   • Expresión regular para comprobar que el ítem recibido es una URL que cumple con el formato
#     esperado: 1,50 puntos si funciona correctamente, 0 puntos en caso contrario.
#   • Expresiones regulares para implementar la restante funcionalidad filtrado por URL: 3,20 puntos
#     (en función de la completitud y corrección de la implementación realizada).

#3. Comprobación de errores en los argumentos, claridad en las salidas generadas y comentarios sobre
#   la resolución implementada: 0,60 puntos.

#IMPORTANTE: Para valorar en conjunto ambas funcionalidades el script tiene que funcionar correctamente
#con al menos una de ellas, es decir, para valorar la funcionalidad filtrado por URL el script tiene
#que implementar correctamente la funcionalidad filtrado por IP, o viceversa.

#!/bin/bash

if [ $# -ne 2 ]
then
    echo "Argumentos erróneos. Uso: ./pr2.sh <fichero_log> <ip|url>"
    exit -1
fi

fichero=$1
buscar=$2

if [ ! -f "$fichero" ]; then
    echo "Error: El archivo '$fichero' no existe."
    exit 1
fi

if [[ "$fichero" != *.log ]]; then
    echo "Se esperaba un fichero del tipo log."
    exit 1
fi

if ! echo "$buscar" | grep -qE "^192\.168\.1\.([0-9]|[1-9][0-9]|100)$";
then

    if ! echo "$buscar" | grep -qE "(^\/[a-z]+$|^\/[a-z]+\.html$)$";
    then
        echo "El ítem recibido no se ajusta a los formatos esperados:"
        echo " formato IP: 192.168.1.x (desde 192.168.1.0 hasta 192.168.1.100)."
        echo " formato URL: /x o bien /x.html donde x es una cadena de longitud indeterminada de caracteres alfabéticos en minúsculas."
        exit 1
    fi

    buscarsinbarra="${buscar#/}"

    echo "Solicitudes exitosas de tipo GET producidas desde el segundo 30 al 59 para la URL: $buscar"
    sed -rne "s#^(.+\..+\..+\..+) - - \[(.+/.+/.+):(.+):(.+):([0-5][0-9]) \+0000\] \"GET $buscar HTTP/1\.1\" 200 .+#IP: \1 accedió el día \2 a las \3 horas \4 minutos y \5 segundos.#p" "$fichero" | sort -n
#IP: 192.168.1.1 accedió el día 17/May/2025 a las 08 horas 45 minutos y 32 segundos.
#192.168.1.1 - - [17/Mar/2025:08:45:32 +0000] "GET /index.html HTTP/1.1" 200 1043

    exit 0
fi
echo "Solicitudes exitosas de tipo GET producidas desde el segundo 0 al 29 para la IP: $buscar"
cat $fichero | sed -rne "s/^$buscar - - \[(.+\/.+\/.+):(.+):(.+):([0-2][0-9]) \+0000\] \"GET (\/.+) HTTP\/1\.1\" 200 .+$/URL: \"\5\" accedida el día \1 a las \2 horas \3 minutos y \4 segundos\./p" | sort
#URL: "/index.html" accedida el día 17/Jan/2022 a las 09 horas 24 minutos y 00 segundos.

exit 0