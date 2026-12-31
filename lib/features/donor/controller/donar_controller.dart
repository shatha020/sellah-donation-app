import 'package:get/get.dart';

import '../../../services/user_service.dart';

class DonarController extends GetxController {
  bool  isLoading = false;
  List<Map<String,String>> charityList = [];
  Future<void> getAllData() async {
    isLoading = true;
    try {
      final allCharity= await UserService.fetchDonations();
      charityList = allCharity.map((charity) => {'name': charity.name?.toString() ?? '', 'id': charity.userId ?? ''}).toList();
   
    }catch (_) {
    } finally {
      isLoading = false;
    }
    update();
   
  }
  @override
  void onInit() {
   
    getAllData();
    super.onInit();
  }
}
