// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:donate_app/core/storage/app_storage.dart';
// import 'package:flutter/widgets.dart';
// import 'package:get/get.dart';

// import '../../../core/models/request_model.dart';

// class RequestDonationController extends GetxController {
//   bool isLoading = false;
//   final TextEditingController searchController = TextEditingController();
//   final RxBool showActiveDonations = true.obs;
//   String? statusDonations = 'All';
//   final List<RequestDonationModel> allDonationModel =
//       <RequestDonationModel>[].obs;

//   String filterCategory = 'All';

//   void onChange(String value) {
//     searchController.text = value;
//     update();
//   }

//   Future<void> updateStatusDonation(String requestId, String newStatus) async {
//     try {
//       isLoading=true;
//       await FirebaseFirestore.instance
//           .collection('requests')
//           .doc(requestId)
//           .update({'status': newStatus});
//     } catch (e) {
//       print(e);
//     }
//     isLoading=false;
//     fetchDonations();
//   }

//   List<RequestDonationModel> get filteredDonations {
//     final hasSearch = searchController.text.trim().isNotEmpty;
//     final hasCategoryFilter = statusDonations != 'All';
//     if (!hasSearch && !hasCategoryFilter) {
//       return allDonationModel;
//     }

//     final searchText = searchController.text.toLowerCase();

//     return allDonationModel.where((donation) {
//       final matchesSearch =
//           donation.category?.toLowerCase().contains(searchText) == true ||
//               donation.title?.contains(searchText) == true ||
//               donation.description?.toLowerCase().contains(searchText) == true;

//       final matchesStatus = showActiveDonations.value
//           ? donation.status == statusDonations
//           : donation.status == "All";

//       final matchesCategory =
//           statusDonations == 'All' || donation.status == statusDonations;

//       return (hasSearch ? matchesSearch : true) &&
//           matchesStatus &&
//           (hasCategoryFilter ? matchesCategory : true);
//     }).toList();
//   }

//   /// جلب التبرعات من Firestore حسب المستخدم الحالي
//   Future<void> fetchDonations() async {
//     print(
//         ":::::::::::::::::::::::::::::: Start FatchDonations :::::::::::::::::::::::::::::::::::");
//     isLoading = true;
//     try {
//       final snapshot = await FirebaseFirestore.instance
//           .collection('requests')
//           .where('charityId', isEqualTo: AppStorage.getUserId())
//           .get();

//       final donations = snapshot.docs
//           .map((doc) => RequestDonationModel.fromMap(doc.data(), doc.id))
//           .toList();

//       allDonationModel.assignAll(donations);
//       print(
//           ":::::::::::::::::::::::::::::: End FatchDonations :::::::::::::::::::::::::::::::::::");
//     } catch (e) {
//       Get.snackbar('خطأ', 'حدث خطأ أثناء تحميل البيانات: $e');
//     }
//     isLoading = false;
//     update();
//   }

//   @override
//   void onInit() {
//     super.onInit();
//     fetchDonations(); // تحميل البيانات تلقائيًا عند تشغيل الكنترولر
//   }

//   @override
//   void dispose() {
//     searchController.dispose();
//     super.dispose();
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:donate_app/services/donation_service.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../../core/models/donation_model.dart';
import '../../../core/models/request_model.dart';
import '../../../services/request_service.dart';

class RequestDonationController extends GetxController {
  bool isLoading = false;
  final TextEditingController searchController = TextEditingController();
  final RxBool showActiveDonations = true.obs;
  String? statusDonations = 'All';
  List<RequestDonationModel> allDonationModel = <RequestDonationModel>[];
  List<DonationModel> allDonations=[];

  List<String> countDonations = <String>[];

  String filterCategory = 'All';

  void onChange(String value) {
    searchController.text = value;
    update();
  }

  Future<void> updateStatusDonation(String requestId, String newStatus) async {
    try {
      isLoading = true;
      await FirebaseFirestore.instance
          .collection('requests')
          .doc(requestId)
          .update({'status': newStatus});
    } catch (e) {
      // print(e);
    }
    isLoading = false;
    fetchDonations(); // تحديث القائمة بعد التعديل
  }

  List<RequestDonationModel> get filteredDonations {
    final hasSearch = searchController.text.trim().isNotEmpty;
    final hasCategoryFilter = statusDonations != 'All';

    if (!hasSearch && !hasCategoryFilter) {
      return allDonationModel;
    }

    final searchText = searchController.text.toLowerCase();

    return allDonationModel.where((donation) {
      final matchesSearch =
          donation.category?.toLowerCase().contains(searchText) == true ||
          donation.title?.toLowerCase().contains(searchText) == true ||
          donation.description?.toLowerCase().contains(searchText) == true;

      final matchesCategory =
          statusDonations == 'All' || donation.status == statusDonations;

      return (hasSearch ? matchesSearch : true) && matchesCategory;
    }).toList();
  }

  /// جلب التبرعات من خلال الخدمة
  Future<void> fetchDonations({bool filterByCharity = true}) async {
    isLoading = true;
    try {
      
     final donations = await DonationService.fetchDonations(
          filterByCharity: filterByCharity, isRequstNotNullId: true);
      final reqDonations = await RequestDonationService.fetchDonations(
        filterByCharity: filterByCharity,
      );
      allDonationModel.assignAll(reqDonations);
      allDonations.assignAll(donations);
      
    } catch (e) {
      Get.snackbar('خطأ', '$e');
    }

    isLoading = false;
    update();
  }
  
  
 

  @override
  void onInit() {
    super.onInit();
    fetchDonations(); // تحميل البيانات افتراضياً مع تصفية حسب الجمعية
  }

  @override
  void dispose() {
    searchController.dispose();
    allDonationModel.clear(); // Clear the list when disposing
    super.dispose();
  }
}
