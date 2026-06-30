class CartModel {
  final List<CartItem> items;
  final CartTotals totals;
  final int itemsCount;
  final bool needsPayment;
  final bool needsShipping;
  final List<String> paymentMethods;

  final List<CartCouponModel> coupons;
  final List<FeeModel> fees;
  final List<ShippingPackageModel> shippingPackages;
  final List<dynamic> crossSells;
  final List<dynamic> errors;

  final Address billingAddress;
  final Address shippingAddress;

  CartModel({
    required this.items,
    required this.totals,
    required this.itemsCount,
    required this.needsPayment,
    required this.needsShipping,
    required this.paymentMethods,
    required this.coupons,
    required this.fees,
    required this.shippingPackages,
    required this.crossSells,
    required this.errors,
    required this.billingAddress,
    required this.shippingAddress,
  });

  factory CartModel.fromJson(Map<dynamic, dynamic> json) {
    return CartModel(
      items: (json['items'] as List? ?? [])
          .map((e) => CartItem.fromJson(e))
          .toList(),

      totals: CartTotals.fromJson(json['totals'] ?? {}),

      itemsCount: json['items_count'] ?? 0,
      needsPayment: json['needs_payment'] ?? false,
      needsShipping: json['needs_shipping'] ?? false,

      paymentMethods: List<String>.from(json['payment_methods'] ?? []),

      coupons: (json['coupons'] as List? ?? [])
          .map((e) => CartCouponModel.fromJson(e))
          .toList(),

      fees: (json['fees'] as List? ?? [])
          .map((e) => FeeModel.fromJson(e))
          .toList(),

      shippingPackages: (json['shipping_rates'] as List? ?? [])
          .map((e) => ShippingPackageModel.fromJson(e))
          .toList(),
      crossSells: json['cross_sells'] ?? [],
      errors: json['errors'] ?? [],

      billingAddress: Address.fromJson(json['billing_address'] ?? {}),
      shippingAddress: Address.fromJson(json['shipping_address'] ?? {}),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "items": items.map((e) => e.toJson()).toList(),
      "totals": totals.toJson(),
      "items_count": itemsCount,
      "needs_payment": needsPayment,
      "needs_shipping": needsShipping,
      "payment_methods": paymentMethods,
      "coupons": coupons.map((e) => e.toJson()).toList(),
      "fees": fees.map((e) => e.toJson()).toList(),
      "shipping_rates": shippingPackages.map((e) => e.toJson()).toList(),
      "cross_sells": crossSells,
      "errors": errors,
      "billing_address": billingAddress.toJson(),
      "shipping_address": shippingAddress.toJson(),
    };
  }
  CartModel copyWith({
    Address? billingAddress,
    Address? shippingAddress,
    List<CartCouponModel>? coupon,
    CartTotals? totals
  }) {
    return CartModel(
      items: items,
      totals: totals??this.totals,
      itemsCount: itemsCount,
      needsPayment: needsPayment,
      needsShipping: needsShipping,
      paymentMethods: paymentMethods,
      coupons:coupon?? coupons,
      fees: fees,
      shippingPackages: shippingPackages,
      crossSells: crossSells,
      errors: errors,
      billingAddress: billingAddress ?? this.billingAddress,
      shippingAddress: shippingAddress ?? this.shippingAddress,
    );
  }


}

class CartItem {
  final String key;
  final int id;
  final String name;
  final int quantity;
  final String price;
  final String image;
  final TotalsModel totals;

  CartItem({
    required this.key,
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
    required this.image,
    required this.totals,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      key: json['key'] ?? '',
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? 0,
      price: json['prices']?['price']?.toString()
          ?? json['price']?.toString()
          ?? "0",
      image: (json['images'] is List && json['images'].isNotEmpty)
          ? json['images'][0]['src']
          : json['image'] ?? '',

      totals: TotalsModel.fromJson(json['totals'] ?? {}),
    );
  }



  Map<String, dynamic> toJson() {
    return {
      "key": key,
      "id": id,
      "name": name,
      "quantity": quantity,
      "price": price,
      "image": image,
      "totals": totals.toJson(),
    };
  }

}


class QuantityLimits {
  final int minimum;
  final int maximum;
  final int multipleOf;
  final bool editable;

  QuantityLimits({
    required this.minimum,
    required this.maximum,
    required this.multipleOf,
    required this.editable,
  });

  factory QuantityLimits.fromJson(Map<String, dynamic> json) {
    return QuantityLimits(
      minimum: json['minimum'] ?? 1,
      maximum: json['maximum'] ?? 9999,
      multipleOf: json['multiple_of'] ?? 1,
      editable: json['editable'] ?? true,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "minimum": minimum,
      "maximum": maximum,
      "multiple_of": multipleOf,
      "editable": editable,
    };
  }

}


