import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:donate_app/core/models/request_model.dart';
import 'package:donate_app/core/storage/app_storage.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../helpers/image_uploader_helper.dart';
import 'request_donation_controller.dart';

class AddRequestDonationController extends GetxController {
  late TextEditingController titleEditingController;
  late TextEditingController descriptionEditingController;
  late TextEditingController quentityEditingController;
  late TextEditingController receiveEditingController;

  String? selectedCategory;
  String? selecteStatus;
  final RxBool isLoading = false.obs;

  String? imageUrl;
  XFile? imageFile;
  bool isSelectImage = false;

  void initData({RequestDonationModel? requestDonationModel}) {
    titleEditingController.text = requestDonationModel?.title ?? '';
    descriptionEditingController.text = requestDonationModel?.description ?? '';
    quentityEditingController.text = (requestDonationModel?.quantity ?? 0).toString();
    receiveEditingController.text = requestDonationModel?.receiveSet ?? '';
    selectedCategory = requestDonationModel?.category ?? 'مال';
    selecteStatus = requestDonationModel?.status ?? 'Open';
    imageUrl = requestDonationModel?.pathImage;
  }

  Future<void> addRequestWithModel() async {
    try {
      isLoading.value = true;

      if (imageFile != null) {
        final file = File(imageFile!.path);
        imageUrl = await ImageUploadHelper.uploadImageToFirebase(file);
      }

      final newRequest = RequestDonationModel(
        title: titleEditingController.text.trim(),
        description: descriptionEditingController.text.trim(),
        quantity: int.tryParse(quentityEditingController.text.trim()) ?? 0,
        receiveSet: receiveEditingController.text.trim(),
        category: selectedCategory,
        nameCharity: AppStorage.getUserName(),
        charityId: AppStorage.getUserId(),
        status: selecteStatus ?? "Open",
        pathImage: imageUrl,
      );

      await FirebaseFirestore.instance
          .collection('requests')
          .add(newRequest.toMap());
      
      RequestDonationController controller=Get.find();
      controller.fetchDonations();
      Get.back();
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ أثناء إرسال الطلب: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateRequestInFirebaseWithModel(RequestDonationModel model) async {
    if (model.requestId == null) {
      Get.snackbar('خطأ', 'لا يمكن تعديل الطلب بدون معرف المستند (id)');
      return;
    }

    try {
      isLoading.value = true;

      if (imageFile != null) {
        final file = File(imageFile!.path);
        imageUrl = await ImageUploadHelper.uploadImageToFirebase(file);
      }

      final updatedRequest = RequestDonationModel(
        title: titleEditingController.text.trim(),
        description: descriptionEditingController.text.trim(),
        quantity: int.tryParse(quentityEditingController.text.trim()) ?? 0,
        receiveSet: receiveEditingController.text.trim(),
        category: selectedCategory,
        nameCharity: AppStorage.getUserName(),
        charityId: AppStorage.getUserId(),
        status: selecteStatus,

      );

      await FirebaseFirestore.instance
          .collection('requests')
          .doc(model.requestId)
          .update(updatedRequest.toMap());
      RequestDonationController controller=Get.find();
      controller.fetchDonations();
      Get.back();
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ أثناء تعديل الطلب: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickImage() async {
    imageFile = await ImagePickerHelper.pickImage();

    if (imageFile != null) {
      imageUrl = imageFile!.path;
      isSelectImage = true;
    } else {
      isSelectImage = false;
    }

    update();
  }

  @override
  void onInit() {
    super.onInit();
    titleEditingController = TextEditingController();
    descriptionEditingController = TextEditingController();
    quentityEditingController = TextEditingController();
    receiveEditingController = TextEditingController();
  }

  @override
  void dispose() {
    titleEditingController.dispose();
    descriptionEditingController.dispose();
    quentityEditingController.dispose();
    receiveEditingController.dispose();
    super.dispose();
  }
}
