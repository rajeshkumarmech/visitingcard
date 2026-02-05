import 'package:get/get.dart';
import 'package:visiting_card/Database/VisitingCard_DB.dart';

class SavedContactsController extends GetxController {
  final DBHelper dbHelper = DBHelper();

  RxList<Map<String, dynamic>> contacts =
      <Map<String, dynamic>>[].obs;

  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchContacts();
  }

  Future<void> fetchContacts() async {
    isLoading.value = true;
    final data = await dbHelper.getContacts();
    contacts.assignAll(data);
    isLoading.value = false;
  }
}
