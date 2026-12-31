import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:donate_app/core/models/donation_model.dart';

import '../core/storage/app_storage.dart';


class DonationService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// جلب التبرعات من Firebase، مع إمكانية التصفية حسب الجمعية
  static Future<List<DonationModel>> fetchDonations({bool filterByCharity = true,bool isRequstNotNullId=false,bool filterDonar=false,bool all=false}) async {
    try {
      Query query = _db.collection('donations');


      if (filterByCharity) {

        final String? userId = AppStorage.getUserId();
        print(userId);
        if (userId != null) {

          if(isRequstNotNullId){

            if(filterDonar){
             query = query.where('requestId', isNotEqualTo: null)
             
            .where('userId', isEqualTo: userId);

            }
            else{
             query = query.where('requestId', isNotEqualTo: null)
            .where('charityId', isEqualTo: userId);

            }

          }else if(all){
              query = query.where('userId', isEqualTo: userId);
          }
          else {
            query = query.where('charityId', isEqualTo: userId);
          }
        }

      }


      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => DonationModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      throw Exception("حدث خطأ أثناء تحميل التبرعات: $e");
    }
  }

  /// تحديث تبرع
  static Future<void> updateDonation(String donationId, Map<String, dynamic> data) async {
    try {
      await _db.collection('donations').doc(donationId).update(data);
    } catch (e) {
      throw Exception("فشل تحديث التبرع: $e");
    }
  }

  /// حذف تبرع
  static Future<void> deleteDonation(String donationId) async {
    try {
      await _db.collection('donations').doc(donationId).delete();
    } catch (e) {
      throw Exception("فشل حذف التبرع: $e");
    }
  }
}
