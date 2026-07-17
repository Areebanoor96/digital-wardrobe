import 'dart:io';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/services/supabase_service.dart';

class ImageService {
  final SupabaseClient _client;

  ImageService() : _client = SupabaseService.client;

  Future<ImageUploadResult> processAndUpload({
    required File imageFile,
    required String garmentId,
  }) async {
    final userId = _client.auth.currentUser!.id;

    final thumbBytes = await FlutterImageCompress.compressWithFile(
      imageFile.path,
      minWidth: 300,
      minHeight: 300,
      quality: 70,
      format: CompressFormat.jpeg,
    );

    final fullBytes = await FlutterImageCompress.compressWithFile(
      imageFile.path,
      minWidth: 1080,
      quality: 75,
      format: CompressFormat.jpeg,
    );

    if (thumbBytes == null || fullBytes == null) {
      throw Exception('Failed to compress image');
    }

    final thumbPath = '$userId/$garmentId/thumb.jpg';
    final fullPath = '$userId/$garmentId/full.jpg';

    await _client.storage.from('garments').uploadBinary(
      thumbPath,
      thumbBytes,
      fileOptions: const FileOptions(contentType: 'image/jpeg'),
    );

    await _client.storage.from('garments').uploadBinary(
      fullPath,
      fullBytes,
      fileOptions: const FileOptions(contentType: 'image/jpeg'),
    );

    final thumbUrl = _client.storage.from('garments').getPublicUrl(thumbPath);
    final fullUrl = _client.storage.from('garments').getPublicUrl(fullPath);

    return ImageUploadResult(fullUrl: fullUrl, thumbUrl: thumbUrl);
  }
}

class ImageUploadResult {
  final String fullUrl;
  final String thumbUrl;

  const ImageUploadResult({required this.fullUrl, required this.thumbUrl});
}
