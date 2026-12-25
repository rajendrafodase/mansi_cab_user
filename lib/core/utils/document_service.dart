import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
export 'package:archive/archive_io.dart';
import 'package:mansi_cab_user/gt_export.dart';

class DocumentService {
  static Future<Map<String, dynamic>?> pickDocument(
      BuildContext context,
      ) async {
    // ✅ On Android: check storage permission
    // if (Platform.isAndroid) {
    //   final granted = await _checkAndroidPermission();
    //   if (!granted) return null;
    // }
    // ✅ On iOS: NO permission needed – just show picker

    FilePickerResult? result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: [
        'pdf',
        'doc',
        'docx',
        'xls',
        'xlsx',
        'jpg',
        'jpeg',
        'png',
      ],
    );

    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final compressedFile = await _compressAnyFile(file);

      final base64Str = base64Encode(await compressedFile.readAsBytes());
      final originalSize = await file.length();
      final compressedSize = await compressedFile.length();

      Logger.log(
        "📦 Compressed: ${(originalSize / 1024).toStringAsFixed(2)} KB → ${(compressedSize / 1024).toStringAsFixed(2)} KB",
      );
      return {
        "file": compressedFile,
        "name": result.files.single.name,
        "extension": result.files.single.extension ?? "",
        "base64": base64Str,
      };
    }

    return null;
  }

  /// ANDROID-ONLY permission
  static Future<bool> _checkAndroidPermission() async {
    // You can also use Permission.storage if manageExternalStorage is too strong
    PermissionStatus status = await Permission.manageExternalStorage.request();

    if (status.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    }

    return status.isGranted;
  }

  // ✅ Compress based on file type
  static Future<File> _compressAnyFile(File file) async {
    final ext = file.path.split('.').last.toLowerCase();

    if (['jpg', 'jpeg', 'png'].contains(ext)) {
      return _compressImage(file);
    } else if (['doc', 'docx', 'xls', 'xlsx'].contains(ext)) {
      return _compressBinary(file);
    } else {
      return file;
    }
  }

  // 🖼️ Image compression
  static Future<File> _compressImage(File file) async {
    final tempDir = await getTemporaryDirectory();
    final targetPath =
        '${tempDir.path}/${ApiEndpoint.instance.imagePrefix}${DateTime.now().millisecondsSinceEpoch}.jpg';

    final result = await FlutterImageCompress.compressWithFile(
      file.absolute.path,
      minWidth: 1280,
      minHeight: 720,
      quality: 70,
    );

    if (result == null) return file;
    return await File(targetPath).writeAsBytes(result);
  }

  // 🗜️ Binary DOC/XLS compression (lossless)
  static Future<File> _compressBinary(File file) async {
    final tempDir = await getTemporaryDirectory();
    final targetPath =
        '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.${file.path.split('.').last}';
    try {
      final data = await file.readAsBytes();
      final encoder = GZipEncoder();
      final compressedData = encoder.encode(data);
      if (compressedData.length < data.length) {
        await File(targetPath).writeAsBytes(compressedData);
        return File(targetPath);
      } else {
        return file;
      }
    } catch (e) {
      Logger.log("⚠️ Binary compression failed: $e");
      return file;
    }
  }
}
