import 'package:donate_app/core/models/donation_model.dart';
import 'package:get/get.dart';

import '../../../core/models/request_model.dart';
import '../../../services/donation_service.dart';
import '../../../services/request_service.dart';

class DashboardCharitController extends GetxController {
  RxBool isLoading = false.obs;
  List<RequestDonationModel> allRequestDonationModel = <RequestDonationModel>[];
  List<DonationModel> allDonationsModel = <DonationModel>[];
  int count=0;

  Future<void> fetchDonations({bool filterByCharity = true}) async {
    isLoading.value = true;
    update();
    try {
      final requestDonations = await RequestDonationService.fetchDonations(filterByCharity: filterByCharity);
      final donations = await DonationService.fetchDonations(filterByCharity: filterByCharity,isRequstNotNullId: true);
      allRequestDonationModel.assignAll(requestDonations);
      allDonationsModel.assignAll(donations);
    } catch (e) {
      Get.snackbar('خطأ', '$e');
    }
    isLoading.value = false;
  }
  
  /// تحسب نسبة التبرعات المستلمة بالنسبة للكمية المطلوبة
  double getDonationProgressForRequest(String requestId) {

    final request = allRequestDonationModel.firstWhereOrNull((r) => r.requestId== requestId);
    if (request == null || request.quantity == 0) return 0;

    final receivedQuantity = allDonationsModel
        .where((donation) => donation.requestId == requestId)
        .fold(0, (sum, d) => sum + (d.itemCount ?? 0));
      count = receivedQuantity;
        

    return receivedQuantity / (request.quantity ?? 1);
  }


  @override
  void onInit() {
    super.onInit();
    fetchDonations(filterByCharity: true); // تحميل البيانات افتراضياً مع تصفية حسب الجمعية
  }
}
