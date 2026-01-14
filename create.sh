#!/bin/bash

BASE_DIR="lib/theme"

create_file() {
  local folder=$1
  local name=$2

  mkdir -p "$BASE_DIR/$folder"

  snake_name=$(echo "$name" | sed 's/\([a-z0-9]\)\([A-Z]\)/\1_\2/g' | tr 'A-Z' 'a-z')
  file="$BASE_DIR/$folder/${snake_name}_state.dart"

  if [ -f "$file" ]; then
    echo "⚠️  Skipped: $file"
    return
  fi

  cat <<EOF > "$file"
import 'package:flutter/material.dart';

class ${name}State {
  const ${name}State();

  // TODO: Define ${name} theme configuration
}
EOF

  echo "✅ Created: $file"
}

# -------- BASE --------
create_file base Typography
create_file base IconTheme
create_file base ActionIconTheme
create_file base Brightness
create_file base MaterialTapTargetSize
create_file base PageTransitionsTheme

# -------- INPUTS --------
create_file inputs InputDecorationTheme
create_file inputs CheckboxTheme
create_file inputs RadioTheme
create_file inputs SwitchTheme
create_file inputs SliderTheme
create_file inputs TextSelectionTheme

# -------- BUTTONS --------
create_file buttons IconButtonTheme
create_file buttons SegmentedButtonTheme

# -------- NAVIGATION --------
create_file navigation NavigationBarTheme
create_file navigation NavigationDrawerTheme
create_file navigation NavigationRailTheme
create_file navigation TabBarTheme

# -------- SURFACES --------
create_file surfaces CardTheme
create_file surfaces BottomSheetTheme
create_file surfaces DialogTheme
create_file surfaces MaterialBannerTheme
create_file surfaces DividerTheme
create_file surfaces DrawerTheme

# -------- FEEDBACK --------
create_file feedback SnackBarTheme
create_file feedback TooltipTheme
create_file feedback ProgressIndicatorTheme
create_file feedback BadgeTheme

# -------- MENUS --------
create_file menus MenuTheme
create_file menus MenuBarTheme
create_file menus DropdownMenuTheme
create_file menus PopupMenuTheme

# -------- LISTS & TABLES --------
create_file lists_tables ListTileTheme
create_file lists_tables DataTableTheme
create_file lists_tables ExpansionTileTheme

# -------- PICKERS --------
create_file pickers DatePickerTheme
create_file pickers TimePickerTheme
create_file pickers SearchBarTheme
create_file pickers SearchViewTheme

echo "🎉 Grouped theme state generation completed."
