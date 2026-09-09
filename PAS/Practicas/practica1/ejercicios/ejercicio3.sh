#!/bin/bash

# ==============================================================================
# Desarrolla un script que permita comprobar que todos los usuarios de un 
# sistema que dispongan de una clave privada de SSH la tengan correctamente 
# protegida. Es decir, el script deberá comprobar que los permisos de dicha 
# clave estén configurados de tal forma que solo el propietario de la misma 
# pueda acceder a su contenido. Dicha clave, suele ubicarse dentro del home del 
# usuario, en una carpeta oculta llamada .ssh. El nombre del fichero por 
# defecto es id_rsa. Para este ejercicio, puedes suponer que el fichero de 
# clave, en caso de existir, estará en la ruta /home/<usuario>/.ssh/id_rsa. 
# Para ver si realmente el fichero está protegido, deberás tener en cuenta no 
# solo los permisos del propio fichero, sino también los de la carpeta .ssh y 
# del propio /home/<usuario>.
# 
# En el caso de encontrar algún usuario que tenga un fichero de clave 
# desprotegido, el script deberá mostrar un mensaje y, además, deberá crear un 
# fichero en el escritorio de dicho usuario (/home/<usuario>/Desktop) para 
# advertirle de ello.
# ==============================================================================

if [ $# -ne 1 ]; then #Comprueba si el número de argumentos es 1

    echo "Uso: $0 <directorio/home>"
    exit 1
fi

ruta=$1 
usuarios=$(find $ruta -maxdepth 1 -mindepth 1) #Busca los usuarios en una profundidad de uno (es decir en la carpeta dada "ruta")
echo "Usuarios encontrados: $usuarios" #Imprime los usuarios encontrados

for usuario in $usuarios; do #Recorre todos los usuarios

    permhome=$(stat -c %a $usuario) #Permisos en la carpeta usuario
    #stat       Obtiene informacion sobre un archivo o directorio
    #-c %a      Devuelve los permisos del archivo o directorio en formato octal (000-777)

    if [ -e "$usuario/.ssh" ]; then #Si existe usuario/.ssh

        permisosdir=$(stat -c %a $usuario/.ssh) #Permisos en la carpeta ssh del usuario

    else

        permisosdir=0
    fi

    if [ -e "$usuario/.ssh/id_rsa" ]; then #Si existe usuario/.ssh/id_rsa

        permisosfich=$(stat -c %a $usuario/.ssh/id_rsa) #Permisos en el fichero id_rsa del usuario
        
    else
    
        permisosfich=0
    fi    

    if [ $permhome -gt 700 ] || [ $permisosdir -gt 700 ] || [ $permisosfich -gt 600 ]; then #Si los permisos no son los correctos

        nombreusuario=$(echo $usuario | cut -d "/" -f 3) #Extrae el tercer elemento delimitando con / (1/2/3)

        echo "El usuario $nombreusuario tiene una clave privada de ssh en $usuario/ ssh/id_rsa que no está protegida. La clave debe ser accesible unicamente por el propietario."
        echo "El usuario $nombreusuario tiene una clave privada de ssh en $usuario/ ssh/id_rsa que no está protegida. La clave debe ser accesible unicamente por el propietario." > "$usuario/Desktop/AVISO"
        #Almacena el echo en Desktop/AVISO

    fi
done

echo
echo "Ejercicio finalizado correctamente"
exit 0 