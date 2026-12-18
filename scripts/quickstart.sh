#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="279"
SKILL_SLUG="uxd-spacing-8pt-layout-grid"
REPO_URL="https://github.com/vbc-official/uxd-spacing-8pt-layout-grid.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Target Breakpoints" "Device widths supported (e.g., 360px mobile, 768px tablet, 1024px laptop, 1280px/1440px desktop)."
  printf '  - %s: %s\n' "Navigation Chrome" "Presence of persistent sidebars, top bars, or collapsible drawers affecting available content width."
  printf '  - %s: %s\n' "Density Profile" "Whether the product is spacious/marketing-oriented or compact/enterprise."
  printf '  - %s: %s\n' "Max Content Width" "Maximum container width (e.g., 1200px, 1280px, or fluid) and outer page gutter rules."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] 8pt spacing scale token table with usage guidance for micro, component, and layout tiers."
  printf '%s\n' "2. [ ] Responsive grid specification (columns, gutters, outer margins, max-width) for all breakpoints."
  printf '%s\n' "3. [ ] Card and form spacing anatomy diagrams showing inner vs. outer proximity ratios."
  printf '%s\n' "4. [ ] Layout audit confirming zero horizontal scrollbars and consistent 4px/8px alignment."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Establish the Spacing Token Scale"
  printf '   - %s\n' "Define a bounded scale (space-0: 0, space-1: 4px, space-2: 8px, space-3: 12px, space-4: 16px, space-6: 24px, space-8: 32px, space-12: 48px, space-16: 64px)."
  printf '   - %s\n' "Ban arbitrary odd numbers (e.g., 7px, 13px, 19px) except when compensating for a 1px border in box-sizing."
  printf '%s\n' "2. Configure Responsive Grid & Breakpoint Rules"
  printf '   - %s\n' "Set up 4 columns (16px margin, 16px gutter) on mobile, 8 columns (24px margin, 24px gutter) on tablet, and 12 columns (32px+ margin, 24px gutter) on desktop."
  printf '   - %s\n' "Define container max-widths and fluid behavior above 1440px so lines and grids do not stretch excessively."
  printf '%s\n' "3. Establish Component & Section Proximity Hierarchy"
  printf '   - %s\n' "Assign tight spacing (4px-8px) between tightly coupled items (label + input, icon + text)."
  printf '   - %s\n' "Assign medium spacing (16px-24px) within cards/form groups and large spacing (32px-64px) between distinct page sections."
  printf '%s\n' "4. Standardize Container Padding & Optical Alignment"
  printf '   - %s\n' "Define consistent card padding presets (compact: 12px/16px, default: 20px/24px, spacious: 32px)."
  printf '   - %s\n' "Verify optical alignment of icons, rounded avatars, and full-bleed dividers inside padded containers."
  printf '%s\n' "5. Audit Rhythm Across Breakpoints"
  printf '   - %s\n' "Overlay 8px baseline/grid guides on key screens to catch off-grid drift and cramped vertical stacking."
  printf '   - %s\n' "Check mobile viewports for horizontal overflow caused by fixed-width elements or asymmetric padding."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Proximity Invariant: gap(between_groups) >= 1.5 * gap(within_group) to make grouping unambiguous without heavy divider lines."
  printf '  * %s\n' "Touch-Safe Interactive Gap: Minimum 8px gap between adjacent interactive controls to prevent mis-taps."
  printf '  * %s\n' "Border Compensation: When a 1px border is inside a fixed-height control (e.g., 40px button), use padding-block: 7px + 1px border or box-sizing: border-box."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
