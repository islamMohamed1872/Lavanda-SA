class CouponModel {
  final int id;
  final String code;
  final String amount;
  final String status;
  final String discountType;
  final String description;

  final DateTime? dateCreated;
  final DateTime? dateModified;
  final DateTime? dateExpires;

  final int usageCount;
  final bool individualUse;
  final bool freeShipping;
  final bool excludeSaleItems;

  final int? usageLimit;
  final int? usageLimitPerUser;
  final int? limitUsageToXItems;

  final String minimumAmount;
  final String maximumAmount;

  final List<int> productIds;
  final List<int> excludedProductIds;
  final List<int> productCategories;
  final List<int> excludedProductCategories;

  final List<String> emailRestrictions;
  final List<String> usedBy;

  final List<CouponMetaData> metaData;
  final CouponLinks links;

  CouponModel({
    required this.id,
    required this.code,
    required this.amount,
    required this.status,
    required this.discountType,
    required this.description,
    required this.dateCreated,
    required this.dateModified,
    required this.dateExpires,
    required this.usageCount,
    required this.individualUse,
    required this.freeShipping,
    required this.excludeSaleItems,
    required this.usageLimit,
    required this.usageLimitPerUser,
    required this.limitUsageToXItems,
    required this.minimumAmount,
    required this.maximumAmount,
    required this.productIds,
    required this.excludedProductIds,
    required this.productCategories,
    required this.excludedProductCategories,
    required this.emailRestrictions,
    required this.usedBy,
    required this.metaData,
    required this.links,
  });

  factory CouponModel.fromJson(Map<String, dynamic> json) {
    return CouponModel(
      id: json['id'] ?? 0,
      code: json['code'] ?? '',
      amount: json['amount'] ?? '0',
      status: json['status'] ?? '',
      discountType: json['discount_type'] ?? '',
      description: json['description'] ?? '',

      dateCreated: json['date_created'] != null
          ? DateTime.tryParse(json['date_created'])
          : null,
      dateModified: json['date_modified'] != null
          ? DateTime.tryParse(json['date_modified'])
          : null,
      dateExpires: json['date_expires'] != null
          ? DateTime.tryParse(json['date_expires'])
          : null,

      usageCount: json['usage_count'] ?? 0,
      individualUse: json['individual_use'] ?? false,
      freeShipping: json['free_shipping'] ?? false,
      excludeSaleItems: json['exclude_sale_items'] ?? false,

      usageLimit: json['usage_limit'],
      usageLimitPerUser: json['usage_limit_per_user'],
      limitUsageToXItems: json['limit_usage_to_x_items'],

      minimumAmount: json['minimum_amount'] ?? '0',
      maximumAmount: json['maximum_amount'] ?? '0',

      productIds: List<int>.from(json['product_ids'] ?? []),
      excludedProductIds:
      List<int>.from(json['excluded_product_ids'] ?? []),
      productCategories:
      List<int>.from(json['product_categories'] ?? []),
      excludedProductCategories:
      List<int>.from(json['excluded_product_categories'] ?? []),

      emailRestrictions:
      List<String>.from(json['email_restrictions'] ?? []),
      usedBy: List<String>.from(json['used_by'] ?? []),

      metaData: (json['meta_data'] as List? ?? [])
          .map((e) => CouponMetaData.fromJson(e))
          .toList(),

      links: CouponLinks.fromJson(json['_links'] ?? {}),
    );
  }
}

class CouponMetaData {
  final int id;
  final String key;
  final dynamic value;

  CouponMetaData({
    required this.id,
    required this.key,
    required this.value,
  });

  factory CouponMetaData.fromJson(Map<String, dynamic> json) {
    return CouponMetaData(
      id: json['id'] ?? 0,
      key: json['key'] ?? '',
      value: json['value'],
    );
  }
}

class CouponLinks {
  final List<CouponLink> self;
  final List<CouponLink> collection;

  CouponLinks({
    required this.self,
    required this.collection,
  });

  factory CouponLinks.fromJson(Map<String, dynamic> json) {
    return CouponLinks(
      self: (json['self'] as List? ?? [])
          .map((e) => CouponLink.fromJson(e))
          .toList(),
      collection: (json['collection'] as List? ?? [])
          .map((e) => CouponLink.fromJson(e))
          .toList(),
    );
  }
}

class CouponLink {
  final String href;
  final List<String> allow;

  CouponLink({
    required this.href,
    required this.allow,
  });

  factory CouponLink.fromJson(Map<String, dynamic> json) {
    return CouponLink(
      href: json['href'] ?? '',
      allow: List<String>.from(
        json['targetHints']?['allow'] ?? [],
      ),
    );
  }
}
