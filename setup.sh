#!/bin/bash
set -e

echo "=== TradingAgents-CN 部署脚本 ==="
echo "开始安装依赖..."

# Upgrade pip
pip install --upgrade pip

# Install core dependencies first (avoid version conflicts)
pip install setuptools wheel

# Install plotly explicitly (it's commonly missing)
pip install plotly>=5.0.0

# Install pyyaml for config parsing
pip install pyyaml

# Install from pyproject.toml
pip install -e .

echo "=== 依赖安装完成 ==="
