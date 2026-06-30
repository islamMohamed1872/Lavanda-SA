class OrderModel {
  final int id;
  String status;
  final String currency;
  final String total;
  final String totalTax;
  final String shippingTotal;
  final String discountTotal;
  final DateTime dateCreated;
  final OrderBilling billing;
  final OrderShipping shipping;
  final List<OrderItem> items;
  final List<ShippingLine> shippingLines;
  final bool needsPayment;
  final String paymentMethodTitle;
  final String paymentUrl;
  final List<OrderCoupon> coupons;

  OrderModel({
    required this.id,
    required this.status,
    required this.currency,
    required this.total,
    required this.shippingTotal,
    required this.discountTotal,
    required this.dateCreated,
    required this.billing,
    required this.shipping,
    required this.items,
    required this.shippingLines,
    required this.needsPayment,
    required this.paymentMethodTitle,
    required this.coupons,
    required this.paymentUrl,
    required this.totalTax,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      status: json['status'],
      currency: json['currency'],
      total: json['total'],
      totalTax: json['total_tax'],
      shippingTotal: json['shipping_total'],
      discountTotal: json['discount_total'],
      dateCreated: DateTime.parse(json['date_created']),
      billing: OrderBilling.fromJson(json['billing']),
      shipping: OrderShipping.fromJson(json['shipping']),
      items: (json['line_items'] as List)
          .map((e) => OrderItem.fromJson(e))
          .toList(),
      shippingLines: (json['shipping_lines'] as List)
          .map((e) => ShippingLine.fromJson(e))
          .toList(),
      needsPayment: json['needs_payment'],
      paymentMethodTitle: json['payment_method_title'],
      paymentUrl: json['payment_url'],
      coupons: (json['coupon_lines'] as List? ?? [])
          .map((e) => OrderCoupon.fromJson(e))
          .toList(),
    );
  }
}

class OrderItem {
  final int id;
  final String name;
  final int quantity;
  final String total;
  final String subTotal;
  final String price;
  final String image;

  OrderItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.total,
    required this.price,
    required this.image,
    required this.subTotal,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'],
      name: json['name'],
      quantity: json['quantity'],
      total: json['total'],
      subTotal: json['subtotal'],
      price: json['price'].toString(),
      image: json['image']?['src'] ?? '',
    );
  }
}

class OrderBilling {
  final String firstName;
  final String lastName;
  final String city;
  final String country;
  final String address1;
  final String address2;
  final String phone;
  final String postCode;
  final String state;
  final String email;

  OrderBilling({
    required this.firstName,
    required this.lastName,
    required this.city,
    required this.address1,
    required this.address2,
    required this.phone,
    required this.email,
    required this.postCode,
    required this.state,
    required this.country,
  });

  factory OrderBilling.fromJson(Map<String, dynamic> json) {
    return OrderBilling(
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      city: json['city'] ?? '',
      address1: json['address_1'] ?? '',
      address2: json['address_2'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      postCode: json['postCode'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
    );
  }
}

class OrderShipping {
  final String firstName;
  final String lastName;
  final String city;
  final String address1;
  final String address2;
  final String postCode;
  final String state;
  final String country;
  final String phone;

  OrderShipping({
    required this.firstName,
    required this.lastName,
    required this.city,
    required this.address1,
    required this.phone,
    required this.postCode,
    required this.state,
    required this.country,
    required this.address2,
  });

  factory OrderShipping.fromJson(Map<String, dynamic> json) {
    return OrderShipping(
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      city: json['city'] ?? '',
      address1: json['address_1'] ?? '',
      phone: json['phone'] ?? '',
      postCode: json['postCode'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
      address2: json['address_2'] ?? '',
    );
  }
}

class ShippingLine {
  final String methodTitle;
  final String total;

  ShippingLine({
    required this.methodTitle,
    required this.total,
  });

  factory ShippingLine.fromJson(Map<String, dynamic> json) {
    return ShippingLine(
      methodTitle: json['method_title'],
      total: json['total'],
    );
  }
}

class OrderCoupon {
  final int id;
  final String code;
  final String discount;
  final String discountTax;
  final String discountType;
  final double nominalAmount;
  final bool freeShipping;

  OrderCoupon({
    required this.id,
    required this.code,
    required this.discount,
    required this.discountTax,
    required this.discountType,
    required this.nominalAmount,
    required this.freeShipping,
  });

  factory OrderCoupon.fromJson(Map<String, dynamic> json) {
    return OrderCoupon(
      id: json['id'],
      code: json['code'] ?? '',
      discount: json['discount'] ?? '0',
      discountTax: json['discount_tax'] ?? '0',
      discountType: json['discount_type'] ?? '',
      nominalAmount:
      (json['nominal_amount'] is num)
          ? (json['nominal_amount'] as num).toDouble()
          : 0.0,
      freeShipping: json['free_shipping'] ?? false,
    );
  }
}

