import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String? userId; // معرّف المستخدم
  final String? name; // اسم المستخدم
  final String? email; // البريد الإلكتروني للمستخدم
  final String? phoneNumber; // رقم الهاتف
  final String? address; // عنوان المستخدم
  final String? location; // الموقع الجغرافي للمستخدم
  final Timestamp? createdAt; // تاريخ الإنشاء
  final String? userType; // نوع المستخدم (مثال: donor, charity)
  final String? password;
  String? fcmToken;
  final String?description; // توكن Firebase Cloud Messaging

  UserModel({
     this.userId,
     this.name,
     this.email,
     this.phoneNumber,
     this.address,
     this.location,
     this.createdAt,
     this.userType,
     this.password,
     this.fcmToken,
     this.description,
  });

  // تحويل الـ JSON إلى موديل
  factory UserModel.fromMap(Map<String, dynamic> map,[String? id]) {
    return UserModel(
      userId: id,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      address: map['address'] ?? '',
      location: map['location'],
      createdAt: map['createdAt'],
      userType: map['userType'] ?? 'donor',
      fcmToken: map['fcmToken'],
      description: map['description'] // افتراض أن المستخدم سيكون متبرع بشكل افتراضي
    );
  }

  // تحويل الموديل إلى JSON
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'address': address,
      'location': location,
      'createdAt': createdAt,
      'userType': userType,
      'fcmToken': fcmToken,
      'description':description,
    };
  }

  // دالة toString() لعرض تفاصيل الكائن بشكل منظم
  @override
  String toString() {
    return 'UserModel{userId: $userId, name: $name, email: $email, phoneNumber: $phoneNumber, address: $address, location: $location, createdAt: $createdAt, userType: $userType}';
  }
}
