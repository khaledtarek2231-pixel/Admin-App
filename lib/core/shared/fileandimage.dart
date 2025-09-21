import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

Future<File?> imageuploadcamera() async {
  final XFile? file = await ImagePicker()
      .pickImage(source: ImageSource.camera, imageQuality: 90);
  if (file != null) {
    return File(file.path);
  } else {
    return null;
  }
}

Future<File?> fileuploadgalory([isSVG = false]) async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: isSVG
          ? ["svg", "SVG"]
          : [
              "JPEG",
              "jpeg",
              "JPG",
              "jpg",
              "PNG",
              "png",
              "GIF",
              "gif",
              "PDF",
              "pdf",
              "JPG",
              "jpg",
            ]);

  if (result != null) {
    return File(result.files.single.path!);
  } else {
    return null;
  }
}

Future<File?> showBottomSheetRe(imageuploadcamera, fileuploadgalory) {
  return Get.bottomSheet(
    Builder(builder: (_) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Wrap(
          runSpacing: 10,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  child: Text("Chosse Photo",
                      style: const TextStyle(fontSize: 17)),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: ListTile(
                    leading: Icon(Icons.camera_alt, size: 28),
                    title: Text("صورة (Camera)",
                        style: const TextStyle(fontSize: 16)),
                    onTap: () async {
                      final file = await imageuploadcamera();
                      Navigator.pop(_, file); // ← أرجع الصورة
                    },
                  ),
                ),
              ],
            ),
            ListTile(
              leading: Icon(Icons.photo_library, size: 28),
              title: Text("معرض الصور (Gallery)",
                  style: const TextStyle(fontSize: 16)),
              onTap: () async {
                final file = await fileuploadgalory();
                Navigator.pop(_, file); // ← أرجع الصورة
              },
            ),
          ],
        ),
      );
    }),
    backgroundColor: Colors.white,
    // isDismissible: true,
  );
}
