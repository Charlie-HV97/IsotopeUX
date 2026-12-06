import FigmaConnect
import SwiftUI
import IsotopeUX

// MARK: - 1. DSButton Code Connect Mapping
struct DSButton_Doc: FigmaConnect {
    let component = figma.connect(
        DSButton.self,
        "https://figma.com/design/<FIGMA_FILE_KEY>?node-id=<BUTTON_NODE_ID>",
        to: { props in
            DSButton(
                props.string("Label"),
                variant: props.enum("Variant", [
                    "Brand": .brand,
                    "Primary": .primary,
                    "Secondary": .secondary,
                    "Ghost": .ghost,
                    "Destructive": .destructive
                ]),
                buttonSize: props.enum("Size", [
                    "Small": .small,
                    "Medium": .medium,
                    "Large": .large
                ]),
                leadingIcon: props.boolean("LeadingIcon") ? "arrow.right" : nil,
                isDisabled: props.boolean("Disabled")
            ) {
                // Action handler
            }
        }
    )
}

// MARK: - 2. DSTextField Code Connect Mapping
struct DSTextField_Doc: FigmaConnect {
    let component = figma.connect(
        DSTextField.self,
        "https://figma.com/design/<FIGMA_FILE_KEY>?node-id=<TEXTFIELD_NODE_ID>",
        to: { props in
            DSTextField(
                props.string("Placeholder"),
                text: .constant(props.string("Text")),
                labelText: props.string("Label"),
                helperText: props.string("HelperText"),
                leadingIcon: props.boolean("LeadingIcon") ? "magnifyingglass" : nil,
                isDisabled: props.boolean("Disabled")
            )
        }
    )
}

// MARK: - 3. DSCard Code Connect Mapping
struct DSCard_Doc: FigmaConnect {
    let component = figma.connect(
        DSCard.self,
        "https://figma.com/design/<FIGMA_FILE_KEY>?node-id=<CARD_NODE_ID>",
        to: { props in
            DSCard {
                props.children("Content")
            }
        }
    )
}

// MARK: - 4. DSCheckBox Code Connect Mapping
struct DSCheckBox_Doc: FigmaConnect {
    let component = figma.connect(
        DSCheckBox.self,
        "https://figma.com/design/<FIGMA_FILE_KEY>?node-id=<CHECKBOX_NODE_ID>",
        to: { props in
            DSCheckBox(
                props.string("Label"),
                isOn: .constant(props.boolean("Selected")),
                isDisabled: props.boolean("Disabled")
            )
        }
    )
}

// MARK: - 5. DSStatusTag Code Connect Mapping
struct DSStatusTag_Doc: FigmaConnect {
    let component = figma.connect(
        DSStatusTag.self,
        "https://figma.com/design/<FIGMA_FILE_KEY>?node-id=<STATUSTAG_NODE_ID>",
        to: { props in
            DSStatusTag(
                props.string("Text"),
                status: props.enum("Status", [
                    "Success": .success,
                    "Warning": .warning,
                    "Error": .error,
                    "Info": .info,
                    "Neutral": .default
                ]),
                showIcon: props.boolean("ShowIcon")
            )
        }
    )
}
