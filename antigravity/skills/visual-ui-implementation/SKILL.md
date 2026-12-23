---
name: visual-ui-implementation
description: >-
  Implement high-fidelity Web and React Native interfaces from screenshots, generated designs,
  mockups, and visual references while preserving existing functionality, architecture, styling
  conventions, components, and responsive behavior. Use when implementing or restyling UI from images,
  converting mockups or screenshots to code, or doing pixel-perfect visual implementations.
---

# Visual UI Implementation Skill

This skill governs the end-to-end transformation of visual references (screenshots, Figma exports, mockups, generated UI designs) into production-ready, high-fidelity Web and React Native code.

---

## 1. Fundamental Rule & Priority Hierarchy

> **The image represents visual intent. The existing codebase represents functional intent. The final implementation must honor both.**

Never destroy, replace, or drop functional logic simply because it is not depicted in a static visual reference.

### Source Priority (in case of contradiction)
1. **Explicit user instructions** (e.g., specific overrides or requirements).
2. **Existing functional behavior & logic** (APIs, state management, validations, routing).
3. **Reference image(s)** (visual structure, layout, typography, palette, hierarchy).
4. **Existing Design System / Tokens** (colors, typography scales, spacing units, theme variables).
5. **Project architectural conventions** (folder structure, component design patterns).
6. **Agent visual inference** (extrapolating unrendered responsive states or edge cases).

---

## 2. Operating Modes

The skill operates in two distinct modes depending on user intent:

### A. `adaptive` Mode (Default)
- **Goal**: High visual fidelity adapted seamlessly to the existing architecture, component library, style system, and design tokens.
- **Principles**:
  - Reuse existing components (`<Button>`, `<Card>`, `<Input>`, etc.) rather than creating duplicates.
  - Follow the project's styling approach (Tailwind, CSS Modules, Styled Components, NativeWind, or `StyleSheet.create`).
  - Zero unnecessary dependencies.
  - Preserve all existing logic, hooks, routing, and data flow.

### B. `faithful` Mode (Pixel-Exact Fidelity)
- **Triggered by**: Phrases like `"pixel perfect"`, `"hazlo exactamente como la imagen"`, `"máxima fidelidad"`, `"usa faithful mode"`, `"quiero que quede idéntico"`.
- **Goal**: Maximum possible visual fidelity matching the reference image.
- **Principles**:
  - Match exact geometry, line heights, letter-spacing, shadows, borders, radiuses, and color values.
  - Still preserves architecture and functional logic without breaking existing code or introducing messy hacks.
  - Ensures responsive adaptation across screen sizes beyond the fixed reference resolution.

---

## 3. Mandatory Implementation Workflow

Execute this 6-phase workflow for every visual implementation task:

```
[Phase 1: Project & Tech Inspection]
                ↓
[Phase 2: Visual & Image Decomposition]
                ↓
[Phase 3: Component & Asset Discovery]
                ↓
[Phase 4: Architecture & Implementation (Web / RN)]
                ↓
[Phase 5: Visual & Responsive Refinement]
                ↓
[Phase 6: Final Verification Checklist]
```

---

### Phase 1: Project & Tech Inspection (Do Not Assume Stacks)

Before writing or editing code, thoroughly inspect the repository:
1. **Framework & Runtime**: React, Next.js (App/Pages router), Vite, Remix, React Native CLI, Expo, vanilla HTML/JS.
2. **Styling Paradigm**: Tailwind CSS, CSS Modules, SCSS, Styled Components, Emotion, MUI, shadcn/ui, NativeWind, `StyleSheet.create`.
3. **Design Tokens & Theme**: `tailwind.config.*`, CSS custom properties (`:root`), theme objects (`theme.ts`), typography & color constants.
4. **Existing Navigation & Layouts**: Next.js layouts, React Router, Expo Router, React Navigation.
5. **Existing Components & Icons**: Icon sets (Lucide, Heroicons, Material Icons, RN Vector Icons), UI component directories (`components/ui`, `src/components`).
6. **Mobile Specifics (React Native)**: SafeArea context, StatusBar configuration, platform-specific files (`.ios.tsx`, `.android.tsx`).

> [!IMPORTANT]
> **No Tech Imposition**: Never introduce Tailwind, NativeWind, Bootstrap, styled-components, or heavy UI libraries into a project that does not already use them.

---

### Phase 2: Visual & Image Decomposition

Deconstruct the visual reference before writing code:

1. **Layout & Grid Structure**:
   - Headers, navigation bars, sidebars, hero sections, card grids, list views, modal dialogs, footers, and whitespace balance.
2. **Micro-Visual Attributes**:
   - Element dimensions, margins, padding, flex/grid gaps, alignments, distribution.
   - Border radiuses, border widths, box shadows / elevation, background colors, gradients, backdrop blurs, opacity layers.
   - Typography: Font family, font sizes, font weights, line heights, letter spacing, text color hierarchy (primary, secondary, muted).
3. **Mobile & Viewport Details**:
   - Safe areas (notch, dynamic island, home indicator), status bar contrast, bottom navigation bar, keyboard avoidance.
4. **Observation vs. Inference**:
   - **Visible**: Concrete elements clearly visible in the reference.
   - **Inferred**: Responsive behavior, hover states, active transitions, loading/empty states not captured in static imagery. Follow existing project design tokens and patterns to resolve inferences without blocking implementation.

