import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'package:mansi_cab_user/gt_export.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as path;

class ImageService {
  static Future<Map<String, dynamic>?> pickImage(
    BuildContext context, {
    bool showCamera = true,
    bool showGallery = true,
    bool showDoc = false,
    bool showClose = true,
  }) async {
    final picker = ImagePicker();
    XFile? pickedFile;

    String formatBytes(int bytes, [int decimals = 2]) {
      if (bytes <= 0) return "0 B";
      const suffixes = ["B", "KB", "MB", "GB", "TB"];
      final i = (math.log(bytes) / math.log(1024)).floor();
      final size = bytes / math.pow(1024, i);
      return '${size.toStringAsFixed(decimals)} ${suffixes[i]}';
    }

    Future<File> compressImage(File file) async {
      // 1️⃣ Original size
      final originalSize = await file.length();
      Logger.log('📸 Original image size: ${formatBytes(originalSize)}');

      // 2️⃣ Create new filename with "_compressed"
      final dir = await getTemporaryDirectory();
      final compressedFileName =
          "${ApiEndpoint.instance.imagePrefix}${path.basename(file.path)}";
      final targetPath = path.join(dir.path, compressedFileName);

      // 3️⃣ Compress
      final XFile? compressed = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        targetPath,
        quality: 70, // adjust 0–100
        minWidth: 1024,
        minHeight: 1024,
      );

      // 4️⃣ Result
      final File result = File(compressed?.path ?? file.path);
      // 5️⃣ New size
      final newSize = await result.length();
      Logger.log('📦 Compressed image size: ${formatBytes(newSize)}');

      final reduction =
          originalSize > 0
              ? ((1 - newSize / originalSize) * 100).toStringAsFixed(1)
              : '0';
      Logger.log('✅ Size reduced by $reduction%');

      return result;
    }

    return await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: false,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder:
          (context) => DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.6,
            minChildSize: 0.5,
            maxChildSize: 0.6,
            builder: (context, scrollController) {
              return SafeArea(
                child: GTRoundedContainer(
                  radius: GTSize.padding10,
                  height: GTSize.size160,
                  backgroundColor: GTColor.white,
                  child: ListView(
                    shrinkWrap: true,
                    controller: scrollController,
                    children: [
                      if (showCamera)
                        ListTile(
                          leading: Image.asset(
                            GTImage.cameraPng,
                            height: GTSize.size24,
                            width: GTSize.size24,
                          ),
                          title: GTText(
                            text: 'Camera',
                            fontSize: GTSize.fontSize14,
                            fontWeight: FontWeight.w600,
                            fontFamily: GTFont.fontMedium,
                            textColor: GTColor.black,
                          ),
                          onTap: () async {
                            pickedFile = await picker.pickImage(
                              source: ImageSource.camera,
                              preferredCameraDevice: CameraDevice.rear,
                            );
                            if (pickedFile != null) {
                              final file = File(pickedFile!.path);
                              final compressedFile = await compressImage(file);
                              final base64Str = base64Encode(
                                await compressedFile.readAsBytes(),
                              );
                              Navigator.pop(context, {
                                "file": compressedFile,
                                "fileName": path.basename(compressedFile.path),
                                "base64": base64Str,
                              });
                            }
                          },
                        ),
                      if (showGallery)
                        ListTile(
                          leading: Image.asset(
                            GTImage.gallery,
                            height: GTSize.size24,
                            width: GTSize.size24,
                          ),
                          title: GTText(
                            text: 'Gallery',
                            fontSize: GTSize.fontSize14,
                            fontWeight: FontWeight.w600,
                            fontFamily: GTFont.fontMedium,
                            textColor: GTColor.black,
                          ),
                          onTap: () async {
                            pickedFile = await picker.pickImage(
                              source: ImageSource.gallery,
                            );
                            if (pickedFile != null) {
                              final file = File(pickedFile!.path);
                              final compressedFile = await compressImage(file);
                              final base64Str = base64Encode(
                                await compressedFile.readAsBytes(),
                              );
                              Navigator.pop(context, {
                                "file": compressedFile,
                                "fileName": path.basename(compressedFile.path),
                                "base64": base64Str,
                              });
                            }
                          },
                        ),
                      if (showDoc)
                        ListTile(
                          leading: Image.asset(
                            GTImage.docsIcon,
                            height: GTSize.size24,
                            width: GTSize.size24,
                          ),
                          title: GTText(
                            text: 'Document (PDF,Doc,Txt)',
                            fontSize: GTSize.fontSize14,
                            fontWeight: FontWeight.w600,
                            fontFamily: GTFont.fontMedium,
                            textColor: GTColor.black,
                          ),
                          subtitle: GTText(
                            text: 'Document should be less than 25 MB',
                            fontSize: GTSize.fontSize12,
                            fontWeight: FontWeight.w400,
                            fontFamily: GTFont.fontMedium,
                            textColor: GTColor.error,
                          ),
                          onTap: () async {
                            final doc = await DocumentService.pickDocument(
                              context,
                            );
                            if (doc != null) {
                              Navigator.pop(context, {
                                "file": doc['file'],
                                "fileName": doc['name'],
                                "base64": doc['base64'],
                              });
                            }
                          },
                        ),
                      if (showClose)
                        ListTile(
                          leading: Image.asset(
                            GTImage.closeBtn,
                            height: GTSize.size24,
                            width: GTSize.size24,
                          ),
                          title: GTText(
                            text: 'Close',
                            fontSize: GTSize.fontSize14,
                            fontWeight: FontWeight.w600,
                            fontFamily: GTFont.fontMedium,
                            textColor: GTColor.black,
                          ),
                          onTap: () async {
                            Navigator.pop(context);
                          },
                        ),
                      SizedBox(height: GTSize.size10),
                    ],
                  ),
                ),
              );
            },
          ),
    );
  }

  String formatBytes(int bytes, [int decimals = 2]) {
    if (bytes <= 0) return "0 B";
    const suffixes = ["B", "KB", "MB", "GB", "TB"];
    final i = (math.log(bytes) / math.log(1024)).floor();
    final size = bytes / math.pow(1024, i);
    return '${size.toStringAsFixed(decimals)} ${suffixes[i]}';
  }
}
