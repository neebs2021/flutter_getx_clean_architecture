#!/bin/bash

# Flutter GetX Clean Architecture - Feature Scaffolding Tool
# Generates empty folder structure and Dart files for new features

show_usage() {
  echo "Usage: $0 [options] --name <feature_name>"
  echo ""
  echo "Options:"
  echo "  --name <feature_name>    Name of the feature (required, use snake_case)"
  echo "  --skip-ui                Skip UI/presentation layer generation"
  echo "  --basic                  Use basic structure without repository pattern"
  echo "  --component-only         Generate UI components only (widgets and controllers)"
  echo "  --logic-only             Generate service logic only (models and services)"
  echo "  --help                   Show this help message"
  echo ""
  echo "Examples:"
  echo "  $0 --name user_profile                    # Full Clean Architecture"
  echo "  $0 --name theme_switcher --basic         # Basic structure without repository"
  echo "  $0 --name custom_button --component-only # UI component only"
  echo "  $0 --name data_manager --logic-only      # Service logic only"
  exit 1
}

# Configuration
FEATURE_NAME=""
INCLUDE_UI="yes"
USE_REPOSITORY="yes"
FEATURE_MODE="full"

# Process command line arguments
while [[ $# -gt 0 ]]; do
  case $1 in
    --name)
      FEATURE_NAME="$2"; shift 2;;
    --skip-ui)
      INCLUDE_UI="no"; shift;;
    --basic)
      USE_REPOSITORY="no"; shift;;
    --component-only)
      FEATURE_MODE="component-only"; USE_REPOSITORY="no"; shift;;
    --logic-only)
      FEATURE_MODE="logic-only"; USE_REPOSITORY="no"; INCLUDE_UI="no"; shift;;
    --help)
      show_usage;;
    *)
      echo "Error: Unknown option '$1'"; show_usage;;
  esac
done

# Check required parameters
if [[ -z "$FEATURE_NAME" ]]; then
  echo "Error: --name <feature_name> is required"; show_usage
fi

# Convert naming conventions
PASCAL_CASE=""
IFS='_' read -ra NAME_PARTS <<< "$FEATURE_NAME"
for part in "${NAME_PARTS[@]}"; do
    if [[ -n "$part" ]]; then
        PASCAL_CASE="${PASCAL_CASE}$(echo "${part:0:1}" | tr '[:lower:]' '[:upper:]')${part:1}"
    fi
done

CAMEL_CASE="${PASCAL_CASE:0:1}"
CAMEL_CASE="$(echo "$CAMEL_CASE" | tr '[:upper:]' '[:lower:]')${PASCAL_CASE:1}"

# Prevent duplicate features
FEATURE_PATH="lib/features/$FEATURE_NAME"
if [[ -d "$FEATURE_PATH" ]]; then
  echo "Error: Feature already exists: $FEATURE_PATH"; exit 1
fi

# Show generation info
echo "======================================="
echo "    Feature Scaffolding Tool"
echo "======================================="
echo "Generating feature: $FEATURE_NAME"
echo "  PascalCase: $PASCAL_CASE"
echo "  camelCase: $CAMEL_CASE"
echo ""
echo "Creating directory structure..."

# Create directory structure based on feature type
if [[ "$FEATURE_MODE" == "component-only" ]]; then
  mkdir -p "$FEATURE_PATH/models"
  mkdir -p "$FEATURE_PATH/presentation/widgets"
  mkdir -p "$FEATURE_PATH/presentation/controllers"
elif [[ "$FEATURE_MODE" == "logic-only" ]]; then
  mkdir -p "$FEATURE_PATH/models"
  mkdir -p "$FEATURE_PATH/services"
