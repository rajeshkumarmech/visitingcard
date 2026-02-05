import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visiting_card/Controller/Save_Controller.dart';
import 'package:visiting_card/Core/ConstColor/color.dart';
import 'package:visiting_card/Core/TextTheme/Texttheme.dart';

class SavedContactsScreen extends StatelessWidget {
  const SavedContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final controller = Get.put(SavedContactsController());

    return Scaffold(
      appBar: AppBar(
        title: SupportText(
          text: 'Saved Details',
          fontSize: 24,
          fontWeight: FontWeight.w500,
          color: Constcolor.textcolor,
          fontType: FontType.poppins,
        ),
        leading: Container(),
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: Icon(Icons.arrow_back_ios_new, color: Constcolor.textcolor),
            iconSize: 20,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.contacts.isEmpty) {
          return const Center(child: Text("No contacts saved"));
        }

        return ListView.builder(
          itemCount: controller.contacts.length,
          itemBuilder: (context, index) {
            final contact = controller.contacts[index];

            return Card(
              margin: EdgeInsets.all(size.width * 0.03),
              elevation: 2,
              child: ListTile(
                leading: const Icon(Icons.contact_page, color: Colors.blue),
                title: SupportText(
                  text: contact['name'] ?? '',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                  fontType: FontType.poppins,
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      infoRow(icon: Icons.phone, text: contact['phone'] ?? ''),
                      const SizedBox(height: 6),
                      infoRow(icon: Icons.email, text: contact['email'] ?? ''),
                      const SizedBox(height: 6),
                      infoRow(
                        icon: Icons.location_on,
                        text: contact['address'] ?? '',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  // ================= REUSABLE ROW =================
   infoRow({
    required IconData icon,
    required String text,
    Color iconColor = Colors.blue,
    double iconSize = 16,
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w400,
    Color textColor = const Color(0xFF616161),
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: iconSize, color: iconColor),
        const SizedBox(width: 6),
        Expanded(
          child: SupportText(
            text: text,
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: textColor,
            fontType: FontType.poppins,
            maxLines: maxLines,
            overflow: overflow,
          ),
        ),
      ],
    );
  }
}
