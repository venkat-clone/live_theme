import 'dart:convert';
import 'dart:io';

import 'package:live_theme/core/theme_classes/app_theme_state.dart';
import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:json_theme/json_theme.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeCubitState> {
  ThemeCubit() : super(ThemeCubitState(AppThemeState.initial()));

  void updateTheme(AppThemeState theme) {
    emit(state.copyWith(theme: theme));
  }

  void updateDeviceSize({double? width, double? height}) {
    emit(state.copyWith(deviceWidth: width, deviceHeight: height));
  }

  void updateSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void export() async {
    final jsonMap = ThemeEncoder.encodeThemeData(state.theme.data);
    if (jsonMap == null) {
      debugPrint("ThemeCubit: Failed to Export the ThemeJson ${state.theme.data}");
      return;
    }
    saveJsonToDownloads(jsonMap, "theme");
  }

  void importJson() async {
    try {
      final pickResult = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );

      if (pickResult != null && pickResult.files.isNotEmpty) {
        final file = pickResult.files.first;
        String contents;

        if (kIsWeb) {
          contents = utf8.decode(file.bytes!);
        } else {
          contents = await File(file.path!).readAsString();
        }

        final dynamic json = jsonDecode(contents);
        final themeData = ThemeDecoder.decodeThemeData(json);

        if (themeData != null) {
          // Note: This only updates the ThemeData, it doesn't map back to childStates perfectly
          // because AppThemeState depends on childStates for its update logic.
          // For a full implementation, we'd need a way to map JSON back to the DataClass tree.
          emit(state.copyWith(
            theme: AppThemeState(themeData, AppThemeState.initialStates),
          ));
        }
      }
    } catch (e) {
      debugPrint("Error importing JSON: $e");
    }
  }

  Future<void> saveJsonToDownloads(Map<String, dynamic> data, String fileName) async {
    try {
      if (!kIsWeb && !await _requestStoragePermission()) {
        debugPrint("Storage permission denied");
        return;
      }

      String jsonString = const JsonEncoder.withIndent('  ').convert(data);

      if (kIsWeb) {
        // Web download logic would go here if needed
        return;
      }

      Directory? downloadsDir;
      if (Platform.isAndroid) {
        downloadsDir = Directory('/storage/emulated/0/Download');
      } else if (Platform.isIOS) {
        downloadsDir = await getApplicationDocumentsDirectory();
      } else {
        downloadsDir = await getDownloadsDirectory();
      }

      if (downloadsDir == null) return;

      final file = File('${downloadsDir.path}/$fileName.json');
      await file.writeAsString(jsonString);
      debugPrint('JSON file saved: ${file.path}');
    } catch (e) {
      debugPrint('Error saving JSON: $e');
    }
  }

  Future<bool> _requestStoragePermission() async {
    if (Platform.isIOS || Platform.isMacOS) return true;
    var status = await Permission.storage.status;
    if (status.isDenied) status = await Permission.storage.request();
    if (Platform.isAndroid && await Permission.manageExternalStorage.isDenied) {
      await Permission.manageExternalStorage.request();
    }
    return status.isGranted;
  }
}
