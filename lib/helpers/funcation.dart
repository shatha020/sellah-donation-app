  import 'package:cloud_firestore/cloud_firestore.dart';

DateTime convertToDateTime(dynamic date) {
  if (date is Timestamp) {
    return date.toDate();
  } else if (date is DateTime) {
    return date;
  } else {
    return DateTime.now();
  }
}