#!/bin/bash
#Nombre:x:GID:Miembros

echo "1. Grupos con GID par:"
cat /etc/group | sed -rne "s/^(.+):.+:(.*[02468]):.*$/\1, \2/p"
echo

echo "2. Grupos cuyo nombre solo contiene 2 vocales:"
cat /etc/group | sed -rne "s/^([^aeiou]*[aeiou]{1,1}[^aeiou]*[aeiou]{1,1}[^aeiou]*):.+:.+:.*$/\1/p"
echo

echo "3. Grupos cuyo nombre No contiene 2 letras iguales seguidas:"
cat /etc/group | sed -rne "s/^(.*):.+:.+:.*$/\1/p" | grep -E -v "([a-zA-Z])\1"
echo

echo "4. Muestre el contenido del fichero de forma amigable. Por cada grupo se imprimirá Nombre y GID:"
cat /etc/group | sed -rne "s/^(.*):.+:(.+):.*$/Nombre: \1\n| -> GID: \2/p"
echo

exit 0