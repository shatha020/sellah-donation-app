// lib/core/services/request_donation_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';

import '../core/models/request_model.dart';
import '../core/storage/app_storage.dart';

class RequestDonationService  {
  static Future<List<RequestDonationModel>> fetchDonations({bool filterByCharity = true}) async {
    try {
      Query query = FirebaseFirestore.instance.collection('requests');

      if (filterByCharity) {
        final userId = AppStorage.getUserId();
        if (userId != null) {
          query = query.where('charityId', isEqualTo: userId)
          .where('status',isEqualTo: 'Open');
        }
      }

      final snapshot = await query.get();
          final donations = snapshot.docs
          .map((doc) => RequestDonationModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
          print("object::::::::::::::::::::::::::::::ddddddddd End FatchDonations ${donations.length} :::::::::::::::::::::::::::::::::::");
      return donations;
    } catch (e) {
      throw Exception("حدث خطأ أثناء تحميل البيانات: $e");
    }
  }
}
