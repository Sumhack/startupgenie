# AI Startup Workspace Platform - Design Guidelines

## Design Approach
**Design System Foundation:** Linear + Notion hybrid approach
- Linear's precision and typography clarity for UI elements
- Notion's content organization and dashboard patterns
- Modern SaaS aesthetic with professional polish optimized for founders

## Typography System

**Font Families:**
- Primary: Inter (via Google Fonts) - UI, forms, navigation
- Secondary: JetBrains Mono - Code snippets, technical content
- Display: Inter with tighter tracking for headlines

**Hierarchy:**
- Hero headline: text-5xl md:text-6xl font-bold tracking-tight
- Section headers: text-3xl md:text-4xl font-semibold
- Card titles: text-xl font-semibold
- Body text: text-base leading-relaxed
- Labels/metadata: text-sm font-medium
- Captions: text-xs text-gray-500

## Layout System

**Spacing Primitives:** Tailwind units of 4, 6, 8, 12, 16, 24
- Component padding: p-6 or p-8
- Section spacing: py-12 md:py-16 lg:py-24
- Card gaps: gap-6 or gap-8
- Grid spacing: space-y-8 or space-y-12

**Container Strategy:**
- Dashboard views: max-w-7xl mx-auto px-6
- Form containers: max-w-3xl mx-auto
- Content blocks: max-w-4xl
- Full-width sections for hero and generated content display

## Core Components

### Navigation Header
Fixed top bar with backdrop blur effect, height h-16, contains:
- Logo and platform name (left)
- Main navigation links (center): Dashboard, History, Pricing
- User profile dropdown with avatar (right)
- Subtle bottom border for depth

### Hero Section (Landing Page)
Height: min-h-screen with centered content
Layout: Two-column on desktop (60/40 split)
- Left: Headline, subheadline, CTA button, trust indicators ("Trusted by 500+ founders")
- Right: Hero image showing dashboard preview or startup success visualization
- Background: Subtle gradient mesh or geometric pattern overlay

### Business Idea Input Form
Prominent card with elevated shadow, max-w-3xl centered
Components:
- Large textarea (min-h-40) with placeholder examples
- Guided prompt chips below ("E-commerce", "SaaS", "Marketplace")
- Optional fields in expandable section: Target audience, Tech preferences, Timeline
- Primary CTA button with icon: "Generate Startup Pack →"
- Character counter and AI suggestion helper text

### Multi-Agent Progress Display
Full-width section appearing after form submission
Layout: Horizontal stepper/timeline showing 5 agents:
1. PRD Architect
2. Code Generator
3. Pitch Strategist
4. Marketing Analyst
5. Content Writer

Each step shows: Icon, agent name, status (queued/processing/complete), progress percentage
Active step has animated gradient border, completed steps show checkmark

### Generated Content Dashboard
Grid layout (grid-cols-1 lg:grid-cols-2 xl:grid-cols-3 gap-8)

**Component Cards** (each startup pack element):
- Card height: min-h-64, elevated shadow with hover lift effect
- Header: Icon, title, completion badge, timestamp
- Preview area: First 3-5 lines of content with fade-out gradient
- Action bar: View full content, Download (PDF/ZIP), Share, Regenerate buttons
- Status indicator: Token count, generation time, version number

Card Types:
- PRD Document: Document icon, structured outline preview
- Code Package: Terminal icon, file tree preview
- Pitch Deck: Presentation icon, slide thumbnails grid
- Marketing Strategy: Chart icon, strategy pillars list
- Launch Content: Megaphone icon, content type tabs

### Content Viewer Modal
Full-screen overlay with sidebar navigation
- Left sidebar (w-64): Table of contents, section navigation
- Main area: Formatted content with syntax highlighting for code, styled markdown for documents
- Top bar: Download, edit, regenerate actions
- Close button with backdrop click to dismiss

### Dashboard Archive/History
Table view with filters and search
Columns: Project name, business idea summary, creation date, status, actions
Hover row highlights, click to expand full details
Pagination at bottom

## Component Library

### Buttons
- Primary: Solid with icon support, px-6 py-3, rounded-lg, font-medium
- Secondary: Outlined variant
- Ghost: Minimal for tertiary actions
- Icon buttons: Square p-2 for compact actions
- Button groups for related actions (Download as PDF/DOCX/TXT)

### Form Elements
- Input fields: h-12, rounded-lg border, focus ring with offset
- Textareas: Consistent border treatment, resize-y enabled
- Select dropdowns: Custom styled with Heroicons chevron
- Checkboxes/Radio: Custom design with smooth transitions
- Helper text below inputs: text-sm, subtle emphasis

### Cards & Containers
- Standard card: rounded-xl, border, shadow-sm, p-6
- Elevated card: shadow-lg with subtle gradient border
- Interactive card: hover:shadow-xl transition, cursor-pointer
- Section containers: bg-gray-50 full-width alternating backgrounds

### Icons
Use Heroicons (via CDN) throughout:
- Navigation: 24px icons
- Card headers: 20px icons
- Buttons: 16px icons
- Status indicators: 12px icons

### Badges & Pills
- Status badges: px-3 py-1, rounded-full, text-xs font-medium
- Category tags: Outlined pills for classifications
- Count indicators: Circular badges for notifications

### Empty States
Centered layout with:
- Large icon (96px)
- Headline explaining state
- Descriptive text
- Primary CTA to resolve state
- Illustration or pattern background

## Images

### Hero Image
Large dashboard mockup or founder working at modern desk
Placement: Right side of hero section (40% width on desktop)
Treatment: Subtle shadow, slight perspective tilt, modern frame

### Feature Section Images
Screenshot previews of each generated component type
Show actual interface examples: PRD layouts, code editors, pitch slide designs
Placement: Alternating left/right in features section

### Social Proof
Founder headshots in testimonial section (circular crops, consistent sizing)
Company logos in trust bar (grayscale with hover color)

## Animations
Minimize to essential interactions only:
- Smooth page transitions (fade-in)
- Button hover states (subtle scale, shadow increase)
- Progress bar animations during generation
- Card hover lift (transform: translateY(-2px))
- Modal slide-in from right
- NO scroll-triggered animations, parallax, or decorative effects

## Accessibility
- Consistent focus indicators across all interactive elements
- Proper heading hierarchy (h1 → h2 → h3)
- ARIA labels for icon-only buttons
- Keyboard navigation support for all interactions
- Form validation with clear error messages
- Color contrast meeting WCAG AA standards