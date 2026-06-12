#!/usr/bin/env bash
# destroy.sh — Teardown completo y seguro del proyecto
# Uso: ./scripts/destroy.sh
# Precauciones: destruye TODO. Asegurate de haber guardado lo que necesites.

set -euo pipefail

ENV_DIR="environments/dev"
SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "═══════════════════════════════════════════"
echo "  DESTROY — Secure Serverless Multi-Tier"
echo "  Entorno: dev"
echo "═══════════════════════════════════════════"
echo ""
echo "⚠️  ATENCIÓN: Esto va a destruir TODOS los recursos."
echo "   Incluyendo: Cloud Run, Cloud SQL, VPC, Secrets."
echo ""

cd "$SCRIPT_DIR/$ENV_DIR"

echo "▶️  Plan de destrucción:"
echo ""
terraform plan -destroy
echo ""

read -rp "¿Estás seguro? Escribí 'destroy' para confirmar: " confirmation

if [ "$confirmation" != "destroy" ]; then
    echo "❌ Cancelado."
    exit 1
fi

echo ""
echo "▶️  Ejecutando terraform destroy..."
echo ""

terraform destroy -auto-approve

echo ""
echo "✅ Destroy completado."
echo ""
echo "📌 Recordatorios post-destroy:"
echo "   1. Revisá GCP Console por recursos residuales"
echo "      (ej. VPC puede tener dependencias no eliminadas)"
echo "   2. Si creaste el bucket de state manualmente,"
echo "      borralo con:"
echo "      gsutil rm -r gs://TU_BUCKET-tfstate"
echo "   3. APIs habilitadas siguen activas (no generan costo)"