class CartTotals {
  String totalPrice;
  final String totalItems;
  final String totalTax;
  final String totalShipping;
  final String totalDiscount;
  final String currencyCode;

  CartTotals( {
    required this.totalDiscount,
    required this.totalPrice,
    required this.totalItems,
    required this.currencyCode,
    required this.totalShipping,
    required this.totalTax,
  });

  factory CartTotals.fromJson(Map<String, dynamic> json) {
    return CartTotals(
      totalDiscount: json['total_discount'] ?? "0",
      totalPrice: json['total_price'] ?? "0",
      totalItems: json['total_items'] ?? "0",
      currencyCode: json['currency_code'] ?? "",
      totalShipping: json['total_shipping']??"",
      totalTax: json['total_tax']??"",
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "total_price": totalPrice,
      "total_items": totalItems,
      "currency_code": currencyCode,
      "total_discount" : totalDiscount,
      "total_shipping" : totalShipping,
      "total_tax" : totalTax,
    };
  }

}

class Address {
  final String firstName;
  final String lastName;
  final String phone;
  final String city;
  final String address1;
  final String address2;
  final String postCode;
  final String country;
  final String state;
  final String email;

  Address({
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.city,
    required this.address1,
    required this.address2,
    required this.postCode,
    required this.country,
    required this.state,
    required this.email,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      phone: json['phone'] ?? '',
      city: json['city'] ?? '',
      address1: json['address_1'] ?? '',
      address2: json['address_2'] ?? '',
      postCode: json['postcode'] ?? '',
      country: json['country'] ?? '',
      state: json['state'] ?? '',
      email: json['email']??'',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "first_name": firstName,
      "last_name": lastName,
      "phone": phone,
      "city": city,
      "address_1": address1,
      "address_2": address2,
      "post_code": postCode,
      "country": country,
      "state": state,
      "email" :email
    };
  }

}

class TotalsModel {
  final String lineSubtotal;
  final String lineSubtotalTax;
  final String lineTotal;
  final String lineTotalTax;
  final String currencyCode;
  final String currencySymbol;
  final int currencyMinorUnit;
  final String currencyDecimalSeparator;
  final String currencyThousandSeparator;
  final String currencyPrefix;
  final String currencySuffix;

  TotalsModel({
    required this.lineSubtotal,
    required this.lineSubtotalTax,
    required this.lineTotal,
    required this.lineTotalTax,
    required this.currencyCode,
    required this.currencySymbol,
    required this.currencyMinorUnit,
    required this.currencyDecimalSeparator,
    required this.currencyThousandSeparator,
    required this.currencyPrefix,
    required this.currencySuffix,
  });

  factory TotalsModel.fromJson(Map<String, dynamic> json) {
    return TotalsModel(
      lineSubtotal: json['line_subtotal'] ?? '0',
      lineSubtotalTax: json['line_subtotal_tax'] ?? '0',
      lineTotal: json['line_total'] ?? '0',
      lineTotalTax: json['line_total_tax'] ?? '0',
      currencyCode: json['currency_code'] ?? '',
      currencySymbol: json['currency_symbol'] ?? '',
      currencyMinorUnit: json['currency_minor_unit'] ?? 0,
      currencyDecimalSeparator: json['currency_decimal_separator'] ?? '.',
      currencyThousandSeparator: json['currency_thousand_separator'] ?? ',',
      currencyPrefix: json['currency_prefix'] ?? '',
      currencySuffix: json['currency_suffix'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "line_subtotal": lineSubtotal,
      "line_subtotal_tax": lineSubtotalTax,
      "line_total": lineTotal,
      "line_total_tax": lineTotalTax,
      "currency_code": currencyCode,
      "currency_symbol": currencySymbol,
      "currency_minor_unit": currencyMinorUnit,
      "currency_decimal_separator": currencyDecimalSeparator,
      "currency_thousand_separator": currencyThousandSeparator,
      "currency_prefix": currencyPrefix,
      "currency_suffix": currencySuffix,
    };
  }

}

class CartCouponModel {
  final String code;
  final String discount;

  CartCouponModel({
    required this.code,
    required this.discount,
  });

  factory CartCouponModel.fromJson(Map<String, dynamic> json) {
    print(json);
    return CartCouponModel(
      code: json['code'] ?? '',
      discount: json['totals']?['total_discount'] ?? '0',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "code": code,
      "discount": discount,
    };
  }

}

class FeeModel {
  final String name;
  final String total;

  FeeModel({
    required this.name,
    required this.total,
  });

