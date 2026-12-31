class  LocationUserModel {
  final String? city;
  final String? street;
  final String? unit;
 LocationUserModel({
     this.city,
     this.street,
     this.unit,
  });

  Map<String, dynamic> toMap() {
    return {
      'city': city,
      'street': street,
      'unit': unit,
  
    };
  }

  factory LocationUserModel.fromMap(Map<String, dynamic> map) {
    return LocationUserModel(
      city: map['city'] ?? '',
      street: map['street'] ?? '',
      unit: map['unit'] ?? '',
    );
  }
}
