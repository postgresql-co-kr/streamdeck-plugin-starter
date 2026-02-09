#!/bin/bash

# Stream Deck Plugin Setup Script
# This script helps you configure your plugin with custom names and identifiers.
#
# Usage: ./setup-plugin.sh
#
# What gets changed:
# - manifest.json: UUID, Name, Author, Description, Category, Actions UUID, SupportURL
# - packages/my-plugin/package.json: name, description, author, scripts paths
# - Root package.json: homepage, bugs, repository URLs, author, scripts
# - packages/shared/package.json: package name
# - rollup.config.mjs: output paths
# - Folder names: sdPlugin folder, plugin folder

set -e

echo "🎮 Stream Deck Plugin Setup"
echo "=========================="
echo ""

# Default values (current template values)
OLD_ORG="example"
OLD_PLUGIN="my-plugin"
OLD_DISPLAY_NAME="My Plugin"
OLD_AUTHOR="Your Name"
OLD_DESCRIPTION="A Stream Deck plugin starter template."
OLD_UUID="com.example.my-plugin"
OLD_PKG_ORG="my-org"

# Get user input
echo "This script will configure your plugin by updating:"
echo "  - manifest.json (UUID, Name, Author, Description, Actions)"
echo "  - package.json files (package names, scripts, author)"
echo "  - Folder names (sdPlugin folder, plugin folder)"
echo ""

read -p "Organization domain (e.g., elgato, postgresql.co.kr): " NEW_ORG
NEW_ORG=${NEW_ORG:-$OLD_ORG}

read -p "Plugin name (lowercase, hyphenated, e.g., counter, obs-controller): " NEW_PLUGIN
NEW_PLUGIN=${NEW_PLUGIN:-$OLD_PLUGIN}

read -p "Display name (e.g., My Awesome Plugin): " NEW_DISPLAY_NAME
NEW_DISPLAY_NAME=${NEW_DISPLAY_NAME:-$OLD_DISPLAY_NAME}

read -p "Author name (e.g., John Doe): " NEW_AUTHOR
NEW_AUTHOR=${NEW_AUTHOR:-$OLD_AUTHOR}

read -p "Description: " NEW_DESCRIPTION
NEW_DESCRIPTION=${NEW_DESCRIPTION:-$OLD_DESCRIPTION}

# Construct new values - reverse domain for UUID (like Java package naming)
# e.g., postgresql.co.kr → kr.co.postgresql
REVERSED_ORG=$(echo "$NEW_ORG" | tr '.' '\n' | tac | tr '\n' '.' | sed 's/\.$//')
NEW_UUID="${REVERSED_ORG}.${NEW_PLUGIN}"
NEW_PKG_ORG="${NEW_ORG}"

echo ""
echo "📋 Configuration Summary:"
echo "------------------------"
echo "  UUID:         $NEW_UUID (was: $OLD_UUID)"
echo "  Display Name: $NEW_DISPLAY_NAME"
echo "  Author:       $NEW_AUTHOR"
echo "  Description:  $NEW_DESCRIPTION"
echo "  Package:      @${NEW_PKG_ORG}/${NEW_PLUGIN}"
echo ""
echo "📁 Files to be modified:"
echo "  - manifest.json"
echo "  - packages/my-plugin/package.json"
echo "  - packages/shared/package.json"
echo "  - Root package.json"
echo "  - rollup.config.mjs"
echo "  - Folder: com.example.my-plugin.sdPlugin → ${NEW_UUID}.sdPlugin"
if [ "$NEW_PLUGIN" != "$OLD_PLUGIN" ]; then
    echo "  - Folder: packages/my-plugin → packages/${NEW_PLUGIN}"
fi
echo ""

read -p "Proceed with these settings? (y/N): " CONFIRM
if [[ ! "$CONFIRM" =~ ^[Yy]$ ]]; then
    echo "❌ Setup cancelled."
    exit 1
fi

echo ""
echo "🔧 Applying changes..."

# Get the script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# 1. Update manifest.json
MANIFEST_PATH="packages/my-plugin/${OLD_UUID}.sdPlugin/manifest.json"
if [ -f "$MANIFEST_PATH" ]; then
    echo "  ✓ Updating manifest.json"
    
    # Use sed for replacements (macOS compatible)
    sed -i '' "s|\"UUID\": \"${OLD_UUID}\"|\"UUID\": \"${NEW_UUID}\"|g" "$MANIFEST_PATH"
    sed -i '' "s|\"Name\": \"${OLD_DISPLAY_NAME}\"|\"Name\": \"${NEW_DISPLAY_NAME}\"|g" "$MANIFEST_PATH"
    sed -i '' "s|\"Author\": \"${OLD_AUTHOR}\"|\"Author\": \"${NEW_AUTHOR}\"|g" "$MANIFEST_PATH"
    sed -i '' "s|\"Description\": \"${OLD_DESCRIPTION}\"|\"Description\": \"${NEW_DESCRIPTION}\"|g" "$MANIFEST_PATH"
    sed -i '' "s|\"Category\": \"${OLD_DISPLAY_NAME}\"|\"Category\": \"${NEW_DISPLAY_NAME}\"|g" "$MANIFEST_PATH"
    sed -i '' "s|${OLD_UUID}.counter|${NEW_UUID}.counter|g" "$MANIFEST_PATH"
    sed -i '' "s|your-org/streamdeck-plugin-starter|${NEW_ORG}/streamdeck-${NEW_PLUGIN}|g" "$MANIFEST_PATH"
