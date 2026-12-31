import 'package:donate_app/core/models/donation_model.dart';
import 'package:get/get.dart';

import '../../../services/donation_service.dart';

class DonationController extends GetxController {
  RxBool isLoading=false.obs;
  RxList<DonationModel> allDonation = RxList<DonationModel>();

  Future<void> getAllData({bool filterByDonor = true}) async {
    try {
      isLoading.value=true;
      final donations = await DonationService.fetchDonations( filterByCharity: filterByDonor, isRequstNotNullId: false, all: true);
      allDonation.assignAll(donations);
    } on Exception catch (_) {
      // TODO
    }
    isLoading.value=false;
  }
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getAllData(filterByDonor: true);
  }
}
