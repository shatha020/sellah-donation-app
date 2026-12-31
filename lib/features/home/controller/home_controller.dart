import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/models/donation_model.dart';
import '../../../core/models/request_model.dart';
import '../../../services/donation_service.dart';
import '../../../services/request_service.dart';

class HomeController  extends GetxController{

   bool isLoading = false;
  final TextEditingController searchController = TextEditingController();
  List<RequestDonationModel> allRequestDonationModel = <RequestDonationModel>[];
  List<DonationModel> allDonationsModel = <DonationModel>[];
  int count=0;

  Future<void> fetchDonations({bool filterByCharity = true}) async {
    isLoading = true;
 
    try {
      final requestDonations = await RequestDonationService.fetchDonations(filterByCharity:false);
      final donations = await DonationService.fetchDonations(filterByCharity: filterByCharity,isRequstNotNullId: true,filterDonar: true);
      allRequestDonationModel.assignAll(requestDonations);
      allDonationsModel.assignAll(donations);
    } catch (e) {
      Get.snackbar('خطأ', '$e');
    }
       update();
    isLoading= false;
  }
  
  /// تحسب نسبة التبرعات المستلمة بالنسبة للكمية المطلوبة
  double getDonationProgressForRequest(String requestId) {

    final request = allRequestDonationModel.firstWhereOrNull((r) => r.requestId== requestId);
    if (request == null || request.quantity == 0) return 0;

    final receivedQuantity = allDonationsModel
        .where((donation) => donation.requestId == requestId)
        .fold(0, (sum, d) => sum + (d.itemCount ?? 0));
        count = receivedQuantity;
        // print((receivedQuantity / (request.quantity ?? 1)));
        

    return receivedQuantity / (request.quantity ?? 1);
  }

  @override
  void onInit() {
    super.onInit();
    fetchDonations(); // تحميل البيانات افتراضياً مع تصفية حسب الجمعية
  }

}