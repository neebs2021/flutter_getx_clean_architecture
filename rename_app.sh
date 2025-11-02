#!/bin/bash

# Flutter App Renaming Utility
# Updates app names and package identifiers across all Flutter platforms

echo "======================================="
echo "    Flutter App Renaming Tool"
echo "======================================="
echo

# Function to display usage information
display_help() {
    echo "Usage: $0 [options]"
    echo ""
    echo "Options:"
    echo "  --display-name \"New App Name\"   Set the new app display name (required)"
    echo "  --bundle-id com.example.newapp   Set the new bundle/package identifier (required)"
    echo "  --help                           Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 --display-name \"My Amazing App\" --bundle-id com.mycompany.amazingapp"
    echo ""
    exit 1
}

# Process command line arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --display-name)
            NEW_APP_NAME="$2"
            shift 2
            ;;
        --bundle-id)
            NEW_PACKAGE_NAME="$2"
            shift 2
            ;;
        --help)
            display_help
            ;;
        *)
            echo "Error: Unknown option: $1"
            display_help
            ;;
    esac
done

# Validate required arguments
if [ -z "$NEW_APP_NAME" ] || [ -z "$NEW_PACKAGE_NAME" ]; then
    echo "Error: Both --display-name and --bundle-id are required"
    display_help
fi

# Validate bundle identifier format (com.example.app)
if ! [[ $NEW_PACKAGE_NAME =~ ^[a-z][a-z0-9_]*(\.[a-z0-9_]+)+[0-9a-z_]$ ]]; then
    echo "Error: Bundle identifier must be in valid format (e.g., com.example.app)"
    exit 1
fi

# Get current project information
PROJECT_ROOT=$(pwd)
PUBSPEC_FILE="$PROJECT_ROOT/pubspec.yaml"

if [ ! -f "$PUBSPEC_FILE" ]; then
    echo "Error: pubspec.yaml not found. Please run this script from the root of your Flutter project."
    exit 1
fi

# Extract current app identifier
CURRENT_APP_ID=$(grep "name:" "$PUBSPEC_FILE" | head -n 1 | awk -F': ' '{print $2}' | tr -d ' ')
echo "Current app identifier: $CURRENT_APP_ID"
echo "New display name: $NEW_APP_NAME"
echo "New bundle identifier: $NEW_PACKAGE_NAME"

# Confirm with user
echo
read -p "Do you want to proceed with renaming? This operation cannot be easily undone. (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Operation canceled."
    exit 0
fi

echo "Starting renaming process..."

# Function to count files in a directory recursively
count_files() {
    find "$1" -type f | wc -l | tr -d ' '
}

# Calculate total number of steps
TOTAL_STEPS=8
CURRENT_STEP=0

# Function to update progress
show_progress() {
    CURRENT_STEP=$((CURRENT_STEP+1))
    echo "[$CURRENT_STEP/$TOTAL_STEPS] $1"
}

# 1. Update Android files
show_progress "Updating Android configuration"

# Android app name in strings.xml
if [ -f "android/app/src/main/res/values/strings.xml" ]; then
    sed -i '' "s/<string name=\"app_name\">.*<\/string>/<string name=\"app_name\">$NEW_APP_NAME<\/string>/g" "android/app/src/main/res/values/strings.xml"
elif [ -d "android/app/src/main/res/values" ]; then
    mkdir -p "android/app/src/main/res/values"
    echo "<?xml version=\"1.0\" encoding=\"utf-8\"?>
<resources>
    <string name=\"app_name\">$NEW_APP_NAME</string>
</resources>" > "android/app/src/main/res/values/strings.xml"
fi

# Android package name in build.gradle or build.gradle.kts
if [ -f "android/app/build.gradle" ]; then
    sed -i '' "s/applicationId \".*\"/applicationId \"$NEW_PACKAGE_NAME\"/g" "android/app/build.gradle"
elif [ -f "android/app/build.gradle.kts" ]; then
    # Handle Kotlin DSL format which uses = instead of space
    sed -i '' "s/applicationId = \".*\"/applicationId = \"$NEW_PACKAGE_NAME\"/g" "android/app/build.gradle.kts"
    sed -i '' "s/namespace = \".*\"/namespace = \"$NEW_PACKAGE_NAME\"/g" "android/app/build.gradle.kts"
fi

# Android manifest
if [ -f "android/app/src/main/AndroidManifest.xml" ]; then
    OLD_PACKAGE_NAME=$(grep "package=" "android/app/src/main/AndroidManifest.xml" | sed 's/.*package="\(.*\)".*/\1/')
    sed -i '' "s/package=\"$OLD_PACKAGE_NAME\"/package=\"$NEW_PACKAGE_NAME\"/g" "android/app/src/main/AndroidManifest.xml"
fi

