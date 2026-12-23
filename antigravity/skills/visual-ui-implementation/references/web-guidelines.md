# Web Implementation Guidelines

This guide details best practices for implementing high-fidelity Web user interfaces from visual references across modern frontend stacks.

---

## 1. Style Paradigm Adaptation

Always identify and utilize the project's native styling solution:

| Styling Paradigm | Implementation Strategy |
| :--- | :--- |
| **Tailwind CSS** | Use project's existing utility classes and custom config extensions (`tailwind.config.js`). Do not use arbitrary values (`w-[347px]`) unless in `faithful` mode with custom unique dimensions. Prefer standard spacing scale (`gap-4`, `p-6`). |
| **CSS Modules** | Write modular `.module.css` / `.module.scss` files scoped to the component. Use standard naming conventions (`.headerContainer`, `.cardList`). |
| **Styled Components / Emotion** | Co-locate styled primitives with the component or in a dedicated `Component.styles.ts` file depending on repo pattern. |
| **Vanilla CSS / SASS** | Follow existing BEM or flat class naming conventions. Re-use existing global variables defined in `:root`. |
| **UI Component Libraries (MUI, Chakra, AntD, shadcn/ui)** | Leverage theme providers, sx props, or Radix/shadcn component variants instead of rebuilding from scratch. |

---

## 2. Responsive Web Layout Strategy

Visual references often capture a single viewport size (e.g., Desktop 1440px or Mobile 375px). Translate this into a responsive, fluid implementation:

1. **Fluid Containers**:
   - Use `max-width` containers (e.g., `max-w-7xl mx-auto`, `max-width: 1200px; margin: 0 auto;`).
   - Use percentage or fractional grid tracks (`grid-template-columns: repeat(auto-fit, minmax(280px, 1fr))`).
2. **Breakpoints**:
   - Respect project breakpoint tokens (e.g., `sm: 640px`, `md: 768px`, `lg: 1024px`, `xl: 1280px`).
   - For multi-column card layouts, collapse to 1 column on mobile (`< 768px`), 2 columns on tablet (`768px - 1024px`), and 3–4 columns on desktop (`> 1024px`).
3. **Typography Scaling**:
   - Use relative units (`rem`, `em`) or `clamp()` for hero titles (e.g., `font-size: clamp(2rem, 5vw, 3.5rem);`).
4. **Interactive States**:
   - Add hover states for desktop (`:hover`, `hover:bg-...`, `hover:scale-105`), active states (`:active`), and focus rings (`:focus-visible`).

---

## 3. Web Accessibility (a11y)

- Use semantic landmarks: `<header>`, `<nav>`, `<main>`, `<aside>`, `<footer>`, `<section>`, `<article>`.
- Use native interactive elements: `<button>` for clickable actions, `<a>` for navigational links.
- Provide descriptive `aria-label` or `alt` text for images and icon-only buttons.
- Ensure minimum color contrast ratio of 4.5:1 for normal text and 3:1 for large text.
