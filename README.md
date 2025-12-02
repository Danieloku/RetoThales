# 🚨 Dashboard de Robos a Transeúnte CDMX

Dashboard interactivo para análisis de robos a transeúnte en Ciudad de México (2016-2025).  
Proyecto desarrollado para **Thales** y **Fiscalía General de Justicia CDMX** por el **Tecnológico de Monterrey**.

## 🎯 Características

- 📊 **Monitoreo en Tiempo Real**: Visualización de robos nocturnos (00:00-06:00) en fines de semana
- 🗺️ **Análisis Geoespacial**: Mapas interactivos con alcaldías, colonias y cuadrantes
- 🍺 **Análisis de Zonas de Bares**: Correlación entre establecimientos nocturnos y delitos
- 🤖 **Predicciones con ML**: Modelo XGBoost para predicción de zonas de riesgo hasta 2025
- 🔒 **Sistema de Login**: Roles de admin/usuario con permisos diferenciados

## 🚀 Demo

**Credenciales de prueba:**
- Usuario: `admin` / Contraseña: `123` (acceso completo)
- Usuario: `user` / Contraseña: `123` (sin predicciones)

## 🛠️ Tecnologías

- **Frontend:** Streamlit 1.31
- **Análisis de Datos:** Pandas, NumPy
- **Visualización:** Altair, Folium, PyDeck
- **Geoespacial:** GeoPandas, Shapely
- **Machine Learning:** XGBoost (modelo pre-entrenado)

## 📦 Instalación Local

```bash
# 1. Clonar repositorio
git clone https://github.com/TU_USUARIO/dashboard-robos-cdmx.git
cd dashboard-robos-cdmx

# 2. Instalar dependencias
pip install -r requirements.txt

# 3. Correr app
streamlit run app_streamlit.py
```

## 📁 Estructura

```
├── app_streamlit.py              # Código principal
├── requirements.txt              # Dependencias
├── .streamlit/config.toml        # Configuración
├── icons/                        # Logos
├── RetoThales/                   # Datos
│   ├── zonas_bares.geojson
│   └── data/xgboost/
└── data_reducido.csv
```

## 📊 Datos

- **Fuente:** FGJ CDMX, DENUE, INEGI
- **Periodo:** 2016-2024 (observados), 2025 (predicciones)
- **Filtro:** 00:00-06:00 hrs, viernes-domingo

## 👥 Equipo

Proyecto académico Tec de Monterrey para Thales/FGJ CDMX

---

**📧 Contacto:** [tu@email.com]
