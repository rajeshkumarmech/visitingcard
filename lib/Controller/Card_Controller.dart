import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:visiting_card/Database/VisitingCard_DB.dart';
import 'package:visiting_card/Model/ContactDetails_Model.dart';

class CardController extends GetxController {
  final picker = ImagePicker();
  final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
  final dbHelper = DBHelper();

  Rx<File?> imageFile = Rx<File?>(null);
  RxString name = ''.obs;
  RxString phone = ''.obs;
  RxString email = ''.obs;
  RxString address = ''.obs;
  RxBool isLoading = false.obs;

  String normalizeEmailText(String text) {
    return text
        .replaceAll(RegExp(r'\s+@\s+'), '@')
        .replaceAll(RegExp(r'\s+\.\s+'), '.')
        .replaceAll('\n', '')
        .replaceAll('©', '@')
        .replaceAll('®', '@')
        .replaceAll('·', '.');
  }

  /// Pick Image (Camera or Gallery)
  Future<void> pickImage(ImageSource source) async {
    try {
      final image = await picker.pickImage(source: source);
      if (image != null) {
        imageFile.value = File(image.path);
        name.value = phone.value = email.value = address.value = '';
      }
    } catch (e) {
      Get.snackbar('Error', 'Image pick failed: $e');
    }
  }

  /// OCR Extract
  Future<void> extractText() async {
    if (imageFile.value == null) {
      Get.snackbar('Error', 'Select an image first');
      return;
    }
    isLoading.value = true;
    try {
      final inputImage = InputImage.fromFile(imageFile.value!);
      final recognizedText = await textRecognizer.processImage(inputImage);
      parseText(recognizedText.text);
    } catch (e) {
      Get.snackbar('Error', 'OCR failed: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void parseText(String text) {
    final cleanText = text.replaceAll(RegExp(r'[\s\-]+'), ' ').trim();

    // ================= PHONE (Indian + formats) =================
    final cleanPhoneText = text
        .replaceAll(RegExp(r'[^\d+91\s\-]'), '')
        .replaceAll(RegExp(r'\s+'), '');
    phone.value =
        RegExp(r'(\+91)?[6-9]\d{9}').firstMatch(cleanPhoneText)?.group(0) ??
        RegExp(r'[6-9]\d{9}').firstMatch(cleanPhoneText)?.group(0) ??
        '';

    // ================= EMAIL =================
    email.value =
        RegExp(
          r'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}',
        ).firstMatch(normalizeEmailText(cleanText))?.group(0) ??
        '';

    // ================= LINES =================
    final lines = text
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty && e.length > 2)
        .toList();

    // Known extractions to skip
    final skipLines = <String>{phone.value, email.value};

    // ================= ADDRESS =================
    final addrRegex = RegExp(
      r'\b(road|street|st|nagar|colony|area|district|dist|pin|pincode|city|state|india|tn|tamil nadu|coimbatore)\b|\d{6}',
      caseSensitive: false,
    );
    final addressLines = lines
        .where(
          (line) =>
              addrRegex.hasMatch(line) &&
              !skipLines.contains(line) &&
              !RegExp(
                r'\b(www|phone|email|mobile)\b',
                caseSensitive: false,
              ).hasMatch(line),
        )
        .take(5)
        .toList();
    address.value = addressLines.join(', ');

    // ================= NAME =================
    final rejectRegex = RegExp(
      r'\b(manager|engineer|developer|director|company|solutions|services|pvt|ltd|technologies|inc|corp|www)\b',
      caseSensitive: false,
    );
    for (int i = 0; i < lines.length && name.value.isEmpty; i++) {
      final line = lines[i];
      if (addressLines.contains(line) || rejectRegex.hasMatch(line)) continue;

      final words = line.split(' ').where((w) => w.isNotEmpty).toList();
      if (words.length < 1 || words.length > 4) continue;
      if (line.length < 3 || line.length > 40) continue;
      if (!words.every((w) => w.isNotEmpty && w[0] == w[0].toUpperCase()))
        continue;
      name.value = line.trim();
    }
  }

  /// Save Data to Database
Future<void> saveData() async {

  if (name.value.trim().isEmpty &&
      phone.value.trim().isEmpty &&
      email.value.trim().isEmpty &&
      address.value.trim().isEmpty) {
    Get.snackbar(
      'No Data',
      'Please extract card details first',
      backgroundColor: Colors.orange,
      colorText: Colors.white,
    );
    return;
  }

  try {
    // Create contact model
    final contact = ContactModel(
      name: name.value.trim(),
      phone: phone.value.trim(),
      email: email.value.trim(),
      address: address.value.trim(),
    );

    // Insert into database
     await dbHelper.insertContact(contact.toMap());
    
    Get.snackbar(
      'Success',
      'Contact saved successfully',
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );

    // Reset form completely
    imageFile.value = null;
    name.value = '';
    phone.value = '';
    email.value = '';
    address.value = '';

  } catch (e) {
    Get.snackbar(
      'Error',
      'Failed to save: ${e.toString()}',
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}


  @override
  void onClose() {
    textRecognizer.close();
    super.onClose();
  }
}
