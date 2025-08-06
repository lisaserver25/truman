#!/bin/bash
################# T R U M A N     #######################################################3
# Comprimir archivos de root/
# tar -czvf /root/archivos.tar.gz -C /root/ -- *.sh

# Descomprimir el archivo archivos.tar.gz en la misma carpeta sin reemplazar archivos existentes
if [ -f /root/archivos.tar.gz ]; then
    # Crear un directorio temporal para la descompresión
    temp_dir=$(mktemp -d)
    
    # Descomprimir el archivo en el directorio temporal
    tar -xzvf /root/archivos.tar.gz -C "$temp_dir"
    
    # Mover los archivos descomprimidos al directorio original solo si no existen
    for file in "$temp_dir"/*; do
        dest_file="/root/$(basename "$file")"
        if [ ! -e "$dest_file" ]; then
            mv "$file" /root/
        else
            echo "El archivo $(basename "$file") ya existe en /root/ y no será reemplazado."
        fi
    done
    
    # Limpiar el directorio temporal
    rm -r "$temp_dir"
fi

#########  PRIMEROS PASOS #############################################
# Crear carpetas
mkdir -p /home/{01,02,03,NUEVO}-LINENCENET/00-PX  # 4 CARPETAS A LA VEZ
mkdir /CachePlex
mkdir /home/SEGURIDAD-SERVIDORES
mkdir /home/SeguridadPlex

mkdir /home/Seguridad/ 

# Configurar zona horaria
sudo timedatectl set-timezone Europe/Madrid

# INSTALAR ARCHIVOS NECESARIOS
sudo apt update
sudo apt install bc
sudo apt-get install xmlstarlet
sudo apt-get install jq
sudo apt update
sudo apt install curl -y



# Cambiar permisos de los scripts
chmod +x *.sh


#### ARCHIVOS DE INSTALACION ###########
chmod +x 0_instalacion_paso_0.sh
chmod +x 1_creacion_carpetas_zona_horaria_paso_1.sh
chmod +x 2_preparacion_rclone_paso_2.sh
chmod +x 3_editar_crontab_paso_3.sh
chmod +x 4_instalacion_plex_paso_4.sh
chmod +x 5_restaurar_copia_seguridad_paso_5.sh
chmod +x 5_plex_mover_carpetas_originales_instalacion.sh
chmod +x 8_manual_ultimos_pasos.sh

# Instalar dos2unix y convertir formato de línea de Windows a Unix
sudo apt-get install dos2unix
dos2unix plex_copias_seguridad.sh
dos2unix indice.sh
dos2unix instalar.sh
dos2unix iniciar.sh
dos2unix acceso_root.sh
dos2unix 0_instalacion_paso_0.sh
dos2unix 1_creacion_carpetas_zona_horaria_paso_1.sh
dos2unix 2_preparacion_rclone_paso_2.sh
dos2unix 3_editar_crontab_paso_3.sh
dos2unix 4_instalacion_plex_paso_4.sh
dos2unix 5_restaurar_copia_seguridad_paso_5.sh
dos2unix 8_manual_ultimos_pasos.sh
dos2unix actualizar_librerias_plex.sh
dos2unix 5_plex_mover_carpetas_originales_instalacion.sh
dos2unix plex_descomprimir_copia_seguridad.sh
dos2unix plex_renombrar_carpetas_originales.sh
dos2unix plex_desinstalar.sh
dos2unix instalar_nuevo.sh
dos2unix instalar_tautulli.sh

clear

echo ""
echo ""echo ""
echo ""
echo "Proceso Finalizado....."

##############################################3

echo "==========================="
echo -e "\e[32mINDICE GENERAL\e[0m"
echo "==========================="
echo ""
echo "1. Indice Servidor"
echo "2. Instalar Plex Nuevo"
echo "3. Instalar Plex Clonado"
echo "4. "
echo "5. " 
echo "6. Reboot Servidor" 
echo ""
echo "0. Salir"
echo ""
echo ""
read -p "Seleccione una opción (0-6): " opcion

case $opcion in
    1)
        ./indice.sh
        ;;
    2)
        ./instalar_nuevo.sh
        ;;
    6)
        echo "Reiniciar Servidor"
        sudo reboot
        ;;
    3)
        ./instalar.sh
        ;;
    5)
        echo "Ejecutar Nueva Opción 2"
        # Add the code for the new option here
        ;;
    6)
        echo "Ejecutar Nueva Opción 3"
        # Add the code for the new option here
        ;;
    0)
        echo "Salir"
        ;;
    *)
        echo "Opción no válida. Saliendo del menú..."
        ;;
esac
