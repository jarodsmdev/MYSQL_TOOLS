#!/bin/bash

# =========================================
# CONFIGURACIÓN
# =========================================

HOST="IP_DB_HOST"
USUARIO="USER"
PASSWORD="PASSWPRD"

BACKUP_DIR="./backups/mysql"

DATABASES=(
    "BBDD_1"
    "BBDD_2"
)

mkdir -p $BACKUP_DIR

# =========================================
# FUNCIÓN BACKUP
# =========================================

backup_databases() {

    FECHA=$(date +%Y%m%d_%H%M%S)

    OK_COUNT=0
    ERROR_COUNT=0

    TOTAL_DBS=${#DATABASES[@]}
    CURRENT=0

    START_TIME=$(date +%s)

    echo ""
    echo "======================================="
    echo "INICIO BACKUP: $(date)"
    echo "Bases a respaldar: $TOTAL_DBS"
    echo "======================================="

    for DB in "${DATABASES[@]}"
    do

        ((CURRENT++))

        echo ""
        echo "[$CURRENT/$TOTAL_DBS] Respaldando BD: $DB"

        mysqldump \
        -h $HOST \
        -u $USUARIO \
        -p"$PASSWORD" \
        --single-transaction \
        --quick \
        --routines \
        --triggers \
        --events \
        --default-character-set=utf8mb4 \
        --databases $DB \
        > $BACKUP_DIR/${DB}_$FECHA.sql

        if [ $? -eq 0 ]; then

            gzip $BACKUP_DIR/${DB}_$FECHA.sql

            FILE_SIZE=$(du -h $BACKUP_DIR/${DB}_$FECHA.sql.gz | cut -f1)

            echo "OK -> $DB ($FILE_SIZE)"

            ((OK_COUNT++))

        else

            echo "ERROR -> $DB"

            rm -f $BACKUP_DIR/${DB}_$FECHA.sql

            ((ERROR_COUNT++))

        fi

    done

    END_TIME=$(date +%s)
    DURATION=$((END_TIME - START_TIME))

    echo ""
    echo "======================================="
    echo "BACKUP FINALIZADO"
    echo "Backups exitosos : $OK_COUNT"
    echo "Backups con error: $ERROR_COUNT"
    echo "Duración total   : ${DURATION}s"
    echo "======================================="
}

# =========================================
# FUNCIÓN RESTORE
# =========================================

restore_databases() {

    OK_COUNT=0
    ERROR_COUNT=0

    FILES=($BACKUP_DIR/*.sql.gz)

    TOTAL_FILES=${#FILES[@]}
    CURRENT=0

    START_TIME=$(date +%s)

    echo ""
    echo "======================================="
    echo "INICIO RESTORE: $(date)"
    echo "Archivos encontrados: $TOTAL_FILES"
    echo "======================================="

    for FILE in "${FILES[@]}"
    do

        ((CURRENT++))

        DB=$(basename "$FILE" | cut -d'_' -f1)

        echo ""
        echo "[$CURRENT/$TOTAL_FILES] Restaurando BD: $DB"

        # ===== ELIMINAR BD =====
        mysql \
        -h $HOST \
        -u $USUARIO \
        -p"$PASSWORD" \
        -e "DROP DATABASE IF EXISTS \`$DB\`;"

        # ===== RESTORE =====
        gunzip -c "$FILE" | mysql \
        -h $HOST \
        -u $USUARIO \
        -p"$PASSWORD"

        if [ $? -eq 0 ]; then

            echo "OK -> $DB"

            ((OK_COUNT++))

        else

            echo "ERROR -> $DB"

            ((ERROR_COUNT++))

        fi

    done

    END_TIME=$(date +%s)
    DURATION=$((END_TIME - START_TIME))

    echo ""
    echo "======================================="
    echo "RESTORE FINALIZADO"
    echo "Restores exitosos : $OK_COUNT"
    echo "Restores con error: $ERROR_COUNT"
    echo "Duración total    : ${DURATION}s"
    echo "======================================="
}

# =========================================
# MENÚ PRINCIPAL
# =========================================

while true
do

    echo ""
    echo "======================================="
    echo " MYSQL BACKUP TOOL "
    echo "======================================="
    echo "1) Ejecutar Backup"
    echo "2) Ejecutar Restore"
    echo "3) Salir"
    echo "======================================="

    read -p "Selecciona una opción: " OPTION

    case $OPTION in

        1)
            backup_databases
            ;;

        2)

            echo ""
            read -p "⚠️ Esto eliminará las bases existentes. ¿Continuar? (y/n): " CONFIRM

            if [[ "$CONFIRM" == "y" || "$CONFIRM" == "Y" ]]; then
                restore_databases
            else
                echo "Restore cancelado."
            fi
            ;;

        3)
            echo "Saliendo..."
            exit 0
            ;;

        *)
            echo "Opción inválida."
            ;;

    esac

done
