#!/bin/bash
#Usuario:Contraseña:UID:GID:GECOS:Home:Shell
#En la UCO la contraseña no es x es *

echo "1. Usuarios cuyo nombre empieza con la letra ’l’:"
cat /etc/passwd | sed -rne "s/^(l.+):x:.+:.+:.*:.+:.+$/\1/p"
echo

echo "2. Usuarios con shell valido:"
cat /etc/passwd | sed -rne "s/^(.+):x:.+:.+:.*:.+:(/bin/false|/usr/sbin/nologin)$/\1/p"
echo

echo "3. UID de los usuarios cuyo directorio home no esta en home:"
cat /etc/passwd | grep -E -v "/home" | sed -rne "s/.+:x:(.+):.+:.*:.+:.+/\1/p"
echo

echo "4. Usuarios con GID mayor que 1000:"
cat /etc/passwd | sed -rne "s/^(.+):x:.+:[1-9][0-9]{3,}:.*:.+:.+$/\1/p"
echo

echo "5. Usuarios y su UID con una ’,’ en su gecos:"
cat /etc/passwd | sed -rne "s/^(.+):x:(.+):.+:.*,.*:.+:.+$/\1, \2/p"
echo

exit 0



# #!/bin/bash
# #Usuario:Contraseña:UID:GID:GECOS:Home:Shell

# echo "1. Mostrar aquellos usuarios que tengan asignador interpretes sh o bash:"
# cat /etc/passwd | sed -rne "s/^(.+):x:.+:.+:.*:.+:*(sh|bash).*$/\1/p"
# echo

# echo "2. Mostrar aquellos usuarios cuyo campo GECOS no este vacio:"
# cat /etc/passwd | sed -rne "s/^(.+):x:.+:.+:.+:.+:.+$/\1/p"
# echo

# echo "3. Mostrar aquellos usuarios que tengan un UID par (considera 0 como par):"
# cat /etc/passwd | sed -rne "s/^(.+):x:.*[02468]:.+:.+:.+:.+$/\1/p"
# echo

# exit 0



# #!/bin/bash
# #Nombre:x:GID:Miembros

# echo "1. Grupos con GID par:"
# cat /etc/group | sed -rne "s/^(.+):.+:(.*[02468]):.*$/\1, \2/p"
# echo

# echo "2. Grupos cuyo nombre solo contiene 2 vocales:"
# cat /etc/group | sed -rne "s/^([^aeiou]*[aeiou]{1,1}[^aeiou]*[aeiou]{1,1}[^aeiou]*):.+:.+:.*$/\1/p"
# echo

# echo "3. Grupos cuyo nombre No contiene 2 letras iguales seguidas:"
# cat /etc/group | sed -rne "s/^(.*):.+:.+:.*$/\1/p" | grep -E -v "([a-zA-Z])\1"
# echo

# echo "4. Muestre el contenido del fichero de forma amigable. Por cada grupo se imprimirá Nombre y GID:"
# cat /etc/group | sed -rne "s/^(.*):.+:(.+):.*$/Nombre: \1\n| -> GID: \2/p"
# echo

# exit 0



# # #!/bin/bash
# #Usuario:Contraseña:UID:GID:GECOS:Home:Shell
# #Nombre:Contraseña:GID:Miembros

# if [ $# -lt 1 ] || [ $# -gt 2 ]; then
#     echo "Argumentos erróneos. Uso: $0 <Shell> [par|rango]."
#     exit 1
# fi

# shell="$1"
# tipo="$2"

# if [ -z "$tipo" ]; then
#     read -p "Introduce par o rango: " tipo
# fi

# if [ "$tipo" != "par" ] && [ "$tipo" != "rango" ]; then
#     echo "Opción no válida. Debe ser 'par' o 'rango'."
#     exit 1
# fi

# while read -r linea; do
#     if echo "$linea" | grep -qE ":$shell$"; then
#         continue
#     fi

#     if ! echo "$linea" | grep -qE '^[^:]*([a-zA-Z])\1[^:]*:'; then
#         continue
#     fi

#     if [ "$tipo" == "par" ]; then
#         if ! echo "$linea" | grep -qE '^[^:]+:[^:]+:[0-9]*[02468]:'; then
#             continue
#         fi
#     else
#         if ! echo "$linea" | grep -qE '^[^:]+:[^:]+:[0-9]{1,2}:'; then
#             continue
#         fi
#     fi

#     logname=$(echo "$linea" | sed -rnE 's/^([^:]+):.*/\1/p')
#     uid=$(echo "$linea" | sed -rnE 's/^[^:]+:[^:]+:([0-9]+):.*/\1/p')
#     gid=$(echo "$linea" | sed -rnE 's/^[^:]+:[^:]+:[0-9]+:([0-9]+):.*/\1/p')
#     groupname=$(sed -rnE "s/^([^:]+):[^:]*:$gid:.*$/\1/p" /etc/group)
#     user_shell=$(echo "$linea" | sed -rnE 's/^.+:([^:]+)$/\1/p')

#         # Imprimir salida amigable
#         echo "Logname: $logname"
#         echo " -> UID: $uid"
#         echo " -> Groupname: $groupname"
#         echo " -> GID: $gid"
#         echo " -> Shell: $user_shell"
#         echo
#     done < "/etc/passwd"

# exit 0