# Android package directories
if [ -n "$OLD_PACKAGE_NAME" ]; then
    OLD_PACKAGE_PATH=$(echo "$OLD_PACKAGE_NAME" | tr '.' '/')
    NEW_PACKAGE_PATH=$(echo "$NEW_PACKAGE_NAME" | tr '.' '/')
    
    # Only attempt this if the directories exist
    if [ -d "android/app/src/main/kotlin/$OLD_PACKAGE_PATH" ]; then
        mkdir -p "android/app/src/main/kotlin/$NEW_PACKAGE_PATH"
        mv "android/app/src/main/kotlin/$OLD_PACKAGE_PATH"/* "android/app/src/main/kotlin/$NEW_PACKAGE_PATH/"
        
        # Update package name in Kotlin files
        find "android/app/src/main/kotlin/$NEW_PACKAGE_PATH" -name "*.kt" -type f -exec sed -i '' "s/package $OLD_PACKAGE_NAME/package $NEW_PACKAGE_NAME/g" {} \;
        
        # Clean up old directories
        rm -rf "android/app/src/main/kotlin/$OLD_PACKAGE_PATH"
    fi
fi

# 2. Update iOS files
show_progress "Updating iOS configuration"

# iOS app name in Info.plist
if [ -f "ios/Runner/Info.plist" ]; then
    # Use perl for more reliable plist editing
    if command -v perl >/dev/null 2>&1; then
        # Update CFBundleDisplayName
        perl -i -pe 'BEGIN{undef $/;} s/<key>CFBundleDisplayName<\/key>\s*<string>.*?<\/string>/<key>CFBundleDisplayName<\/key>\n\t<string>'$NEW_APP_NAME'<\/string>/sg' "ios/Runner/Info.plist"
        
        # Update CFBundleName if it exists
        perl -i -pe 'BEGIN{undef $/;} s/<key>CFBundleName<\/key>\s*<string>.*?<\/string>/<key>CFBundleName<\/key>\n\t<string>'$NEW_APP_NAME'<\/string>/sg' "ios/Runner/Info.plist"
        
        # Update CFBundleIdentifier
        perl -i -pe 'BEGIN{undef $/;} s/<key>CFBundleIdentifier<\/key>\s*<string>.*?<\/string>/<key>CFBundleIdentifier<\/key>\n\t<string>'$NEW_PACKAGE_NAME'<\/string>/sg' "ios/Runner/Info.plist"
    else
        echo "Warning: perl not found, iOS plist updates may not work correctly"
        # Fallback to basic sed (less reliable)
        sed -i '' 's|<key>CFBundleDisplayName</key>|&\n\t<string>'$NEW_APP_NAME'</string>|' "ios/Runner/Info.plist"
        sed -i '' 's|<key>CFBundleIdentifier</key>|&\n\t<string>'$NEW_PACKAGE_NAME'</string>|' "ios/Runner/Info.plist"
    fi
fi

# Update iOS project file
if [ -f "ios/Runner.xcodeproj/project.pbxproj" ]; then
    sed -i '' "s/PRODUCT_BUNDLE_IDENTIFIER = .*;/PRODUCT_BUNDLE_IDENTIFIER = $NEW_PACKAGE_NAME;/g" "ios/Runner.xcodeproj/project.pbxproj"
fi

# 3. Update macOS files
show_progress "Updating macOS configuration"

if [ -d "macos" ]; then
    # macOS app name in Info.plist
    if [ -f "macos/Runner/Info.plist" ]; then
        if command -v perl >/dev/null 2>&1; then
            # Update CFBundleDisplayName
            perl -i -pe 'BEGIN{undef $/;} s/<key>CFBundleDisplayName<\/key>\s*<string>.*?<\/string>/<key>CFBundleDisplayName<\/key>\n\t<string>'$NEW_APP_NAME'<\/string>/sg' "macos/Runner/Info.plist"
            
            # Update CFBundleName if it exists
            perl -i -pe 'BEGIN{undef $/;} s/<key>CFBundleName<\/key>\s*<string>.*?<\/string>/<key>CFBundleName<\/key>\n\t<string>'$NEW_APP_NAME'<\/string>/sg' "macos/Runner/Info.plist"
            
            # Update CFBundleIdentifier
            perl -i -pe 'BEGIN{undef $/;} s/<key>CFBundleIdentifier<\/key>\s*<string>.*?<\/string>/<key>CFBundleIdentifier<\/key>\n\t<string>'$NEW_PACKAGE_NAME'<\/string>/sg' "macos/Runner/Info.plist"
        else
            echo "Warning: perl not found, macOS plist updates may not work correctly"
        fi
    fi
    
    # Update macOS project file
    if [ -f "macos/Runner.xcodeproj/project.pbxproj" ]; then
        sed -i '' "s/PRODUCT_BUNDLE_IDENTIFIER = .*;/PRODUCT_BUNDLE_IDENTIFIER = $NEW_PACKAGE_NAME;/g" "macos/Runner.xcodeproj/project.pbxproj"
    fi
fi

# 4. Update Windows files
show_progress "Updating Windows configuration"

if [ -d "windows" ]; then
    # Update app name in CMakeLists.txt
    if [ -f "windows/CMakeLists.txt" ]; then
        # For project name (which should use snake_case)
        sed -i '' "s/project(.*)/project($PUBSPEC_APP_NAME LANGUAGES CXX)/g" "windows/CMakeLists.txt"
        
        # For binary name
        sed -i '' "s/set(BINARY_NAME \".*\")/set(BINARY_NAME \"$PUBSPEC_APP_NAME\")/g" "windows/CMakeLists.txt"
    fi
    
    # Update app name in runner.rc
    if [ -f "windows/runner/Runner.rc" ]; then
        sed -i '' "s/VALUE \"FileDescription\", \".*\"/VALUE \"FileDescription\", \"$NEW_APP_NAME\"/g" "windows/runner/Runner.rc"
        sed -i '' "s/VALUE \"ProductName\", \".*\"/VALUE \"ProductName\", \"$NEW_APP_NAME\"/g" "windows/runner/Runner.rc"
    fi
fi

# 5. Update Linux files
show_progress "Updating Linux configuration"

if [ -d "linux" ]; then
    # Update app name and binary name in CMakeLists.txt
    if [ -f "linux/CMakeLists.txt" ]; then
        # For project name
        sed -i '' "s/project(.*)/project($PUBSPEC_APP_NAME LANGUAGES CXX)/g" "linux/CMakeLists.txt"
        
        # For binary name
        sed -i '' "s/set(BINARY_NAME \".*\")/set(BINARY_NAME \"$PUBSPEC_APP_NAME\")/g" "linux/CMakeLists.txt"
        
        # For application ID
        sed -i '' "s/set(APPLICATION_ID \".*\")/set(APPLICATION_ID \"$NEW_PACKAGE_NAME\")/g" "linux/CMakeLists.txt"
    fi
    
    # Update desktop entry
    if [ -f "linux/my_application.cc" ]; then
        sed -i '' "s/g_application_set_application_id (application, \".*\");/g_application_set_application_id (application, \"$NEW_PACKAGE_NAME\");/g" "linux/my_application.cc"
    fi
fi

# 6. Update web files
show_progress "Updating web configuration"

if [ -d "web" ]; then
    # Update title in index.html
    if [ -f "web/index.html" ]; then
        sed -i '' "s/<title>.*<\/title>/<title>$NEW_APP_NAME<\/title>/g" "web/index.html"
    fi
    
    # Update manifest.json
    if [ -f "web/manifest.json" ]; then
        sed -i '' "s/\"name\": \".*\"/\"name\": \"$NEW_APP_NAME\"/g" "web/manifest.json"
        sed -i '' "s/\"short_name\": \".*\"/\"short_name\": \"$NEW_APP_NAME\"/g" "web/manifest.json"
    fi
fi

# 7. Update pubspec.yaml
show_progress "Updating pubspec.yaml"

# Update name in pubspec.yaml - this should be a valid Dart package name
PUBSPEC_APP_NAME=$(echo "$NEW_APP_NAME" | tr '[:upper:]' '[:lower:]' | tr ' ' '_' | tr '-' '_')
sed -i '' "s/^name: .*/name: $PUBSPEC_APP_NAME/g" "$PUBSPEC_FILE"

