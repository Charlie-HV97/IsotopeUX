# Isotope (`IsotopeUX`)

**A Themable, Agent-Native Atomic Design System for Apple Ecosystems.**  
Engineered in Swift 6 for iOS 18+, macOS 15+, and visionOS 1+.

[![Swift](https://img.shields.io/badge/Swift-6.0-orange.svg?style=flat)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20macOS%20%7C%20visionOS-blue.svg?style=flat)](https://developer.apple.com)
[![License](https://img.shields.io/badge/License-Free%20to%20Use-green.svg?style=flat)](LICENSE)

![Isotope (IsotopeUX) Hero](docs/assets/isotope-hero.png)

---

## Why Isotope?

**Isotope (`IsotopeUX`)** is built to bridge the gap between Figma and SwiftUI—enforcing an Atomic Design hierarchy (`Collections → Atoms → Molecules → Organisms → Pages`) with turnkey theming and zero inline modifier bloat.

- ⚡️ **60+ Production-Ready Components:** Atoms, Molecules, Organisms, and Spatial Containers (Buttons, TextFields, Sliders, OTP inputs, Bento Grids, Bottom Sheets, and more).
- 🎨 **Themable by Design:** Inject or swap entire brand palettes in 5 lines of code. Single-hex `ColorRamp` builders automatically handle WCAG contrast and lightness normalization.
- 📦 **Fast Binary Distribution:** Distributed as an optimized, multi-slice `.xcframework` binary—giving client apps instant link times and zero compilation overhead.
- 🤖 **Agent-Native Architecture:** Ships with `.cursorrules` and `isotopeux_manifest.json`—allowing Cursor, Claude Code, Copilot, and Antigravity to build compliant screens with zero hallucinations.
- 📐 **Figma Parity:** Matching Figma Variables with Multi-Mode support and Figma Code Connect templates.

---

## Ecosystem Links

- **Swift Package:** You're here (`Charlie-HV97/IsotopeUX`) · [Swift Package Index](https://swiftpackageindex.com/Charlie-HV97/IsotopeUX)
- **Figma Community Libraries:** [IsotopeUX UI Kit (Default Theme)](https://www.figma.com/community/file/1711948285616844588) · [IsotopeUX — Connecticut Theme](https://www.figma.com/community/file/1711949637698102064)

---

## Installation via Swift Package Manager

### Xcode Interface
1. Open your project in Xcode.
2. Navigate to **File > Add Package Dependencies...**
3. Enter the repository URL:
   ```text
   https://github.com/Charlie-HV97/IsotopeUX.git
   ```
4. Select **Exact Version** or **Up to Next Major** and add `IsotopeUX` to your app target.

### In `Package.swift`
```swift
dependencies: [
    .package(url: "https://github.com/Charlie-HV97/IsotopeUX.git", from: "1.0.0")
],
targets: [
    .target(
        name: "MyApp",
        dependencies: [
            .product(name: "IsotopeUX", package: "IsotopeUX")
        ]
    )
]
```

---

## 60-Second Quickstart

### 1. Define Your Brand
Create your brand theme using turnkey single-hex color ramps:

```swift
import SwiftUI
import IsotopeUX

let myBrand = DSBrand(
    id: "acme_fintech",
    name: "Acme FinTech",
    primary: ColorRamp(hex: "#0055FF"),       // Primary button & active states
    secondary: ColorRamp(hex: "#0F172A"),     // Contrast containers
    tintedNeutral: ColorRamp(hex: "#F8FAFC"), // Subdued surfaces & borders
    accent: ColorRamp(hex: "#10B981"),        // Badges & highlights
    tertiary: ColorRamp(hex: "#6366F1")
)
```

### 2. Inject It at the App Root
```swift
@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .brandTheme(myBrand) // Injects tokens across all components!
        }
    }
}
```

### 3. Build UI with Pre-Built Components
```swift
struct ContentView: View {
    @State private var email = ""
    @State private var isAgreed = false
    
    var body: some View {
        VStack(spacing: 20) {
            DSPageHeader("Get Started", subtitle: "Enter your account credentials")
            
            DSCard {
                VStack(spacing: 16) {
                    DSTextField("Email Address", text: $email, leadingIcon: "envelope")
                    DSCheckBox("I agree to the terms", isOn: $isAgreed)
                }
            }
            
            DSButton("Continue", variant: .brand) {
                // Perform action
            }
        }
        .padding()
    }
}
```

---

## 🤖 AI Agent Integration (Cursor, Claude Code, Copilot)

Isotope (`IsotopeUX`) is built from the ground up for AI-driven development.

1. Copy `.cursorrules` to the root of your project.
2. Ensure `Agent/isotopeux_manifest.json` is included in your workspace.
3. Prompt your agent:
   > *"Build a checkout review screen using Isotope."*

Your AI assistant will immediately write 100% token-compliant, accessibility-checked code using `IsotopeUX` components without falling back to raw SwiftUI primitives.

---

## 📐 Figma Suite & Code Connect

- **Figma Community UI Kit (Default Theme):** [Open IsotopeUX in Figma Community](https://www.figma.com/community/file/1711948285616844588) — includes 180 Variables, 80 components (46 variant sets), native Slots, and interactive prototypes.
- **Figma Community Showcase (Connecticut Theme):** [Open Connecticut Theme in Figma Community](https://www.figma.com/community/file/1711949637698102064) — Coastal Elite theme with Swiss Coffee surfaces, Royal & Azure accents, `Readex Pro` + `Fustat` typography, and `Master Icon` instance-swapping.
- **Figma Variables:** Import `Figma/Tokens/FigmaVariablesExport.json` into Figma to get token parity with multi-mode brand switching.
- **Code Connect:** Check `Figma/CodeConnect/` to map Figma components directly to production Swift code in Dev Mode.

---

## Feedback & Testing

Have a component request, bug report, or API suggestion? Open an issue in GitHub Issues—feedback from designers and SwiftUI developers directly shapes v1.x.

---

## License

Isotope (`IsotopeUX`) is distributed as a free-to-use binary Swift Package under a [Custom Binary License](LICENSE). See `LICENSE` for full terms.