else
  if [[ "$USE_REPOSITORY" == "yes" ]]; then
    mkdir -p "$FEATURE_PATH/data/datasources" "$FEATURE_PATH/data/models" "$FEATURE_PATH/data/repositories"
    mkdir -p "$FEATURE_PATH/domain/entities" "$FEATURE_PATH/domain/repositories" "$FEATURE_PATH/domain/usecases"
  else
    mkdir -p "$FEATURE_PATH/models"
  fi
  if [[ "$INCLUDE_UI" == "yes" ]]; then
    mkdir -p "$FEATURE_PATH/presentation/controllers" "$FEATURE_PATH/presentation/pages" "$FEATURE_PATH/presentation/widgets"
  fi
fi

# === File Generation Logic ===

# Generate empty Dart files

# Data Layer Files (for full architecture)
if [[ "$FEATURE_MODE" != "component-only" && "$FEATURE_MODE" != "logic-only" && "$USE_REPOSITORY" == "yes" ]]; then
  touch "$FEATURE_PATH/data/models/${FEATURE_NAME}_model.dart"
  touch "$FEATURE_PATH/data/datasources/${FEATURE_NAME}_remote_datasource.dart"
  touch "$FEATURE_PATH/data/datasources/${FEATURE_NAME}_local_datasource.dart"
  touch "$FEATURE_PATH/data/repositories/${FEATURE_NAME}_repository_impl.dart"

  # Domain Layer Files
  touch "$FEATURE_PATH/domain/entities/${FEATURE_NAME}_entity.dart"
  touch "$FEATURE_PATH/domain/repositories/${FEATURE_NAME}_repository.dart"
  touch "$FEATURE_PATH/domain/usecases/get_all_${FEATURE_NAME}s.dart"
  touch "$FEATURE_PATH/domain/usecases/get_${FEATURE_NAME}_by_id.dart"
fi

# Presentation Layer Files (if enabled)
if [[ "$INCLUDE_UI" == "yes" ]]; then
  if [[ "$FEATURE_MODE" == "component-only" ]]; then
    # Create UI component files
    touch "$FEATURE_PATH/presentation/controllers/${FEATURE_NAME}_controller.dart"
    touch "$FEATURE_PATH/presentation/widgets/${FEATURE_NAME}_widget.dart"

  elif [[ "$FEATURE_MODE" != "logic-only" ]]; then
    # Create full UI files
    touch "$FEATURE_PATH/presentation/controllers/${FEATURE_NAME}_controller.dart"
    touch "$FEATURE_PATH/presentation/pages/${FEATURE_NAME}_list_page.dart"
    touch "$FEATURE_PATH/presentation/pages/${FEATURE_NAME}_detail_page.dart"
    touch "$FEATURE_PATH/presentation/widgets/${FEATURE_NAME}_list_item.dart"
  fi
fi

# Service locator updates skipped - only generating folders and empty Dart files

# Make script executable
chmod +x "$0"

# Print success message based on feature type
if [[ "$FEATURE_MODE" == "component-only" ]]; then
    echo ""
    echo "✓ UI Component feature '$FEATURE_NAME' created successfully!"
    echo "Created component structure in lib/features/$FEATURE_NAME/"
elif [[ "$FEATURE_MODE" == "logic-only" ]]; then
    echo ""
    echo "✓ Service feature '$FEATURE_NAME' created successfully!"
    echo "Created service structure in lib/features/$FEATURE_NAME/"
elif [[ "$USE_REPOSITORY" == "no" ]]; then
    echo ""
    echo "✓ Basic feature '$FEATURE_NAME' created successfully!"
    echo "Created feature structure (basic mode) in lib/features/$FEATURE_NAME/"
else
    echo ""
    echo "✓ Clean Architecture feature '$FEATURE_NAME' created successfully!"
    echo "Created complete feature structure in lib/features/$FEATURE_NAME/"
fi

echo ""
echo "Next steps:"
echo "  ./generate_feature.sh --name your_next_feature"
echo ""
echo "Available options:"
echo "  --skip-ui          Skip UI/presentation layer generation"
echo "  --basic            Use basic structure without repository pattern"
echo "  --component-only   Generate UI components only"
echo "  --logic-only       Generate service logic only"

exit 0
