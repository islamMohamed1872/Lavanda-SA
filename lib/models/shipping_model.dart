class Shipping {
  String firstName;
  String lastName;
  String address1;
  String address2;
  String phone;
  String state;
  String postcode;
  String city;
  String country;

  Shipping({
    required this.firstName,
    required this.lastName,
    required this.city,
    required this.country,
    required this.address1,
    required this.address2,
    required this.phone,
    required this.state,
    required this.postcode,
  });

  factory Shipping.fromJson(Map<String, dynamic> json) {
    return Shipping(
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      city: json['city'] ?? '',
      country: json['country'] ?? '',
      address1: json['address_1'] ?? '',
      address2: json['address_2'] ?? '',
      phone: json['phone'] ?? '',
      state: json['state'] ?? '',
      postcode: json['postcode'] ?? '',
    );
  }

  factory Shipping.empty() =>
      Shipping(firstName: '', lastName: '', city: '', country: '', address1: '', address2: '', phone: '', state: '', postcode: '');
  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'city': city,
      'country': country,
      'address_1': address1,
      'address_2': address2,
      'phone': phone,
      'state': state,
      'postcode': postcode,

    };
  }

}