# Update description in pubspec.yaml
sed -i '' "s/^description: .*/description: \"$NEW_APP_NAME - A Flutter application.\"/g" "$PUBSPEC_FILE"

# 8. Update constants and main files
show_progress "Updating app constants and imports"

# Check if there's an app_constants.dart file
APP_CONSTANTS_FILES=$(find . -path "*/lib/*" -name "*constants*.dart" | grep -i "app")
if [ -n "$APP_CONSTANTS_FILES" ]; then
    for constants_file in $APP_CONSTANTS_FILES; do
        if grep -q "appName" "$constants_file"; then
            sed -i '' "s/static const String appName = '.*'/static const String appName = '$NEW_APP_NAME'/g" "$constants_file"
            sed -i '' "s/static const String appName = \".*\"/static const String appName = \"$NEW_APP_NAME\"/g" "$constants_file"
        fi
    done
fi

# Update imports in dart files
find ./lib -type f -name "*.dart" -exec sed -i '' "s/import 'package:$CURRENT_APP_ID/import 'package:$PUBSPEC_APP_NAME/g" {} \;

# Success message
echo 
echo "✓ App successfully renamed!"
echo "   - Display Name: $NEW_APP_NAME"
echo "   - Bundle ID: $NEW_PACKAGE_NAME"
echo "   - Dart Package Name: $PUBSPEC_APP_NAME"
echo

echo "Next steps:"
echo "1. Run flutter clean"
echo "2. Run flutter pub get"
echo "3. Re-run flutter build for each platform you're targeting"
echo
echo "Note: You may need to manually update some references if you have complex platform-specific code."
echo

exit 0
