# pdca-github-skill

OpenClaw skill package for PDCA-based GitHub delivery.

## Contents

- `SKILL.md` – PDCA operating instructions (Plan → Do → Check → Act)
- `scripts/init_pdca_workspace.sh` – scaffold `working.md`, issue template, PR template
- `references/pdca-checklist.md` – gate checklist
- `dist/pdca-github.skill` – packaged OpenClaw skill artifact
- `PDCA-Skills-ReadPack.pdf` – mobile-friendly reading pack

## Quick Start

```bash
bash scripts/init_pdca_workspace.sh .
```

## Packaging

```bash
python3 /home/azureuser/.npm-global/lib/node_modules/openclaw/skills/skill-creator/scripts/package_skill.py . ./dist
```

