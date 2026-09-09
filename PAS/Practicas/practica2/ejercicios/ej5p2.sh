#!/bin/bash

interfaces=$(ifconfig | sed -rne 's/^([a-zA-Z].+) +Link encap.+/\1/p')

for interfaz in $interfaces
do
    echo "Interfaz: $interfaz"
    #dirección IP
    ifconfig $interfaz | sed -rne 's/ *inet addr:([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+) .+/ -> Dirección IP: \1/p'
    #máscara
    ifconfig $interfaz | sed -rne 's/.+ Bcast:([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+) Mask:.+/ -> Broadcast: \1/p'
    mascara=$(ifconfig $interfaz | sed -rne 's/.+ Mask:([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+).*/\1/p')
    if [ ! -z $mascara ]
    then
        numeros=$(echo $mascara | tr '.' ' ')
        contador=0
        for numero in $numeros
        do
            unos=$(echo "obase=2; ibase=10; $numero" | bc | grep -E '1' | wc -m)
            let unos=$unos-1
            if [ $unos -lt 0 ]
            then
                unos=0
            fi
            let contador=$contador+$unos
        done
        echo " -> Máscara de red: $contador bits"
    fi
    #broadcast
    broadcast=$(ifconfig $interfaz | sed -rne 's/.+ broadcast ([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+)/\1/p')
    if [ ! -z $broadcast ]
    then
        echo " -> Broadcast: $broadcast"
    else
        echo " -> Broadcast: No disponible"
    fi
    conectado=$(ethtool $interfaz 2> /dev/null | sed -rne 's/Link detected: +(.+)/\1/p' | grep -E -o 'yes|no')
    if [ "$conectado" == "yes" ]
    then
        echo " -> Cable conectado: Sí"
    else
        echo " -> Cable conectado: No"
    fi
    #velocidades soportadas
    velocidades=$(ethtool $interfaz 2> /dev/null | sed -rne 's/ *Supported link modes: +(.+)/\1/p')
    if [ ! -z "$velocidades" ]
    then
        masVelocidades=$(ethtool $interfaz 2> /dev/null | grep -E -A2 'Supported link modes:' | grep -v 'Supported link modes:')
        masVelocidades=$(echo $masVelocidades | tr '\t' ' ' | tr -d '\n')
        echo " -> Velocidades soportadas: $velocidades $masVelocidades"
    else
        echo " -> Velocidades soportadas: No disponible"
    fi
    #velocidades anunciadas
    velocidades=$(ethtool $interfaz 2> /dev/null | sed -rne 's/ *Advertised link modes: +(.+)/\1/p')
    if [ ! -z "$velocidades" ]
    then
        masVelocidades=$(ethtool $interfaz 2> /dev/null | grep -E -A2 'Advertised link modes:' | grep -v 'Advertised link modes:')
        masVelocidades=$(echo $masVelocidades | tr '\t' ' ' | tr -d '\n')
        echo " -> Velocidades anunciadas como disponibles: $velocidades $masVelocidades"
    else    
        echo " -> Velocidades anunciadas como disponibles: No disponible"
    fi
done

exit 0