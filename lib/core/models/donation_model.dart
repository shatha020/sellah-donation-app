import 'package:cloud_firestore/cloud_firestore.dart';
import 'location_user_model.dart';

class DonationModel {
  final String? id; // معرّف التبرع
   double? amount; // المبلغ المتبرع به
   String? category; // الفئة (مثل: أثاث، أجهزة، ملابس)
  final String? requestId; // معرّف الطلب المرتبط
  final String? charityId; // معرّف الجمعية الخيرية
  final String? userId; // معرّف المستخدم
  String? status; // الحالة (مثل: open)
  final Timestamp? createdAt; // تاريخ التبرع
  final String? donationType; // نوع التبرع (مثل: item, money)
  int? itemCount; // عدد العناصر في حال كان التبرع عبارة عن أشياء
  final String? description; // وصف التبرع
  final String? deliveryStatus; // حالة التسليم (مثل: pending)
   Timestamp? deliveryDate; // تاريخ التسليم
  final String? deliveryTime; // وقت التسليم
  final LocationUserModel? deliveryLocation; // مكان التسليم
  final Timestamp? donationDate; // تاريخ التبرع
  final String? donorName; // اسم المتبرع
  final String? itemImageUrl; // رابط صورة العنصر
  final String? notes; // ملاحظات
  final String? itemName; // اسم العنصر في حالة التبرع بالأشياء
   String? deliveryMethod; // طريقة التسليم (مثل: توصيل أو استلام)
  final LocationUserModel? locationUserModel; 
  final String?charityName;
  // الموقع المرتبط بالمتبرع أو التسليم

  DonationModel({
    this.id,
    this.amount,
    this.category,
    this.requestId,
    this.charityId,
    this.userId,
    this.status,
    this.createdAt,
    this.donationType,
    this.itemCount,
    this.description,
    this.deliveryStatus,
    this.deliveryDate,
    this.deliveryTime,
    this.deliveryLocation,
    this.donationDate,
    this.donorName,
    this.itemImageUrl,
    this.notes,
    this.itemName,
    this.deliveryMethod,
    this.locationUserModel,
    this.charityName,
  });

  // تحويل الـ JSON إلى موديل
  factory DonationModel.fromMap(Map<String, dynamic> map, String id) {
    return DonationModel(
      id: id,
      amount: map['amount'] ?? 0.0,
      category: map['category'] ?? '',
      requestId: map['requestId'] ?? '',
      charityId: map['charityId'] ?? '',
      userId: map['userId'] ?? '',
      status: map['status'] ?? 'open',
      createdAt: map['createdAt'] ?? Timestamp.fromDate(DateTime.now()),
      donationType: map['donationType'] ?? '',
      itemCount: map['itemCount'] ?? 0,
      description: map['description'] ?? '',
      deliveryStatus: map['deliveryStatus'] ?? 'pending',
      deliveryDate: map['deliveryDate'] ?? Timestamp.fromDate(DateTime.now()),
      deliveryTime: map['deliveryTime'] ?? '',
      deliveryLocation: map['deliveryLocation'] != null ? LocationUserModel.fromMap(map['deliveryLocation']) : null,
      donationDate: map['donationDate']?? Timestamp.fromDate(DateTime.now()),
      donorName: map['donorName']??'',
      itemImageUrl: map['itemImageUrl']??' ',
      notes: map['notes']?? '',
      itemName: map['itemName']??'',
      deliveryMethod: map['deliveryMethod']??' ',
      locationUserModel: map['locationUserModel'] != null ? LocationUserModel.fromMap(map['locationUserModel']) : null,
      charityName: map['charityName'],
    
    );
  }

  // تحويل الموديل إلى JSON
  Map<String, dynamic> toMap() {
    return {
      'amount': amount,
      'category': category,
      'requestId': requestId,
      'charityId': charityId,
      'userId': userId,
      'status': status,
      'createdAt': createdAt,
      'donationType': donationType,
      'itemCount': itemCount,
      'description': description,
      'deliveryStatus': deliveryStatus,
      'deliveryDate': deliveryDate,
      'deliveryTime': deliveryTime,
      'deliveryLocation': deliveryLocation?.toMap(),
      'donationDate': donationDate,
      'donorName': donorName,
      'itemImageUrl': itemImageUrl,
      'notes': notes,
      'itemName': itemName,
      'deliveryMethod': deliveryMethod,
      'locationUserModel': locationUserModel?.toMap(),
      
    };
  }

  // دالة toString() لعرض تفاصيل الكائن بشكل منظم
  @override
  String toString() {
    return 'DonationModel{id: $id, amount: $amount, category: $category, requestId: $requestId, charityId: $charityId, userId: $userId, status: $status, createdAt: $createdAt, donationType: $donationType, itemCount: $itemCount, description: $description, deliveryStatus: $deliveryStatus, deliveryDate: $deliveryDate, deliveryTime: $deliveryTime, deliveryLocation: $deliveryLocation, donationDate: $donationDate, donorName: $donorName, itemImageUrl: $itemImageUrl, notes: $notes, itemName: $itemName, deliveryMethod: $deliveryMethod, locationUserModel: $locationUserModel}';
  }
}
