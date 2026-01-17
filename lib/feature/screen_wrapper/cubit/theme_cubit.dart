import 'dart:convert';
import 'dart:io';

import 'package:app_demo/core/theme_classes/app_theme_state.dart';
import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:json_theme/json_theme.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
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
      debugPrint(
        "ThemeCubit: Failed to Export the ThemeJson ${state.theme.data}",
      );
      return;
    }

    saveJsonToDownloads(jsonMap, "theme");
  }

  void import() async {
    final pickResult = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: [".json"],
    );

    if (pickResult != null && pickResult.files.isNotEmpty) {
      final file = pickResult.files.first;
      final bytes = file.bytes; // Uint8List – good for large files
      final path = file.path; // String? – may be null on some platforms

      String contents;
      if (bytes != null) {
        contents = utf8.decode(bytes);
      } else if (path != null) {
        contents = await File(path).readAsString();
      } else {
        // fallback error
        return;
      }

      final json = await jsonDecode(contents);

      final theme = ThemeDecoder.decodeThemeData(json);
      if (theme == null) {
        debugPrint("ThemeCubit: Imported ThemeJson ");
        return;
      }
      emit(
        state.copyWith(
            theme: AppThemeState(theme, AppThemeState.initialStates)),
      );
    }

  }

  Future<void> saveJsonToDownloads(
    Map<String, dynamic> data,
    String fileName,
  ) async {
    try {
      // 1. Request storage permission (especially important on Android 13+)
      if (!await _requestStoragePermission()) {
        debugPrint("Storage permission denied");
        return;
      }

      // 2. Prepare JSON content
      String jsonString = JsonEncoder.withIndent('  ').convert(data);

      // 3. Get Downloads directory
      Directory? downloadsDir;

      if (Platform.isAndroid) {
        downloadsDir = Directory('/storage/emulated/0/Download');
      } else if (Platform.isIOS) {
        downloadsDir = await getApplicationDocumentsDirectory();
      } else {
        downloadsDir = await getDownloadsDirectory();
      }

      if (downloadsDir == null) {
        print("Could not find downloads directory");
        return;
      }

      // 4. Create file
      final file = File('${downloadsDir.path}/$fileName.json');

      // 5. Write content
      await file.writeAsString(jsonString);

      print('JSON file saved successfully to: ${file.path}');
    } catch (e) {
      print('Error saving JSON file: $e');
    }
  }

  Future<bool> _requestStoragePermission() async {
    if (Platform.isIOS || Platform.isMacOS) return true;

    var status = await Permission.storage.status;
    if (status.isDenied) {
      status = await Permission.storage.request();
    }

    // Android 13+ (API 33+) needs more granular permissions
    if (await Permission.manageExternalStorage.isDenied) {
      await Permission.manageExternalStorage.request();
    }

    return status.isGranted;
  }

  void importJson() {
    // final file =
    FilePicker.platform.pickFiles(
      // type: FileType.
    );
  }
}
