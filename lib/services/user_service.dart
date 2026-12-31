import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:donate_app/core/models/user_model.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class UserService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static Future<List<UserModel>> fetchDonations() async {
    try {
      Query query = _db.collection('users');

      query = query.where('userType', isEqualTo: 'charity');

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) =>
              UserModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      throw Exception("حدث خطأ أثناء تحميل التبرعات: $e");
    }
  }

  // إضافة مستخدم جديد
  Future<void> addUser(UserModel user) async {
    try {
      await _db.collection('users').doc(user.userId).set(user.toMap());
    } catch (e) {
    }
  }

  // جلب المستخدم باستخدام البريد الإلكتروني
  Future<UserModel?> getUserByEmail(String email) async {
    try {
      QuerySnapshot snapshot =
          await _db.collection('users').where('email', isEqualTo: email).get();
      if (snapshot.docs.isEmpty) {
        return null;
      }
      return UserModel.fromMap(
          snapshot.docs[0].data() as Map<String, dynamic>, snapshot.docs[0].id);
    } catch (e) {
      print("Error getting user: $e");
      return null;
    }
  }

  // جلب جميع المستخدمين
  Future<List<UserModel>> getAllUsers() async {
    try {
      QuerySnapshot snapshot = await _db.collection('users').get();
      return snapshot.docs
          .map((doc) =>
              UserModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      print("Error getting users: $e");
      return [];
    }
  }

  Future<String?> getDeviceToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    return token;
  }

  Future<void> saveUserTokenToFirestore(String userId) async {
    String? token = await getDeviceToken();
    if (token != null) {
        await _db.collection('users').doc(userId).update({
        'fcmToken': token,
      });
    }
  }
}
