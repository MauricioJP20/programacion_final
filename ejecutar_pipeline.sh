#!/usr/bin/env bash
set -o pipefail

echo " Iniciando pipeline reproducible - Amazon Laptop Prices"

echo "verificando quarto . . ."
if ! command -v quarto &> /dev/null; then
  echo "[ERROR] Quarto no está instalado o no se encuentra en el PATH." >&2
  exit 1
fi

ejecutar_qmd() {
  local archivo="$1"
  local etapa="$2"

  echo ""
  echo ">>> Ejecutando: $etapa ($archivo)..."

  if [ ! -f "$archivo" ]; then
    echo "[ERROR] No se encontró el archivo '$archivo'. Ejecución detenida." >&2
    exit 1
  fi

  if ! quarto render "$archivo"; then
    echo "[ERROR DE EJECUCIÓN] Falló el archivo: $archivo" >&2
    echo "El pipeline se detuvo para evitar resultados inconsistentes." >&2
    exit 1
  fi

  echo "[OK] $etapa finalizado correctamente."
}

echo "descargando y limpiando..."
ejecutar_qmd "descarga y limpieza.qmd" "Notebook de descarga y limpieza"

echo "generando EDA..."
if [ -f "Analisis_Exploratorio_de_Datos.qmd" ]; then
  ejecutar_qmd "Analisis_Exploratorio_de_Datos.qmd" "Informe EDA"
fi

echo "renderizando dashboard :D . . ."
ejecutar_qmd "dashboard.qmd" "Dashboard interactivo"

echo ""
echo "Pipeline finalizado con éxito."