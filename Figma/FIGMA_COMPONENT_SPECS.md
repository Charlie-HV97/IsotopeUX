# IsotopeUX Figma Component Construction Blueprint

This specification provides the engineering blueprints for constructing the official **IsotopeUX Figma Component Library**.
Every component in Figma must strictly conform to these Auto-Layout, property, and token binding standards.

---

## 1. Global Auto-Layout & Sizing Standards

- **Touch Target Floor:** All interactive controls (Buttons, Toggles, Checkboxes, Segmented Items) must maintain a minimum bounding box of **44 × 44 pt** (Apple HIG). If visual height is 32pt (e.g. `DSButton.small`), an outer Auto-Layout padding or invisible hit-target frame must satisfy 44pt.
- **Rhythm & Spacing:** All Auto-Layout gaps and padding values must be bound to `Primitives/Spacing` (`p050: 4pt`, `p100: 8pt`, `p150: 12pt`, `p200: 16pt`, `p300: 24pt`, `p400: 32pt`).
- **Corner Radii:** Must be bound to `brand.radii.*` variables (`card`, `button`, `input`, `modal`, `badge`).

---

## 2. Component Specifications

### 1. `DSButton` (Atom)
* **Auto-Layout Direction:** Horizontal
* **Alignment:** Center
* **Dimensions:**
  * `Small`: Visual Height 32pt, Min Width 64pt, Padding H: 12pt (`p150`), V: 6pt (`p075`)
  * `Medium`: Visual Height 40pt, Min Width 80pt, Padding H: 16pt (`p200`), V: 10pt (`p125`)
  * `Large`: Visual Height 48pt, Min Width 96pt, Padding H: 20pt (`p250`), V: 14pt (`p175`)
* **Tokens Bound:**
  * Corner Radius: `brand.radii.button`
  * Stroke Width: `brand.strokes.button`
  * Fill: `semantics.buttonPrimaryBackground` (Primary) / `semantics.buttonBrandBackground` (Brand)
  * Text Color: `semantics.buttonPrimaryForeground` / `semantics.buttonBrandForeground`
* **Properties:**
  * `Variant`: `Brand` | `Primary` | `Secondary` | `Ghost` | `Destructive`
  * `Size`: `Small` | `Medium` | `Large`
  * `State`: `Default` | `Hover` | `Pressed` | `Loading` | `Disabled`
  * `LeadingIcon`: Boolean (Instance swap: SF Symbol)
  * `TrailingIcon`: Boolean (Instance swap: SF Symbol)
  * `Label`: Text ("Action Title")

---

### 2. `DSIconButton` (Atom)
* **Auto-Layout:** Fixed Aspect Ratio 1:1
* **Dimensions:**
  * `Small`: 32 × 32 pt (with 44pt hit frame)
  * `Medium`: 40 × 40 pt (with 44pt hit frame)
  * `Large`: 48 × 48 pt
* **Tokens Bound:**
  * Corner Radius: `Primitives/Radius/pill` (Circle) or `brand.radii.button` (Square)
  * Stroke Width: `brand.strokes.button`
* **Properties:**
  * `Variant`: `Brand` | `Primary` | `Secondary` | `Ghost` | `Destructive`
  * `Size`: `Small` | `Medium` | `Large`
  * `Shape`: `Circle` | `Square`

---

### 3. `DSTextField` (Atom)
* **Auto-Layout:** Vertical (with nested Horizontal input frame)
* **Dimensions:** Input Frame Height 44pt, Full Width
* **Tokens Bound:**
  * Corner Radius: `brand.radii.input`
  * Stroke Width: `brand.strokes.input`
  * Background: `semantics.inputBackground`
  * Border: `semantics.inputBorder` (Default) / `semantics.inputBorderFocused` (Active) / `semantics.statusErrorForeground` (Error)
* **Properties:**
  * `State`: `Default` | `Focused` | `Filled` | `Error` | `Disabled`
  * `LeadingIcon`: Boolean
  * `TrailingIcon`: Boolean
  * `Label`: Text
  * `HelperText`: Text

---

### 4. `DSCard` (Molecule / Container)
* **Auto-Layout:** Vertical
* **Padding:** 16pt (`p200`) or 20pt (`p250`)
* **Tokens Bound:**
  * Corner Radius: `brand.radii.card`
  * Stroke Width: `brand.strokes.card`
  * Fill: `semantics.surfaceCard` (Default) / `semantics.surfaceElevated` (Elevated)
  * Elevation / Shadow: Bound to `brand.elevations.low` / `medium` / `high`
* **Properties:**
  * `Elevation`: `Low` | `Medium` | `High`
  * `Style`: `Elevated` | `Outlined` | `Flat` | `Frosted`

---

### 5. `DSStatusTag` (Atom)
* **Auto-Layout:** Horizontal, Hug contents
* **Padding:** H: 8pt (`p100`), V: 4pt (`p050`)
* **Tokens Bound:**
  * Corner Radius: `brand.radii.badge` (Pill: 9999)
  * Success Fill: `theme.statusSuccess.shade100` / Text: `theme.statusSuccess.shade700`
  * Warning Fill: `theme.statusWarning.shade100` / Text: `theme.statusWarning.shade700`
  * Error Fill: `theme.statusError.shade100` / Text: `theme.statusError.shade700`
  * Info Fill: `theme.statusInfo.shade100` / Text: `theme.statusInfo.shade700`
* **Properties:**
  * `Status`: `Success` | `Warning` | `Error` | `Info` | `Neutral`
  * `ShowIcon`: Boolean
  * `Text`: Text
