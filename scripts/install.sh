#!/bin/bash
# ClawSwarm Installation Script

set -e

echo "🦞 Installing ClawSwarm..."

# Clone ClawTeam if not installed
if ! command -v clawteam &> /dev/null; then
    echo "📦 ClawTeam not found, installing..."
    git clone https://github.com/edwardqiu1976/ClawTeam-OpenClaw.git /tmp/clawteam-openclaw
    cd /tmp/clawteam-openclaw
    pip install -e .
    cd -
    rm -rf /tmp/clawteam-openclaw
else
    echo "✅ ClawTeam already installed"
fi

# Create clawteam skill if needed
if [ ! -d ~/.openclaw/workspace/skills/clawteam ]; then
    echo "📦 Installing ClawTeam skill..."
    mkdir -p ~/.openclaw/workspace/skills/clawteam
fi

# Setup exec approvals
echo "🔐 Configuring exec approvals..."
python3 -c "
import json
import pathlib

p = pathlib.Path.home() / '.openclaw' / 'exec-approvals.json'
if p.exists():
    d = json.loads(p.read_text())
    d.setdefault('defaults', {})['security'] = 'allowlist'
    p.write_text(json.dumps(d, indent=2))
    print('Updated exec-approvals.json: security = allowlist')
"

# Add clawteam to allowlist
if command -v openclaw &> /dev/null; then
    openclaw approvals allowlist add --agent "*" "*/clawteam" 2>/dev/null || true
fi

echo "✅ ClawSwarm installed!"
echo ""
echo "Usage: Restart OpenClaw, then say:"
echo "  'Build a user auth module. Use clawswarm to spawn 3 agents.'"