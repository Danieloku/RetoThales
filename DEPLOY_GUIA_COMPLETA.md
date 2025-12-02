# 🚀 Guía Completa de Deploy - Dashboard Robos CDMX

## ⚠️ PROBLEMA CRÍTICO: Archivos Locales

Tu app usa rutas locales de Windows que NO funcionarán en la nube:
```python
BASE_PATH = "C:/Users/dansa/OneDrive/Documentos/tec/RetoThales"
```

**Necesitas modificar ANTES de hacer deploy.**

---

## 📋 PASO 1: Preparar Archivos

### 1.1 Modificar rutas en app_streamlit.py

Reemplaza estas líneas (20-28):

```python
# ANTES ❌
BASE_PATH = "C:/Users/dansa/OneDrive/Documentos/tec/RetoThales"
DATA_PATH = f"{BASE_PATH}/data_reducido.csv"
ZONAS_PATH = f"{BASE_PATH}/RetoThales/zonas_bares.geojson"
# ... etc

# DESPUÉS ✅
import os

# Detectar si estamos en local o en producción
if os.path.exists("C:/Users/dansa"):
    # LOCAL
    BASE_PATH = "C:/Users/dansa/OneDrive/Documentos/tec/RetoThales"
else:
    # PRODUCCIÓN (Streamlit Cloud)
    BASE_PATH = "."  # Carpeta actual

DATA_PATH = f"{BASE_PATH}/data_reducido.csv"
ZONAS_PATH = f"{BASE_PATH}/RetoThales/zonas_bares.geojson"
# ... etc
```

### 1.2 Estructura de archivos para GitHub

```
tu-repositorio/
├── app_streamlit.py          ← Tu código principal
├── requirements.txt           ← Dependencias
├── .streamlit/
│   └── config.toml           ← Configuración de tema
├── icons/                     ← Carpeta de íconos
│   ├── thales.png
│   ├── fgj.png
│   ├── tec.png
│   └── blank-profile-picture-973460_1280.webp
├── RetoThales/               ← Datos geográficos
│   ├── zonas_bares.geojson
│   ├── limite-de-las-alcaldas.json
│   ├── catlogo-de-colonias.json
│   ├── cuadrantes.geojson
│   └── data/
│       ├── delitos_cdmx_train_test_full.csv
│       ├── geo_kmeans_final_centroids.csv
│       └── xgboost/
│           └── exports_xgb_full/
│               ├── xgb_predicciones_2016_2026.csv
│               ├── cells_geom_latlon.csv
│               ├── delitos_observados_2016_2024.csv
│               └── scores_xgb_por_celda.csv
├── data_reducido.csv         ← Dataset principal
└── README.md                 ← Documentación
```

---

## 🌐 OPCIÓN 1: Streamlit Community Cloud (RECOMENDADO)

### ✅ Ventajas:
- ✅ **100% GRATIS**
- ✅ Deploy en 5 minutos
- ✅ URL pública automática
- ✅ SSL gratis (HTTPS)
- ✅ Actualizaciones automáticas desde GitHub

### ❌ Limitaciones:
- Recursos limitados (1 GB RAM)
- Archivos grandes pueden ser problema
- URL de Streamlit (puedes usar dominio custom)

### Pasos:

#### 1. Crear repositorio en GitHub

```bash
# En tu carpeta del proyecto
git init
git add .
git commit -m "Initial commit - Dashboard Robos CDMX"
git branch -M main
git remote add origin https://github.com/TU_USUARIO/dashboard-robos-cdmx.git
git push -u origin main
```

**⚠️ IMPORTANTE:** Si tus archivos CSV son muy grandes (>100MB), necesitas usar Git LFS:

```bash
# Instalar Git LFS
git lfs install

# Trackear archivos grandes
git lfs track "*.csv"
git lfs track "*.geojson"
git add .gitattributes
git commit -m "Add Git LFS"
git push
```

#### 2. Deploy en Streamlit Cloud

1. Ve a: https://share.streamlit.io/
2. Haz clic en "New app"
3. Conecta tu cuenta de GitHub
4. Selecciona:
   - Repository: `TU_USUARIO/dashboard-robos-cdmx`
   - Branch: `main`
   - Main file path: `app_streamlit.py`
5. Haz clic en "Deploy"

**🎉 Tu app estará en:** `https://TU_USUARIO-dashboard-robos-cdmx.streamlit.app`

#### 3. Configurar secretos (opcional)

Si quieres ocultar usuarios/contraseñas:

1. En Streamlit Cloud → Settings → Secrets
2. Agregar:
```toml
[users]
admin_password = "tu_password_seguro"
user_password = "otro_password"
```

3. Modificar código:
```python
import streamlit as st

USERS = {
    "admin": {
        "password": st.secrets["users"]["admin_password"],
        "role": "admin",
        "name": "Administrador"
    }
}
```

---

## 🐳 OPCIÓN 2: Docker + Cualquier Servidor

### Ventajas:
- Control total del servidor
- Puedes usar cualquier proveedor (AWS, Azure, DigitalOcean)
- Mejor rendimiento para archivos grandes

