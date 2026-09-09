#!/bin/bash

ficheroCompleto=$(mktemp)
ficheroSoloComandos=$(mktemp)

cat ~/.bash_history | grep '.' | tail -n 20 > $ficheroCompleto #Guardamos los últimos 20 comandos en un fichero temporalvcon el comando #tail -n 20
#Grep . filtra por líneas que tengan al menos un carácter

#cat ~/.bash_history | grep '.' | tail -n 20 | sed -rne 's/^([a-zA-Z]+)( .*|$)/\1/p' | sort | uniq

cat $ficheroCompleto | sed -rne 's/([^ ]+)( .*|$)/\1/p' | sort | uniq > $ficheroSoloComandos #Guardamos los nombres de los últimos 20 comandos ejecutados

while read comando #Recorremos cara comando único del fichero
do
    #Con grep -E filtramos el número de líneas que comienzan por el comando
    #Con wc -l contamos el número de líneas que coinciden
    veces=$(cat $ficheroCompleto | grep -E "^$comando" | wc -l)
    #calculo el maximo de cada comando
    fichAux=$(mktemp)
    cat $ficheroCompleto | grep -E "^$comando" > $fichAux #Guarda en un fichero auxiliar las líneas que comienzan por el comando
    #Aquí vamos a recorrer el fichero auxiliar para calcular el número máximo de argumentos
    maxArgumentos=$(while read linea
    do
        #tr -c toma todo menos espacios, con -d elimina todo excepto los espacios
        #wc -c cuenta la cantidad de espacios
        echo $linea | tr -c -d ' ' | wc -c
    done < $fichAux | sort -n | tail -n 1) #Sor ordena de menor a mayor y con el tail tomamos el mayor (el último)

    echo "Comando: $comando"
    echo " -> veces ejecutado: $veces"
    echo " -> máximo número de argumentos: $maxArgumentos"
    echo ""
done < $ficheroSoloComandos #Indica que estamos recorriendo el fichero que contiene únicamente los comandos

rm $ficheroCompleto #Borramos el fichero temporal que contiene los últimos 20 comandos
rm $ficheroSoloComandos #Borramos el fichero temporal que contiene los comandos únicos
rm $fichAux #Borramos el fichero auxiliar que contiene las líneas que comienzan por el comando

exit 0