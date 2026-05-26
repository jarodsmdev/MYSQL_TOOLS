<div align="center">

# MySQL Backup & Restore Tool

**Script automatizado para respaldo y restauración de bases de datos MySQL**

![Shell Script](https://img.shields.io/badge/Shell_Script-121011?style=for-the-badge&logo=gnu-bash&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)

</div>

---

## Descripción

**MySQL Backup & Restore Tool** es un script de Bash que automatiza el respaldo (`mysqldump`) y la restauración de múltiples bases de datos MySQL. Diseñado para entornos de producción, ofrece compresión automática, barrido de progreso, estadísticas de ejecución y un menú interactivo intuitivo.

---

## Requisitos

| Requisito | Descripción |
|-----------|-------------|
| **Sistema Operativo** | Linux / macOS / WSL |
| **Bash** | v4.0+ |
| **MySQL Client** | `mysql` y `mysqldump` |
| **Compresor** | `gzip` / `gunzip` |

### Instalación de dependencias

```bash
# Debian / Ubuntu
sudo apt update && sudo apt install mysql-client gzip

# RHEL / CentOS / Fedora
sudo yum install mysql gzip

# macOS
brew install mysql gzip
```

---

## 🚀 Instalación

```bash
git clone https://github.com/jarodsmdev/MYSQL_TOOLS.git
cd MYSQL_TOOLS
chmod +x mysql_tool.sh
```

---

## Configuración

Edita las variables al inicio del script `mysql_tool.sh`:

```bash
HOST="IP_DB_HOST"       # Host del servidor MySQL
USUARIO="USER"          # Usuario de base de datos
PASSWORD="PASSWPRD"     # Contraseña
BACKUP_DIR="./backups/mysql"  # Directorio de backups

DATABASES=(             # Bases de datos a respaldar
    "BBDD_1"
    "BBDD_2"
)
```

---

## Uso

```bash
./mysql_tool.sh
```

Esto mostrará un menú interactivo:

```
=======================================
 MYSQL BACKUP TOOL
=======================================
1) Ejecutar Backup
2) Ejecutar Restore
3) Salir
=======================================
```

### 🔹 Backup

Selecciona la opción **1**. El script generará un archivo comprimido `.sql.gz` por cada base de datos en `BACKUP_DIR` con el formato:

```
./backups/mysql/<BD>_<AAAAMMDD_HHMMSS>.sql.gz
```

Al finalizar muestra un resumen con:

- Backups exitosos
- Backups con error
- Duración total
- Tamaño de cada archivo

### 🔹 Restore

Selecciona la opción **2**. El script:

1. Busca archivos `*.sql.gz` en el directorio de backups.
2. Solicita confirmación antes de proceder.
3. Elimina las bases de datos existentes.
4. Restaura desde los archivos comprimidos.

> ⚠️ **Advertencia:** El restore **eliminará las bases de datos existentes** antes de restaurar. Asegúrate de tener un backup reciente.

---

## Estructura de Archivos

```
MYSQL_TOOLS/
├── mysql_tool.sh        # Script principal
├── backups/
│   └── mysql/           # Backups generados
│       ├── BBDD_1_20260526_143000.sql.gz
│       └── BBDD_2_20260526_143000.sql.gz
└── README.md
```

---

## 🧠 Funcionalidades Técnicas

| Característica | Detalle |
|----------------|---------|
| `--single-transaction` | Backup consistente sin bloqueo de tablas InnoDB |
| `--routines` | Respaldar procedimientos y funciones almacenadas |
| `--triggers` | Respaldar triggers |
| `--events` | Respaldar eventos programados |
| `--default-character-set=utf8mb4` | Soporte Unicode completo (emojis, acentos) |
| Compresión gzip | Reduce drásticamente el tamaño de los respaldos |
| Barrido de progreso | Indicador `[N/TOTAL]` por cada base de datos |
| Temporización | Cálculo de duración total de la operación |

---

## Contribuciones

Las contribuciones son bienvenidas. Para cambios importantes:

1. Haz un fork del proyecto.
2. Crea una rama con tu feature (`git checkout -b feature/mejora`).
3. Haz commit de tus cambios (`git commit -m 'feat: nueva funcionalidad'`).
4. Haz push a la rama (`git push origin feature/mejora`).
5. Abre un Pull Request.

---

## Licencia

Este proyecto está bajo la licencia **MIT**. Consulta el archivo `LICENSE` para más detalles.

---

## Autor

**Leonel Briones Palacios**

[![Portfolio](https://img.shields.io/badge/Portfolio-%23000000.svg?style=for-the-badge&logo=firefox&logoColor=white)](https://leonel-briones.netlify.app/)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-%230077B5.svg?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/leonel-briones-palacios/)
[![GitHub](https://img.shields.io/badge/GitHub-%23121011.svg?style=for-the-badge&logo=github&logoColor=white)](https://github.com/jarodsmdev)

---

<div align="center">
  <sub>Hecho con ❤️ por Leonel Briones Palacios</sub>
</div>