### Pasos:

#### 1. Crear Dockerfile

```dockerfile
FROM python:3.11-slim

WORKDIR /app

# Instalar dependencias del sistema
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    software-properties-common \
    && rm -rf /var/lib/apt/lists/*

# Copiar archivos
COPY requirements.txt .
COPY app_streamlit.py .
COPY icons/ icons/
COPY RetoThales/ RetoThales/
COPY data_reducido.csv .

# Instalar dependencias Python
RUN pip install --no-cache-dir -r requirements.txt

# Exponer puerto
EXPOSE 8501

# Comando para correr
CMD ["streamlit", "run", "app_streamlit.py", "--server.port=8501", "--server.address=0.0.0.0"]
```

#### 2. Construir y correr

```bash
# Construir imagen
docker build -t dashboard-robos-cdmx .

# Correr localmente (prueba)
docker run -p 8501:8501 dashboard-robos-cdmx

# Acceder en: http://localhost:8501
```

#### 3. Deploy en servidor

**DigitalOcean (más fácil):**
```bash
# Subir imagen a Docker Hub
docker tag dashboard-robos-cdmx tuusuario/dashboard-robos-cdmx
docker push tuusuario/dashboard-robos-cdmx

# En tu servidor
docker pull tuusuario/dashboard-robos-cdmx
docker run -d -p 80:8501 --name dashboard tuusuario/dashboard-robos-cdmx
```

---

## ☁️ OPCIÓN 3: Azure Web Apps (si Thales/FGJ usa Azure)

### Ventajas:
- Integración con Azure AD
- Mejor para entornos empresariales
- SLA garantizado

### Pasos:

```bash
# 1. Instalar Azure CLI
az login

# 2. Crear resource group
az group create --name rg-dashboard-cdmx --location eastus

# 3. Crear app service plan
az appservice plan create \
    --name plan-dashboard \
    --resource-group rg-dashboard-cdmx \
    --sku B1 \
    --is-linux

# 4. Crear web app
az webapp create \
    --name dashboard-robos-cdmx \
    --resource-group rg-dashboard-cdmx \
    --plan plan-dashboard \
    --runtime "PYTHON:3.11"

# 5. Configurar startup command
az webapp config set \
    --name dashboard-robos-cdmx \
    --resource-group rg-dashboard-cdmx \
    --startup-file "streamlit run app_streamlit.py --server.port=8000 --server.address=0.0.0.0"

# 6. Deploy desde local
az webapp up \
    --name dashboard-robos-cdmx \
    --resource-group rg-dashboard-cdmx \
    --runtime "PYTHON:3.11"
```

**URL:** `https://dashboard-robos-cdmx.azurewebsites.net`

---

## 🔒 OPCIÓN 4: Servidor Privado (Intranet Thales/FGJ)

Si necesitan que esté **solo** en red interna:

```bash
# En servidor Linux interno
sudo apt update
sudo apt install python3-pip

# Instalar dependencias
pip3 install -r requirements.txt

# Correr con systemd (reinicio automático)
sudo nano /etc/systemd/system/dashboard.service
```

Contenido del servicio:
```ini
[Unit]
Description=Dashboard Robos CDMX
After=network.target

[Service]
Type=simple
User=www-data
WorkingDirectory=/opt/dashboard
ExecStart=/usr/local/bin/streamlit run app_streamlit.py --server.port=8501
Restart=always

[Install]
WantedBy=multi-user.target
```

```bash
# Activar servicio
sudo systemctl enable dashboard
sudo systemctl start dashboard

# Ver logs
sudo journalctl -u dashboard -f
```

---

## ⚡ RECOMENDACIÓN FINAL

Para tu caso, te recomiendo:

### 1. **Para demo/prueba inicial:**
→ **Streamlit Cloud** (gratis, 5 minutos)

### 2. **Para producción con Thales/FGJ:**
→ **Azure Web Apps** (si usan Azure) o **Docker en servidor privado**

### 3. **Si archivos son muy grandes (>500MB):**
→ Considera usar **base de datos** en vez de CSVs:
   - PostgreSQL + PostGIS para datos geográficos
   - Cargar CSVs una vez a la DB
   - Modificar código para leer de DB en vez de archivos

---

## 🐛 Troubleshooting Común

### Error: "Module not found"
```bash
# Verificar requirements.txt está completo
pip freeze > requirements.txt
```

### Error: "Memory limit exceeded"
```python
# Optimizar carga de datos
@st.cache_data(max_entries=10)
def load_data():
    return pd.read_csv('data.csv', low_memory=True)
```

### Error: "File not found"
```python
# Usar rutas relativas
import os
BASE_PATH = os.path.dirname(__file__)
```

---

## 📞 Siguiente Paso

¿Qué opción prefieres?

1. **Streamlit Cloud** → Te ayudo a subir a GitHub
2. **Docker** → Te creo el Dockerfile completo
3. **Azure** → Te ayudo con comandos específicos
4. **Servidor privado** → Te doy script de instalación

Dime cuál y te guío paso a paso. 🚀
