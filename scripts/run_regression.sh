#!/usr/bin/env bash
set -e

export PYTHONWARNINGS="ignore:Unverified HTTPS request"
robot -d results/regression -i regression tests
echo "✅ Regression report: results/regression/report.html"
