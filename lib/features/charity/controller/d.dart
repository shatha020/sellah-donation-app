// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:get/get.dart';

// import '../../bigpartners/screen/big_partners_screen.dart';

// class PartnersController extends GetxController {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   var partners = <Partner>[].obs;
//   var isLoading = true.obs;
//   var selectedFilter = 'all_partners'.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchPartners();
//   }

//   Future<void> fetchPartners() async {
//     try {
//       isLoading(true);
//       QuerySnapshot query = await _firestore.collection('partners').get();
//       partners.assignAll(query.docs.map((doc) => Partner.(doc)).toList());
//     } catch (e) {
//       Get.snackbar('error'.tr, 'fetch_partners_error'.tr);
//     } finally {
//       isLoading(false);
//     }
//   }

//   List<Partner> get filteredPartners {
//     if (selectedFilter.value == 'all_partners'.tr) return partners;
//     return partners.where((p) => p.type == selectedFilter.value).toList();
//   }
// }