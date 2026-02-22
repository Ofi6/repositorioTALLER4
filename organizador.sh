#!/bin/bash

# 10a. Preguntar al usuario y guardar en variable
echo "¿Cómo quieres llamar a la carpeta de seguridad?"
read nombre_carpeta

# 10b. Crear la carpeta con la variable
mkdir "$nombre_carpeta"

# 10c. Mover los archivos específicos creados en el punto 9
# Nota del Arquitecto: Uso los nombres exactos para no mover tus archivos de bitacora.txt ni Evidencias.txt por error.
mv datos1.txt datos2.txt notas.txt "$nombre_carpeta"/

# 10d. Permisos de la carpeta: solo dueño tiene todos los permisos (Lectura 4 + Escritura 2 + Ejecución 1 = 7). Grupo y Otros = 0.
chmod 700 "$nombre_carpeta"

# 10e. Permisos de los archivos internos: solo lectura para el dueño (Lectura = 4). Grupo y Otros = 0.
chmod 400 "$nombre_carpeta"/*.txt

# 10f. Mensaje final y listado
echo "Blindaje completado para el usuario: $USER"
ls -l "$nombre_carpeta"
