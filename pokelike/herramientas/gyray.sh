#!/bin/bash
# Gimnasios con Rayquaza (prioridad Dragón). usage: NEXT=N bash gyray.sh
cd "$(dirname "$0")"
FFRE="$(cat ffre_dragon.txt)" TIPO=Dragon TERAG='Teralito Dragón|Tabla Draco|Colmillo Dragón' LINE=Rayquaza MEGAN=Rayquaza STARTER=Rayquaza FILLMAP=${FILLMAP:-4} bash gysession.sh
