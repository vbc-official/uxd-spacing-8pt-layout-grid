import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
