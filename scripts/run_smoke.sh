#!/usr/bin/env bash
set -e

export PYTHONWARNINGS="ignore:Unverified HTTPS request"
robot -d results/smoke -i smoke tests
echo "✅ Smoke report: results/smoke/report.html"
