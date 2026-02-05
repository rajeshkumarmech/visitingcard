import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:visiting_card/Controller/Card_Controller.dart';
import 'package:visiting_card/Core/CommonWidgets/CustomButton.dart';
import 'package:visiting_card/Core/ConstColor/color.dart';
import 'package:visiting_card/Core/TextTheme/Texttheme.dart';
import 'package:get/get.dart';
import 'package:visiting_card/Presentation/Saved_Screen.dart';

class Homescreen extends StatelessWidget {
  Homescreen({super.key});
  final controller = Get.put(CardController());

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Color(0xFFF7F9FC),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.05,
          vertical: size.height * 0.05,
        ),
        child: Column(
          children: [
            SizedBox(height: size.height * 0.1),
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                CustomButton(
                  text: 'Capture',
                  onTap: () => controller.pickImage(ImageSource.camera),
                  height: size.height * 0.06,
                  width: size.width * 0.3,
                  fontType: FontType.poppins,
                ),
                CustomButton(
                  text: 'Select Gallery',
                  onTap: () => controller.pickImage(ImageSource.gallery),
                  height: size.height * 0.06,
                  width: size.width * 0.43,
                  fontType: FontType.poppins,
                ),
              ],
            ),
            SizedBox(height: size.height * 0.03),

            Obx(
              () => controller.imageFile.value != null
                  ? Image.file(
                      controller.imageFile.value!,
                      height: size.height * 0.4,
                    )
                  : const SizedBox(),
            ),

            SizedBox(height: size.height * 0.03),
            Obx(
              () => controller.isLoading.value
                  ? const CircularProgressIndicator()
                  : CustomButton(
                      text: 'Extract Details',
                      onTap: controller.extractText,
                      height: size.height * 0.06,
                      width: size.width * 0.5,
                      fontType: FontType.poppins,
                    ),
            ),

            SizedBox(height: size.height * 0.03),
            Column(
              crossAxisAlignment: .center,
              children: [
                // Name
                Obx(
                  () => SupportText(
                    text: controller.name.value.isEmpty
                        ? "Name: Not found"
                        : "Name: ${controller.name.value}",
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: controller.name.value.isNotEmpty
                        ? Constcolor.textcolor
                        : Color(0xFF374151),
                    fontType: FontType.poppins,
                  ),
                ),

                SizedBox(height: size.height * 0.03),

                // Phone
                Obx(
                  () => SupportText(
                    text: controller.phone.value.isEmpty
                        ? "Phone: Not found"
                        : "Phone: ${controller.phone.value}",
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: controller.phone.value.isNotEmpty
                        ? Constcolor.textcolor
                        : Color(0xFF374151),
                    fontType: FontType.poppins,
                  ),
                ),

                SizedBox(height: size.height * 0.03),

                // Email
                Obx(
                  () => SupportText(
                    text: controller.email.value.isEmpty
                        ? "Email: Not found"
                        : "Email: ${controller.email.value}",
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: controller.email.value.isNotEmpty
                        ? Constcolor.textcolor
                        : Color(0xFF374151),
                    fontType: FontType.poppins,
                  ),
                ),

                SizedBox(height: size.height * 0.03),

                // Address
                Obx(
                  () => SupportText(
                    text: controller.address.value.isEmpty
                        ? "Address: Not found"
                        : "Address: ${controller.address.value}",
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: controller.address.value.isNotEmpty
                        ? Constcolor.textcolor
                        : Color(0xFF374151),
                    fontType: FontType.poppins,
                    maxLines: 2,
                  ),
                ),

                SizedBox(height: size.height * 0.03),
// Save Button
                CustomButton(
                  text: 'Save Contact',
                  onTap: controller.saveData,
                  height: size.height * 0.06,
                  width: size.width * 0.5,
                  fontType: FontType.poppins,
                ),

                SizedBox(height: size.height * 0.03),
                // View Saved Contacts Button

                CustomButton(
                  text: 'View Saved Contacts',
                  onTap: () => Get.to(() => const SavedContactsScreen()),
                  height: size.height * 0.06,
                  width: size.width * 0.7,
                  fontType: FontType.poppins,
                ),

                
              ],
            ),
          ],
        ),
      ),
    );
  }
}
