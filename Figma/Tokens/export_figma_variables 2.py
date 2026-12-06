#!/usr/bin/env python3
"""
CEHV_DS Figma Variables Exporter
Transforms Tokens/Tokens.json into a format optimized for Figma Variables REST API
and the Tokens Studio for Figma plugin.
"""

import json
import os
import sys

def main():
    root_dir = os.path.abspath(os.path.join(os.path.dirname(__file__), "../.."))
    tokens_path = os.path.join(root_dir, "Tokens", "Tokens.json")
    output_path = os.path.join(root_dir, "Figma", "Tokens", "FigmaVariablesExport.json")
    
    if not os.path.exists(tokens_path):
        print(f"Error: Could not find {tokens_path}")
        sys.exit(1)
        
    with open(tokens_path, "r", encoding="utf-8") as f:
        tokens_data = json.load(f)
        
    figma_payload = {
        "name": "CEHV_DS Variables",
        "version": tokens_data.get("meta", {}).get("version", "1.0.0"),
        "collections": [
            {
                "name": "Primitives",
                "modes": ["Value"],
                "variables": []
            },
            {
                "name": "Semantics",
                "modes": ["Default", "FinTech", "Botanical"],
                "variables": []
            }
        ]
    }
    
    # 1. Populate Primitives
    primitives = tokens_data.get("primitives", {})
    colors = primitives.get("colors", {})
    for color_name, hex_val in colors.items():
        figma_payload["collections"][0]["variables"].append({
            "name": f"Colors/{color_name}",
            "type": "COLOR",
            "value": hex_val
        })
        
    spacing = primitives.get("spacing", {})
    for space_name, val in spacing.items():
        if isinstance(val, (int, float)):
            figma_payload["collections"][0]["variables"].append({
                "name": f"Spacing/{space_name}",
                "type": "FLOAT",
                "value": val
            })
            
    radii = primitives.get("radius", {})
    for r_name, val in radii.items():
        if isinstance(val, (int, float)):
            figma_payload["collections"][0]["variables"].append({
                "name": f"Radius/{r_name}",
                "type": "FLOAT",
                "value": val
            })
            
    with open(output_path, "w", encoding="utf-8") as out:
        json.dump(figma_payload, out, indent=2)
        
    print(f"✅ Successfully exported Figma Variables to: {output_path}")

if __name__ == "__main__":
    main()
