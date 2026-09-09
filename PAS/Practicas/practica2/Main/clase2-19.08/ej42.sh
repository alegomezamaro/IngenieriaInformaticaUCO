#!/bin/bash
#Usuario:Contraseña:UID:GID:GECOS:Home:Shell

echo "1. Mostrar aquellos usuarios que tengan asignador interpretes sh o bash:"
cat /etc/passwd | sed -rne "s/^(.+):x:.+:.+:.*:.+:*(sh|bash).*$/\1/p"
echo

echo "2. Mostrar aquellos usuarios cuyo campo GECOS no este vacio:"
cat /etc/passwd | sed -rne "s/^(.+):x:.+:.+:.+:.+:.+$/\1/p"
echo

echo "3. Mostrar aquellos usuarios que tengan un UID par (considera 0 como par):"
cat /etc/passwd | sed -rne "s/^(.+):x:.*[02468]:.+:.+:.+:.+$/\1/p"
echo

exit 0