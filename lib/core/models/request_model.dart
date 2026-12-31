import 'package:cloud_firestore/cloud_firestore.dart';
enum DonationType {
  money,
  clothes,
  food,
  furniture,
  devices,
  other,
}
// في ملف lib/models/donation_model.dart

class RequestDonationModel {
  final String? requestId; // معرّف الطلب
  final String? title; // عنوان الطلب
  final String? description; // وصف الطلب
  final String? category; // الفئة (مثل: ملابس، أثاث)
  final double? goalAmount; // المبلغ المطلوب
  final String? charityId; // معرّف الجمعية الخيرية
  final Timestamp? createdAt; // تاريخ الإنشاء
  final String? status; // حالة الطلب (مثال: open, completed)
  final String? location; // الموقع الجغرافي للطلب
  final String? pathImage;
  final int? quantity; 
  final String? receiveSet;
  final String? nameCharity;
  // الكمية المطلوبة (اختياري)
  // مسار الصورة (اختي

  RequestDonationModel({
     this.requestId,
     this.title,
     this.description,
     this.category,
     this.goalAmount,
     this.charityId,
     this.createdAt,
     this.status,
     this.location,
     this.pathImage,
    this.quantity,
    this.receiveSet,
    this.nameCharity,
  });

  // تحويل الـ JSON إلى موديل
  factory RequestDonationModel.fromMap(Map<String, dynamic> map, String id) {
    return RequestDonationModel(
      requestId: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      category: map['category'] ?? '',
      goalAmount: map['goalAmount'] ?? 0.0,
      charityId: map['charityId'] ?? '',
      createdAt: map['createdAt'],
      status: map['status'] ?? 'open',
      location: map['location'],
      pathImage: map['pathImage'],
      nameCharity: map['nameCharity'],
      quantity: map['quantity'] ?? 0,
      receiveSet: map['receiveSet'] ?? '',
      
    );
  }

  // تحويل الموديل إلى JSON
  Map<String, dynamic> toMap() {
    return {
      'requestId': requestId,
      'title': title,
      'description': description,
      'category': category,
      'goalAmount': goalAmount,
      'charityId': charityId,
      'createdAt': createdAt,
      'status': status,
      'location': location,
      'pathImage': pathImage,
      'nameCharity': nameCharity,
      'quantity': quantity,
      'receiveSet': receiveSet,
    };
  }

  // دالة toString() لعرض تفاصيل الكائن بشكل منظم
  @override
  String toString() {
    return 'RequestModel{requestId: $requestId, title: $title, description: $description, category: $category, goalAmount: $goalAmount, charityId: $charityId, createdAt: $createdAt, status: $status, location: $location}';
  }
}
