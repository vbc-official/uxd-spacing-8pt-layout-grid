#!/usr/bin/env python3
"""Python runner and input validator for uxd-spacing-8pt-layout-grid."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "279",
  "slug": "uxd-spacing-8pt-layout-grid",
  "title": "Consistent 8pt Spacing Scales, Breakpoints, and Visual Rhythm",
  "description": "Defines a disciplined 8pt spatial system, 4pt micro-spacing exceptions, responsive column grids, and proximity rules that create clear grouping and visual rhythm across viewports.",
  "category": "UI/UX & Design Systems",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Target Breakpoints",
      "detail": "Device widths supported (e.g., 360px mobile, 768px tablet, 1024px laptop, 1280px/1440px desktop)."
    },
    {
      "field": "Navigation Chrome",
      "detail": "Presence of persistent sidebars, top bars, or collapsible drawers affecting available content width."
    },
    {
      "field": "Density Profile",
      "detail": "Whether the product is spacious/marketing-oriented or compact/enterprise."
    },
    {
      "field": "Max Content Width",
      "detail": "Maximum container width (e.g., 1200px, 1280px, or fluid) and outer page gutter rules."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Establish the Spacing Token Scale",
      "actions": [
        "Define a bounded scale (space-0: 0, space-1: 4px, space-2: 8px, space-3: 12px, space-4: 16px, space-6: 24px, space-8: 32px, space-12: 48px, space-16: 64px).",
        "Ban arbitrary odd numbers (e.g., 7px, 13px, 19px) except when compensating for a 1px border in box-sizing."
      ]
    },
    {
      "stepTitle": "Configure Responsive Grid & Breakpoint Rules",
      "actions": [
        "Set up 4 columns (16px margin, 16px gutter) on mobile, 8 columns (24px margin, 24px gutter) on tablet, and 12 columns (32px+ margin, 24px gutter) on desktop.",
        "Define container max-widths and fluid behavior above 1440px so lines and grids do not stretch excessively."
      ]
    },
    {
      "stepTitle": "Establish Component & Section Proximity Hierarchy",
      "actions": [
        "Assign tight spacing (4px-8px) between tightly coupled items (label + input, icon + text).",
        "Assign medium spacing (16px-24px) within cards/form groups and large spacing (32px-64px) between distinct page sections."
      ]
    },
    {
      "stepTitle": "Standardize Container Padding & Optical Alignment",
      "actions": [
        "Define consistent card padding presets (compact: 12px/16px, default: 20px/24px, spacious: 32px).",
        "Verify optical alignment of icons, rounded avatars, and full-bleed dividers inside padded containers."
      ]
    },
    {
      "stepTitle": "Audit Rhythm Across Breakpoints",
      "actions": [
        "Overlay 8px baseline/grid guides on key screens to catch off-grid drift and cramped vertical stacking.",
        "Check mobile viewports for horizontal overflow caused by fixed-width elements or asymmetric padding."
      ]
    }
  ],
  "rules": [
    "Proximity Invariant: gap(between_groups) >= 1.5 * gap(within_group) to make grouping unambiguous without heavy divider lines.",
    "Touch-Safe Interactive Gap: Minimum 8px gap between adjacent interactive controls to prevent mis-taps.",
    "Border Compensation: When a 1px border is inside a fixed-height control (e.g., 40px button), use padding-block: 7px + 1px border or box-sizing: border-box."
  ],
  "pitfalls": [
    "Using identical 16px spacing everywhere (between label and input, between fields, and between sections), destroying visual grouping.",
    "Adding margin-bottom to reusable components instead of letting parent Flex/Grid gap control layout spacing.",
    "Letting 12-column desktop grids collapse awkwardly on 768px-1024px tablets with persistent sidebars."
  ],
  "checklist": [
    "8pt spacing scale token table with usage guidance for micro, component, and layout tiers.",
    "Responsive grid specification (columns, gutters, outer margins, max-width) for all breakpoints.",
    "Card and form spacing anatomy diagrams showing inner vs. outer proximity ratios.",
    "Layout audit confirming zero horizontal scrollbars and consistent 4px/8px alignment."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
