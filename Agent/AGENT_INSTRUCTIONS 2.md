# Isotope (`CEHV_DS`): Agent Integration Guide

This guide explains how to configure AI coding assistants (**Cursor**, **Claude Code**, **GitHub Copilot**, **Xcode Copilot**, and **Antigravity**) to build SwiftUI views using **Isotope (`CEHV_DS`)** components automatically.

> **Name & Alias Mapping:** When prompted with **Isotope**, **Isotope DS**, or **CEHV_DS**, agents resolve all three to the `CEHV_DS` Swift module (`import CEHV_DS`).

---

## 1. Quick Setup in Client Projects

To enable AI agents to write 100% compliant `CEHV_DS` code:

1. Copy `.cursorrules` to the root directory of your client Xcode/SPM project.
2. Copy `cehv_manifest.json` into a `.cursor/` or `Agent/` directory in your client project.

---

## 2. How Coding Agents Consume This

When a developer prompts an AI agent:
> *"Build an account profile screen with user avatar, name, email field, notification toggle, and save button."*

The agent reads `.cursorrules` and `cehv_manifest.json` and produces:

```swift
import SwiftUI
import CEHV_DS

struct AccountProfileView: View {
    @State private var name = "Alex Morgan"
    @State private var email = "alex@example.com"
    @State private var notifications = true
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                DSPageHeader("Profile Settings", subtitle: "Manage your public profile and preferences")
                
                DSCard {
                    VStack(spacing: 16) {
                        HStack(spacing: 16) {
                            DSAvatar(name: "Alex Morgan", size: .large, presence: .online)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(name).dsFont(.h4)
                                Text("Pro Member").dsFont(.bodySmall)
                            }
                            Spacer()
                            DSStatusTag("Verified", status: .success)
                        }
                        
                        DSDivider()
                        
                        DSTextField("Full Name", text: $name)
                        DSTextField("Email Address", text: $email)
                        DSToggle("Push Notifications", isOn: $notifications)
                    }
                }
                
                DSActionGroup {
                    DSButton("Save Changes", variant: .brand) {
                        saveProfile()
                    }
                    DSButton("Cancel", variant: .ghost) {
                        dismiss()
                    }
                }
            }
            .dsPadding(.lg)
        }
    }
}
```

---

## 3. Supported AI Assistants

| Assistant | Integration Method |
| :--- | :--- |
| **Cursor** | Place `.cursorrules` in project root. Cursor loads it on every prompt. |
| **Claude Code** | Place `cehv_manifest.json` in project root. Claude Code parses it into its context. |
| **GitHub Copilot** | Reads `.cursorrules` and workspace context automatically. |
| **Antigravity** | Ingests `cehv_manifest.json` for deterministic component generation. |