For in-depth analysis guidelines, see [references/visual-analysis-checklist.md](./references/visual-analysis-checklist.md).

---

### Phase 3: Component & Asset Discovery

1. **Reuse First**: Check if a button, input, badge, modal, card, or header already exists in the project before creating a new one.
2. **Asset Matching**: Look for project SVGs, logos, background illustrations, and brand assets in `public/`, `assets/`, or `src/assets/`.
3. **No Emoji Substitutes**: Never replace UI icons or brand logos with emojis unless the original design explicitly uses them.
4. **Icon Family Consistency**: Use the project's installed icon library (Lucide, Heroicons, Material Icons, etc.) and select the visually closest glyph.

---

### Phase 4: Implementation Rules (Preserve Logic & Clean Architecture)

#### 1. Logic Preservation (Critical)
- Separate **presentation** from **business logic**.
- Preserve all existing:
  - API calls, React Query / SWR hooks, Axios / fetch handlers.
  - State stores (Redux, Zustand, Recoil, Context, useState).
  - Form state, validation schemas (Zod, Yup), change handlers.
  - Navigation handlers, auth guards, permission checks, WebSocket subscriptions.
- If restyling an existing screen, wrap or re-style the existing handlers and state bindings rather than re-creating them from scratch.

#### 2. Component Architecture
- Decompose complex screens into maintainable sub-components (e.g., `ScreenHeader`, `StatCard`, `TransactionList`, `ProfileSection`).
- Avoid monolithic 1000-line single-file components.
- Do not over-abstract trivial 2-line wrappers. Follow project conventions.

#### 3. Web Implementation Rules
- **Fluid & Responsive**: Use flexbox, CSS grid, `max-width`, `minmax()`, `clamp()`, and container queries.
- **No Fragile Absolute Layouts**: Avoid hardcoded pixel widths/heights and `position: absolute` hacks used solely to match a specific screenshot resolution.
- **Accessibility**: Semantic HTML (`<header>`, `<main>`, `<nav>`, `<button>`, `<section>`), proper labels, visible focus rings, valid color contrast.
- For platform-specific patterns, see [references/web-guidelines.md](./references/web-guidelines.md).

#### 4. React Native Implementation Rules
- **Responsive Layout**: Use flexbox layouts that scale across small phones, large phones, and tablets.
- **Avoid Window Hardcoding**: Do not hardcode dimensions via `Dimensions.get("window")` when flexbox or percentage widths suffice.
- **Platform Integrations**: Use `SafeAreaView` / `react-native-safe-area-context`, `KeyboardAvoidingView`, `ScrollView` / `FlatList` with `contentContainerStyle`.
- **Accessibility**: `accessibilityLabel`, `accessibilityRole`, minimum 44x44 pt touch targets.
- For platform-specific patterns, see [references/react-native-guidelines.md](./references/react-native-guidelines.md).

---

### Phase 5: Multi-Image & Multi-State Handling

When multiple reference images are provided:
- **Determine Relationship**: Check if they represent multiple screens in a user flow, responsive breakpoints (Desktop vs. Mobile), or UI states (Default vs. Active vs. Error vs. Loading).
- **Extract Unified Design Language**: Deduce common spacing scale, typography hierarchy, card styling, and component variants from the image set.
- **Preserve Comprehensive UI States**: Even if an image only shows the happy path, preserve existing loading skeletons, empty state illustrations, error alerts, and disabled states in code.

---

### Phase 6: Mandatory Verification Checklist

Before concluding any visual implementation, perform the three-tier check:

#### 1. Visual Verification
- [ ] Overall layout, hierarchy, and structural alignment match the reference.
- [ ] Margins, padding, gaps, and whitespace proportions match.
- [ ] Typography (font size, weight, line-height, hierarchy, color) matches.
- [ ] Border radiuses, borders, shadows/elevation, and backgrounds match.
- [ ] Color values match design tokens / reference colors.
- [ ] Responsive behavior works across mobile, tablet, and desktop viewports.

#### 2. Functional Verification
- [ ] All existing button clicks, navigation events, and modal toggles work.
- [ ] Form inputs, validations, submissions, and error messages are intact.
- [ ] API integrations, hooks, and global state bindings remain unbroken.
- [ ] Edge states (loading, empty, error, disabled) are preserved.

#### 3. Technical & Code Quality
- [ ] TypeScript compiles cleanly without introducing new errors or loose `any` casts.
- [ ] Project linting rules and formatting guidelines are respected.
- [ ] No dead code, debug logs, or orphaned imports left behind.
- [ ] Minimal necessary file modifications (no unrequested global refactoring).

---

## 4. Anti-Patterns & Prohibitions (Never Do)

- ❌ **Never** rewrite a working functional screen from scratch when asked to update its visual design.
- ❌ **Never** drop backend/API logic because it is absent from a visual screenshot.
- ❌ **Never** install a new CSS framework (e.g., Tailwind, Bootstrap, Emotion) if the project already has an established styling system.
- ❌ **Never** use absolute positioning to emulate a fixed-size raster screenshot at the expense of responsive layout.
- ❌ **Never** replace icons or logos with emojis.
- ❌ **Never** invent synthetic placeholder images when local project assets already exist.
- ❌ **Never** claim an implementation is "pixel perfect" without inspecting spacing, alignment, radiuses, and fonts against the reference.
