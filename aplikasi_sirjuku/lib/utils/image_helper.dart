import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class ImageUtils {
  // Fungsi kompres gambar
  static Future<File?> compressImage(File file, {int quality = 40}) async {
    final dir = await getTemporaryDirectory();
    final targetPath = p.join(dir.path, 'compressed_${p.basename(file.path)}');

    final XFile? result = await FlutterImageCompress.compressAndGetFile(
      file.path,         // input
      targetPath,        // output
      quality: quality,  // kualitas
      format: CompressFormat.jpeg,
    );

    return result != null ? File(result.path) : null;
  }

  // Fungsi konversi File ke Base64
  static Future<String> fileToBase64(File file) async {
    final bytes = await file.readAsBytes();
    return base64Encode(bytes);
  }

  // Fungsi konversi Base64 ke Uint8List (untuk Image.memory)
  static Uint8List base64ToBytes(String base64String) {
    return base64Decode(base64String);
  }
}
