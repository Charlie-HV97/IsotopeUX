# IsotopeUX Figma Component Suite & Variables Guide

This directory houses the official **Figma Design Suite Architecture** for IsotopeUX.
It enables product designers, design technologists, and agencies to design using the exact same token hierarchy, variants, and component behaviors as the SwiftUI framework.

---

## 1. Core Architecture: Figma Variables with Modes

IsotopeUX achieves true white-label parity in Figma through **Figma Variables** structured into three collections:

```mermaid
flowchart TD
    subgraph Primitives["1. Primitives Collection"]
        P1["Color Ramps (050 ... 950)\nAzure, Royal, Moss, Forest, etc."]
        P2["Spacing Scale (p000 ... p950)\n8pt baseline"]
        P3["Radii Scale (r0 ... r32, pill)\n4pt increments"]
    end

    subgraph Semantics["2. Semantics Collection (Multi-Mode)"]
        S1["Surfaces: surfaceCanvas, surfaceCard, surfaceElevated"]
        S2["Actions: buttonPrimaryBackground, buttonBrandBackground"]
        S3["Text: textPrimary, textSecondary, textOnAccent"]
    end

    subgraph Modes["3. Variable Modes (The White-Label Magic)"]
        M1["Mode 1: Default (Zinc Baseline)"]
        M2["Mode 2: FinTech (Azure / Royal)"]
        M3["Mode 3: Botanical (Sage / Terracotta)"]
        M4["Mode 4: Client Brand (Injected Ramps)"]
    end

    Primitives --> Semantics
    Semantics --> Modes
```

### The Multi-Mode Experience
In Figma, when a designer selects any frame, card, or full screen and changes the **Layer Mode** dropdown:
* Every surface color, border, text ink, and button background re-skins instantaneously.
* This operates identically to `.brandTheme(...)` in SwiftUI.

---

## 2. Component Variant Alignment

Figma component properties strictly match the SwiftUI public API:

| Component | Figma Variant Properties | SwiftUI API Equivalents |
| :--- | :--- | :--- |
| **`DSButton`** | `Variant`: `Brand`, `Primary`, `Secondary`, `Ghost`, `Destructive`<br>`Size`: `Small`, `Medium`, `Large`<br>`State`: `Default`, `Hover`, `Pressed`, `Loading`, `Disabled` | `DSButton(variant: .brand, buttonSize: .medium)` |
| **`DSIconButton`** | `Variant`: `Brand`, `Primary`, `Secondary`, `Ghost`, `Destructive`<br>`Size`: `Small`, `Medium`, `Large`<br>`Shape`: `Circle`, `Square` | `DSIconButton("icon", variant: .ghost)` |
| **`DSTextField`** | `State`: `Default`, `Focused`, `Filled`, `Error`, `Disabled`<br>`LeadingIcon`: `True` / `False`<br>`TrailingIcon`: `True` / `False` | `DSTextField(text: $val, leadingIcon: "person")` |
| **`DSCard`** | `Elevation`: `Low`, `Medium`, `High`<br>`Style`: `Elevated`, `Outlined`, `Flat`, `Frosted` | `DSCard().dsCardStyle(.elevated)` |
| **`DSCheckBox`** | `State`: `Unselected`, `Selected`, `Indeterminate`<br>`Disabled`: `True` / `False` | `DSCheckBox("Label", isOn: $isOn)` |
| **`DSStatusTag`** | `Status`: `Success`, `Warning`, `Error`, `Info`, `Neutral`<br>`ShowIcon`: `True` / `False` | `DSStatusTag("Active", status: .success)` |

---

## 3. Figma Code Connect Integration

Figma Code Connect connects your Figma components directly to the SwiftUI binary. When a developer inspects a component in **Figma Dev Mode**, Figma does not display raw CSS or generic SwiftUI—it renders the exact production IsotopeUX call.

Code Connect definition files are stored under `Figma/CodeConnect/`.
To deploy Code Connect mappings:
```bash
npx figma-connect publish
```