fi

# 2. Update plugin package.json
PLUGIN_PKG_PATH="packages/my-plugin/package.json"
if [ -f "$PLUGIN_PKG_PATH" ]; then
    echo "  ✓ Updating packages/my-plugin/package.json"
    
    sed -i '' "s|@${OLD_PKG_ORG}/my-plugin|@${NEW_PKG_ORG}/${NEW_PLUGIN}|g" "$PLUGIN_PKG_PATH"
    sed -i '' "s|\"author\": \"${OLD_AUTHOR}\"|\"author\": \"${NEW_AUTHOR}\"|g" "$PLUGIN_PKG_PATH"
    sed -i '' "s|My Stream Deck Plugin|${NEW_DISPLAY_NAME}|g" "$PLUGIN_PKG_PATH"
    sed -i '' "s|${OLD_UUID}|${NEW_UUID}|g" "$PLUGIN_PKG_PATH"
    sed -i '' "s|@${OLD_PKG_ORG}/shared|@${NEW_PKG_ORG}/shared|g" "$PLUGIN_PKG_PATH"
fi

# 3. Update root package.json
ROOT_PKG_PATH="package.json"
if [ -f "$ROOT_PKG_PATH" ]; then
    echo "  ✓ Updating root package.json"
    
    sed -i '' "s|\"author\": \"${OLD_AUTHOR}\"|\"author\": \"${NEW_AUTHOR}\"|g" "$ROOT_PKG_PATH"
    sed -i '' "s|your-org/streamdeck-plugin-starter|${NEW_ORG}/streamdeck-${NEW_PLUGIN}|g" "$ROOT_PKG_PATH"
    sed -i '' "s|@${OLD_PKG_ORG}/my-plugin|@${NEW_PKG_ORG}/${NEW_PLUGIN}|g" "$ROOT_PKG_PATH"
fi

# 4. Update shared package.json
SHARED_PKG_PATH="packages/shared/package.json"
if [ -f "$SHARED_PKG_PATH" ]; then
    echo "  ✓ Updating packages/shared/package.json"
    
    sed -i '' "s|@${OLD_PKG_ORG}/shared|@${NEW_PKG_ORG}/shared|g" "$SHARED_PKG_PATH"
fi

# 5. Update rollup.config.mjs
ROLLUP_PATH="packages/my-plugin/rollup.config.mjs"
if [ -f "$ROLLUP_PATH" ]; then
    echo "  ✓ Updating rollup.config.mjs"
    
    sed -i '' "s|${OLD_UUID}|${NEW_UUID}|g" "$ROLLUP_PATH"
fi

# 6. Rename sdPlugin folder
OLD_SDPLUGIN_PATH="packages/my-plugin/${OLD_UUID}.sdPlugin"
NEW_SDPLUGIN_PATH="packages/my-plugin/${NEW_UUID}.sdPlugin"

if [ -d "$OLD_SDPLUGIN_PATH" ] && [ "$OLD_SDPLUGIN_PATH" != "$NEW_SDPLUGIN_PATH" ]; then
    echo "  ✓ Renaming sdPlugin folder"
    mv "$OLD_SDPLUGIN_PATH" "$NEW_SDPLUGIN_PATH"
fi

# 7. Optionally rename plugin folder
if [ "$NEW_PLUGIN" != "$OLD_PLUGIN" ]; then
    OLD_PLUGIN_FOLDER="packages/my-plugin"
    NEW_PLUGIN_FOLDER="packages/${NEW_PLUGIN}"
    
    if [ -d "$OLD_PLUGIN_FOLDER" ] && [ ! -d "$NEW_PLUGIN_FOLDER" ]; then
        echo "  ✓ Renaming plugin folder to ${NEW_PLUGIN}"
        mv "$OLD_PLUGIN_FOLDER" "$NEW_PLUGIN_FOLDER"
        
        # Update root package.json paths
        sed -i '' "s|packages/my-plugin|packages/${NEW_PLUGIN}|g" "$ROOT_PKG_PATH"
    fi
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "📝 Next steps:"
echo "  1. Run 'pnpm install' to update dependencies"
echo "  2. Run 'pnpm build' to build your plugin"
echo "  3. Run 'pnpm verify' to test in Stream Deck"
echo ""
echo "Happy coding! 🚀"