  factory FeeModel.fromJson(Map<String, dynamic> json) {
    return FeeModel(
      name: json['name'] ?? '',
      total: json['totals']?['total'] ?? '0',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "total": total,
    };
  }

}
class ShippingPackageModel {
  final int packageId;
  final String name;
  final Address destination;
  final List<ShippingPackageItem> items;
  final List<ShippingRateModel> shippingRates;

  ShippingPackageModel({
    required this.packageId,
    required this.name,
    required this.destination,
    required this.items,
    required this.shippingRates,
  });

  factory ShippingPackageModel.fromJson(Map<String, dynamic> json) {
    return ShippingPackageModel(
      packageId: json['package_id'] ?? 0,
      name: json['name'] ?? '',
      destination: Address.fromJson(json['destination'] ?? {}),
      items: (json['items'] as List? ?? [])
          .map((e) => ShippingPackageItem.fromJson(e))
          .toList(),
      shippingRates: (json['shipping_rates'] as List? ?? [])
          .map((e) => ShippingRateModel.fromJson(e))
          .toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "package_id": packageId,
      "name": name,
      "destination": destination.toJson(),
      "items": items.map((e) => e.toJson()).toList(),
      "shipping_rates": shippingRates.map((e) => e.toJson()).toList(),
    };
  }
}

class ShippingPackageItem {
  final String key;
  final String name;
  final int quantity;

  ShippingPackageItem({
    required this.key,
    required this.name,
    required this.quantity,
  });

  factory ShippingPackageItem.fromJson(Map<String, dynamic> json) {
    return ShippingPackageItem(
      key: json['key'] ?? '',
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? 0,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "key": key,
      "name": name,
      "quantity": quantity,
    };
  }
}



class ShippingRateModel {
  final String rateId;
  final String name;
  final String description;
  final String deliveryTime;
  final String price;
  final String taxes;
  final int instanceId;
  final String methodId;
  final List<ShippingRateMetaData> metaData;
  final bool selected;

  final String currencyCode;
  final String currencySymbol;
  final int currencyMinorUnit;
  final String currencyDecimalSeparator;
  final String currencyThousandSeparator;
  final String currencyPrefix;
  final String currencySuffix;

  ShippingRateModel({
    required this.rateId,
    required this.name,
    required this.description,
    required this.deliveryTime,
    required this.price,
    required this.taxes,
    required this.instanceId,
    required this.methodId,
    required this.metaData,
    required this.selected,
    required this.currencyCode,
    required this.currencySymbol,
    required this.currencyMinorUnit,
    required this.currencyDecimalSeparator,
    required this.currencyThousandSeparator,
    required this.currencyPrefix,
    required this.currencySuffix,
  });

  factory ShippingRateModel.fromJson(Map<String, dynamic> json) {
    print("ShippingRateModel");
    print(json['rate_id']);
    return ShippingRateModel(
      rateId: json['rate_id']?.toString() ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      deliveryTime: json['delivery_time'] ?? '',
      price: json['price']?.toString() ?? '0',
      taxes: json['taxes']?.toString() ?? '0',
      instanceId: json['instance_id'] ?? 0,
      methodId: json['method_id'] ?? '',
      metaData: (json['meta_data'] as List? ?? [])
          .map((e) => ShippingRateMetaData.fromJson(e))
          .toList(),
      selected: json['selected'] ?? false,
      currencyCode: json['currency_code'] ?? '',
      currencySymbol: json['currency_symbol'] ?? '',
      currencyMinorUnit: json['currency_minor_unit'] ?? 0,
      currencyDecimalSeparator:
      json['currency_decimal_separator'] ?? '.',
      currencyThousandSeparator:
      json['currency_thousand_separator'] ?? ',',
      currencyPrefix: json['currency_prefix'] ?? '',
      currencySuffix: json['currency_suffix'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "rate_id": rateId,
      "name": name,
      "description": description,
      "delivery_time": deliveryTime,
      "price": price,
      "taxes": taxes,
      "instance_id": instanceId,
      "method_id": methodId,
      "meta_data": metaData.map((e) => e.toJson()).toList(),
      "selected": selected,
      "currency_code": currencyCode,
      "currency_symbol": currencySymbol,
      "currency_minor_unit": currencyMinorUnit,
      "currency_decimal_separator": currencyDecimalSeparator,
      "currency_thousand_separator": currencyThousandSeparator,
      "currency_prefix": currencyPrefix,
      "currency_suffix": currencySuffix,
    };
  }
}


class ShippingRateMetaData {
  final String key;
  final String value;

  ShippingRateMetaData({
    required this.key,
    required this.value,
  });

  factory ShippingRateMetaData.fromJson(Map<String, dynamic> json) {
    return ShippingRateMetaData(
      key: json['key'] ?? '',
      value: json['value']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "key": key,
      "value": value,
    };
  }
}
