# Consistent 8pt Spacing Scales, Breakpoints, and Visual Rhythm (Hệ thống khoảng cách 8pt, lưới bố cục và nhịp điệu thị giác nhất quán)

> **Category / Danh mục:** UI/UX & Design Systems | **Repository:** `vbc-official/uxd-spacing-8pt-layout-grid` | **License:** MIT

- **EN:** Defines a disciplined 8pt spatial system, 4pt micro-spacing exceptions, responsive column grids, and proximity rules that create clear grouping and visual rhythm across viewports.
- **VI:** **Hệ thống khoảng cách 8pt, lưới bố cục và nhịp điệu thị giác nhất quán** - Định nghĩa hệ thống không gian 8pt kỷ luật, ngoại lệ vi khoảng cách 4pt, lưới cột responsive và quy tắc tiệm cận nhằm tạo phân nhóm rõ ràng và nhịp điệu thị giác đồng nhất trên mọi kích thước màn hình.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Consistent 8pt Spacing Scales, Breakpoints, and Visual Rhythm** (**Hệ thống khoảng cách 8pt, lưới bố cục và nhịp điệu thị giác nhất quán**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Standardizing inconsistent margins, paddings, and gaps across a multi-screen application.
- Designing responsive 4/8/12-column grids for mobile, tablet, and desktop breakpoints.
- Improving scannability on dense forms, cards, and settings pages using Gestalt proximity principles.

**Sample Prompts (EN / VI):**
- *"Use `uxd-spacing-8pt-layout-grid` to execute Consistent 8pt Spacing Scales, Breakpoints, and Visual Rhythm for my current project."*
- *"Áp dụng skill `uxd-spacing-8pt-layout-grid` (Hệ thống khoảng cách 8pt, lưới bố cục và nhịp điệu thị giác nhất quán) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Consistent 8pt Spacing Scales, Breakpoints, and Visual Rhythm."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Use an 8px base unit (8, 16, 24, 32, 40, 48, 64, 80, 96) for layout rhythm, allowing 4px (and 2px hairline) only for tight intra-component alignment.
- Apply the Law of Proximity: inner element padding must always be smaller than or equal to the outer gap separating sibling groups.
- Prefer CSS Grid/Flexbox gap properties over ad-hoc element margins so spacing belongs to the container, not individual children.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Target Breakpoints** | Device widths supported (e.g., 360px mobile, 768px tablet, 1024px laptop, 1280px/1440px desktop). |
| **Navigation Chrome** | Presence of persistent sidebars, top bars, or collapsible drawers affecting available content width. |
| **Density Profile** | Whether the product is spacious/marketing-oriented or compact/enterprise. |
| **Max Content Width** | Maximum container width (e.g., 1200px, 1280px, or fluid) and outer page gutter rules. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Target Breakpoints": "<Device widths supported (e.g., 360px mobile, 768>",
  "Navigation Chrome": "<Presence of persistent sidebars, top bars, or co>",
  "Density Profile": "<Whether the product is spacious/marketing-orient>",
  "Max Content Width": "<Maximum container width (e.g., 1200px, 1280px, o>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Establish the Spacing Token Scale
  - Define a bounded scale (space-0: 0, space-1: 4px, space-2: 8px, space-3: 12px, space-4: 16px, space-6: 24px, space-8: 32px, space-12: 48px, space-16: 64px).
  - Ban arbitrary odd numbers (e.g., 7px, 13px, 19px) except when compensating for a 1px border in box-sizing.

### Step 2: Configure Responsive Grid & Breakpoint Rules
  - Set up 4 columns (16px margin, 16px gutter) on mobile, 8 columns (24px margin, 24px gutter) on tablet, and 12 columns (32px+ margin, 24px gutter) on desktop.
  - Define container max-widths and fluid behavior above 1440px so lines and grids do not stretch excessively.

### Step 3: Establish Component & Section Proximity Hierarchy
  - Assign tight spacing (4px-8px) between tightly coupled items (label + input, icon + text).
  - Assign medium spacing (16px-24px) within cards/form groups and large spacing (32px-64px) between distinct page sections.

### Step 4: Standardize Container Padding & Optical Alignment
  - Define consistent card padding presets (compact: 12px/16px, default: 20px/24px, spacious: 32px).
  - Verify optical alignment of icons, rounded avatars, and full-bleed dividers inside padded containers.

### Step 5: Audit Rhythm Across Breakpoints
  - Overlay 8px baseline/grid guides on key screens to catch off-grid drift and cramped vertical stacking.
  - Check mobile viewports for horizontal overflow caused by fixed-width elements or asymmetric padding.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Proximity Invariant: gap(between_groups) >= 1.5 * gap(within_group) to make grouping unambiguous without heavy divider lines.
- Touch-Safe Interactive Gap: Minimum 8px gap between adjacent interactive controls to prevent mis-taps.
- Border Compensation: When a 1px border is inside a fixed-height control (e.g., 40px button), use padding-block: 7px + 1px border or box-sizing: border-box.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Using identical 16px spacing everywhere (between label and input, between fields, and between sections), destroying visual grouping.
- [!] Adding margin-bottom to reusable components instead of letting parent Flex/Grid gap control layout spacing.
- [!] Letting 12-column desktop grids collapse awkwardly on 768px-1024px tablets with persistent sidebars.

### Verification Checklist
- [ ] 8pt spacing scale token table with usage guidance for micro, component, and layout tiers.
- [ ] Responsive grid specification (columns, gutters, outer margins, max-width) for all breakpoints.
- [ ] Card and form spacing anatomy diagrams showing inner vs. outer proximity ratios.
- [ ] Layout audit confirming zero horizontal scrollbars and consistent 4px/8px alignment.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/uxd-spacing-8pt-layout-grid.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\uxd-spacing-8pt-layout-grid` (Windows) or `~/.gemini/config/plugins/uxd-spacing-8pt-layout-grid` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/uxd-spacing-8pt-layout-grid/` into `.agents/skills/uxd-spacing-8pt-layout-grid` or `.claude/skills/uxd-spacing-8pt-layout-grid`.

### Repository Layout / Cấu trúc tệp
```text
uxd-spacing-8pt-layout-grid/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/uxd-spacing-8pt-layout-grid/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
