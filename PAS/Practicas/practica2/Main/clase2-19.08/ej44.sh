#!/bin/bash
# Este ejercicio es una modificación del ejercicio 4 de la práctica 2. 
# Desarrollar un script que muestre el contenido del fichero /etc/passwd/ (y parte del fichero 
# /etc/group/) de forma amigable. El script recibirá dos argumentos. Un argumento que será 
# una cadena de texto que corresponde con un tipo de shell y un segundo parámetro que puede 
# ser "par" o"rango" indicando si el UID del usuario a buscar será par o por un número menor de 
# 100. Este parámetro es opcional. Si no se indica, se pedirá por teclado al usuario. Sólo se 
# mostrarán los usuarios que cumplan las siguientes condiciones: 
#   • NO tengan esa cadena como shell del sistema 
#   • Su nombre de usuario contenga dos letras iguales seguidas 
#   • Su UID sea un número par o un rango en función del segundo parámetro. En caso de ser 
#     "rango", se cogerán los UID menores de 100 
# La salida se mostrará de la siguiente manera: 
#   • Logname del usuario 
#   • UID del usuario 
#   • Groupname de su grupo primario (aquí tendrás que acceder a /etc/group/ sabiendo su GID) 
#   • GID del grupo primario 
#   • Shell por defecto

#Usuario:Contraseña:UID:GID:GECOS:Home:Shell
#Nombre:Contraseña:GID:Miembros

if [ $# -lt 1 ] || [ $# -gt 2 ]; then
    echo "Argumentos erróneos. Uso: $0 <Shell> [par|rango]."
    exit 1
fi

shell="$1"
tipo="$2"

if [ -z "$tipo" ]; then
    read -p "Introduce par o rango: " tipo
fi

if [ "$tipo" != "par" ] && [ "$tipo" != "rango" ]; then
    echo "Opción no válida. Debe ser 'par' o 'rango'."
    exit 1
fi

while read -r linea; do
    if echo "$linea" | grep -qE ":$shell$"; then
        continue
    fi

    if ! echo "$linea" | grep -qE '^[^:]*([a-zA-Z])\1[^:]*:'; then
        continue
    fi

    if [ "$tipo" == "par" ]; then
        if ! echo "$linea" | grep -qE '^[^:]+:[^:]+:[0-9]*[02468]:'; then
            continue
        fi
    else
        if ! echo "$linea" | grep -qE '^[^:]+:[^:]+:[0-9]{1,2}:'; then
            continue
        fi
    fi

    logname=$(echo "$linea" | sed -rnE 's/^([^:]+):.*/\1/p')
    uid=$(echo "$linea" | sed -rnE 's/^[^:]+:[^:]+:([0-9]+):.*/\1/p')
    gid=$(echo "$linea" | sed -rnE 's/^[^:]+:[^:]+:[0-9]+:([0-9]+):.*/\1/p')
    groupname=$(sed -rnE "s/^([^:]+):[^:]*:$gid:.*$/\1/p" /etc/group)
    user_shell=$(echo "$linea" | sed -rnE 's/^.+:([^:]+)$/\1/p')

        # Imprimir salida amigable
        echo "Logname: $logname"
        echo " -> UID: $uid"
        echo " -> Groupname: $groupname"
        echo " -> GID: $gid"
        echo " -> Shell: $user_shell"
        echo
    done < "/etc/passwd"

exit 0