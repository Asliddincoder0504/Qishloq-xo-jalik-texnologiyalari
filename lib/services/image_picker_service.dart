import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';

class ImagePickerService {
  final ImagePicker _picker = ImagePicker();
  
  Future<List<XFile>> pickImages() async {
    List<XFile> images = [];
    
    if (kIsWeb) {
      // Web platform uchun
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.image,
      );
      
      if (result != null) {
        images = result.paths.map((path) {
          return XFile(path!);
        }).toList();
      }
    } else {
      // Mobile platform uchun
      final List<XFile>? pickedImages = await _picker.pickMultiImage();
      if (pickedImages != null) {
        images = pickedImages;
      }
    }
    
    return images;
  }
  
  Future<XFile?> pickSingleImage() async {
    if (kIsWeb) {
      // Web uchun
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
      );
      
      if (result != null && result.files.single.path != null) {
        return XFile(result.files.single.path!);
      }
    } else {
      // Mobile uchun
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      return image;
    }
    
    return null;
  }
}