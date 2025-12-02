#!/bin/bash
# Script de Deploy Rápido - Dashboard Robos CDMX

echo "🚀 Deploy Dashboard Robos CDMX"
echo "================================"
echo ""

# Colores
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 1. Verificar Git
echo "📦 Verificando Git..."
if ! command -v git &> /dev/null; then
    echo -e "${RED}❌ Git no está instalado${NC}"
    exit 1
fi
echo -e "${GREEN}✅ Git encontrado${NC}"

# 2. Verificar archivos críticos
echo ""
echo "📁 Verificando archivos..."
required_files=("app_streamlit.py" "requirements.txt" "data_reducido.csv")
for file in "${required_files[@]}"; do
    if [ ! -f "$file" ]; then
        echo -e "${RED}❌ Archivo faltante: $file${NC}"
        exit 1
    fi
done
echo -e "${GREEN}✅ Todos los archivos necesarios presentes${NC}"

# 3. Verificar tamaño de archivos
echo ""
echo "📊 Verificando tamaño de archivos..."
find . -type f -size +100M | while read file; do
    echo -e "${YELLOW}⚠️  Archivo grande detectado: $file${NC}"
    echo "   Considera usar Git LFS para archivos >100MB"
done

# 4. Inicializar Git si no existe
if [ ! -d ".git" ]; then
    echo ""
    echo "🔧 Inicializando repositorio Git..."
    git init
    git branch -M main
    echo -e "${GREEN}✅ Repositorio inicializado${NC}"
else
    echo ""
    echo -e "${GREEN}✅ Repositorio Git ya existe${NC}"
fi

# 5. Crear .gitignore si no existe
if [ ! -f ".gitignore" ]; then
    echo ""
    echo "📝 Creando .gitignore..."
    cat > .gitignore << 'EOF'
__pycache__/
*.pyc
.streamlit/secrets.toml
.env
.DS_Store
*.log
EOF
    echo -e "${GREEN}✅ .gitignore creado${NC}"
fi

# 6. Add y commit
echo ""
echo "💾 Preparando commit..."
git add .
git commit -m "Deploy: Dashboard Robos CDMX v1.0" || echo -e "${YELLOW}⚠️  No hay cambios para commitear${NC}"

# 7. Instrucciones finales
echo ""
echo -e "${GREEN}✅ Preparación completa!${NC}"
echo ""
echo "📋 SIGUIENTES PASOS:"
echo ""
echo "1️⃣  Crear repositorio en GitHub:"
echo "   https://github.com/new"
echo ""
echo "2️⃣  Conectar repositorio remoto:"
echo "   ${YELLOW}git remote add origin https://github.com/TU_USUARIO/dashboard-robos-cdmx.git${NC}"
echo ""
echo "3️⃣  Subir código:"
echo "   ${YELLOW}git push -u origin main${NC}"
echo ""
echo "4️⃣  Deploy en Streamlit Cloud:"
echo "   https://share.streamlit.io/"
echo "   - Conecta tu cuenta de GitHub"
echo "   - Selecciona el repositorio"
echo "   - Main file: app_streamlit.py"
echo "   - Click Deploy!"
echo ""
echo "🎉 Tu app estará en:"
echo "   https://TU_USUARIO-dashboard-robos-cdmx.streamlit.app"
echo ""
