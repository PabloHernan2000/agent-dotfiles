# Visual Analysis & Decomposition Checklist

Use this reference to systematically deconstruct design screenshots, mockups, or exported Figma assets before writing code.

---

## 1. Macro-Layout Decomposition

- [ ] **Viewport & Orientation**: Is the reference mobile portrait, mobile landscape, tablet, or desktop?
- [ ] **Structural Scaffold**:
  - Top Navigation / App Header (sticky, transparent, solid, elevation).
  - Main Canvas: Single-column feed, two-column split (e.g., content + sidebar), or multi-card grid.
  - Bottom Navigation / Tab Bar / Action Bar / Footer.
- [ ] **Whitespace & Density**: Compact (dense data dashboard) vs. Airy (consumer landing page / onboarding).

---

## 2. Micro-Visual Attribute Extraction

### Geometry & Spacing
- [ ] **Outer Container Padding**: Horizontal edge spacing (typically 16px/24px on mobile, 32px/64px on desktop).
- [ ] **Stack & Grid Gaps**: Vertical rhythm between sections (e.g., 24px/32px) and intra-card item gaps (e.g., 8px/12px/16px).
- [ ] **Corner Radiuses**: Sharp (`rounded-none`), subtle (`rounded-md` / 6–8px), prominent (`rounded-2xl` / 16–24px), or pill (`rounded-full` / 9999px).
- [ ] **Borders & Dividers**: Sub-pixel borders (1px solid), divider lines, subtle card outlines with low opacity (e.g., `rgba(0,0,0,0.08)` or `border-slate-200`).

### Color & Depth
- [ ] **Backgrounds**: Flat hex color, linear/radial gradient, glassmorphic blur with backdrop filter (`backdrop-blur-md`).
- [ ] **Shadows & Elevation**: Ambient shadow blur, drop shadow offset (x, y), elevation level on Android.
- [ ] **Color Palette**:
  - Primary brand color (CTA buttons, active highlights).
  - Surface & Card backgrounds.
  - Text colors: High emphasis (titles), medium emphasis (body/descriptions), low emphasis (captions/placeholders).

### Typography
- [ ] **Scale & Hierarchy**: Display title, H1, H2, body, caption, overline/badge.
- [ ] **Weight**: Regular (400), Medium (500), SemiBold (600), Bold (700).
- [ ] **Line Height & Letter Spacing**: Tight tracking on large display headings, relaxed line height on multi-line body paragraphs.

---

## 3. Observations vs. Inferences Resolution

| Category | Typical Status | Resolution Strategy |
| :--- | :--- | :--- |
| **Visible Layout** | Observed | Implement directly matching visual alignment and proportions. |
| **Visible Colors/Fonts** | Observed | Match against existing design tokens first; fall back to exact hex/weight. |
| **Hover/Active States** | Inferred | Apply standard interactive feedback (opacity 0.8, scale 0.98, or subtle background tint). |
| **Responsive Breakpoints** | Inferred | Expand mobile cards to multi-column grid on desktop; collapse sidebar into mobile drawer or hamburger. |
| **Loading & Error States** | Inferred | Retain existing skeleton loaders, spinner indicators, and toast error handlers. |
