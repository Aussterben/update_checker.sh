#!/bin/bash

#Colores
greenColour="\e[0;32m\033[1m"
endColour="\033[0m\e[0m"
redColour="\e[0;31m\033[1m"
blueColour="\e[0;34m\033[1m"
yellowColour="\e[0;33m\033[1m"
purpleColour="\e[0;35m\033[1m"
turquoiseColour="\e[0;36m\033[1m"
grayColour="\e[0;37m\033[1m"

echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Bienvenido${endColour}\n"
echo -e "${redColour}
⠀⠀⠀⠀⠀⠀⠀⢀⣤⣴⣾⣿⣿⣿⣿⣿⣿⣷⣦⣤⡀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⣠⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣄⠀⠀⠀⠀⠀
⠀⠀⠀⠀⣴⣿⣿⣿⣿⣿⠿⠛⠛⠉⠉⠛⠛⠿⣿⣿⣿⣿⣿⣦⠀⠀⠀⠀
⠀⠀⠀⣼⣿⣿⣿⠟⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠛⢿⣿⣿⣧⠀⠀⠀
⢰⣶⣶⣿⣿⠏⠀⠀⠀⠀⠀⣠⣾⣿⣿⣷⣄⠀⠀⠀⠀⠀⠙⢿⣿⣶⣶⡆
⠈⠉⠉⠉⠁⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀⠀⠀⠀⠉⠉⠉⠁
⢰⣶⣶⣶⣶⡄⠀⠀⠀⠀⠀⠙⢿⣿⣿⡿⠋⠀⠀⠀⠀⠀⢀⣴⣶⣶⣶⡆
⠀⠀⠀⢻⣿⣿⣷⣄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣴⣿⣿⡟⠀⠀⠀
⠀⠀⠀⠀⠻⣿⣿⣿⣿⣷⣶⣤⣄⣀⣀⣠⣤⣶⣾⣿⣿⣿⣿⠟⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠙⠿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠋⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠈⠛⠻⢿⣿⣿⣿⣿⣿⣿⡿⠟⠛⠁
${endColour}⠀⠀⠀⠀⠀⠀⠀
"

# Verificamos si se tiene que actualizar el sistema
echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Buscando paquetes para actualizar${endColour}"

# actualización del sistema
sudo apt update &>/dev/null 

UPDATES=$(apt list --upgradable 2>/dev/null | wc -l)

if [ "$UPDATES" -eq 0 ]; then
    echo -e "\n${yellowColour}[+]${endColour} ${grayColour}El sistema está actualizado${endColour}"
else
    echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Hay $UPDATES paquete(s) que se pueden actualizar${endColour}"

    # Preguntamos al usuario que si desea actualizar
    read -p $'\n[+] ¿Desea actualizar ahora? (s/n): ' ANSWER

    # convertimos la respuesta a minúsculas
    ANSWER=$(echo "$ANSWER" | tr '[:upper:]' '[:lower:]')

    if [[ "$ANSWER" == "s" || "$ANSWER" == "sí" ]]; then
      echo -e "\n${yellowColour}[+]${endColour}${grayColour} Actualizando el sistema...${endColour}\n"
      sudo apt upgrade -y &>/dev/null 
      echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Actualización completada${endColour}"
      echo -e "\n${yellowColour}[+]${endColour} ${grayColour}Se han actualizado $UPDATES paquetes${endColour}"
    else
      echo -e "\n${redColour}[!]${endColour} ${grayColour}No se realizará ninguna actualización${endColour}"
    fi
fi 
