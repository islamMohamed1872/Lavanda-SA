class Billing {
  String firstName;
  String lastName;
  String postcode;
  String phone;
  String city;
  String state;
  String address1;
  String address2;
  String country;

  Billing({
    required this.firstName,
    required this.lastName,
    required this.address1,
    required this.address2,
    required this.phone,
    required this.city,
    required this.country,
    required this.postcode,
    required this.state,
  });

  factory Billing.fromJson(Map<String, dynamic> json) {
    return Billing(
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      phone: json['phone'] ?? '',
      city: json['city'] ?? '',
      country: json['country'] ?? '',
      address1: json['address_1'] ?? '',
      address2: json['address_2'] ?? '',
      postcode: json['postcode'] ?? '',
      state: json['state'] ?? '',
    );
  }

  factory Billing.empty() =>
      Billing(firstName: '', lastName: '', phone: '', city: '', country: '', address1: '', address2: '', postcode: '', state: '');
  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'phone': phone,
      'city': city,
      'country': country,
      'address_1': address1,
      'address_2': address2,
      'postcode': postcode,
      'state': state,
    };
  }

}