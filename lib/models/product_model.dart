class ProductModel {
  final int id;
  final String name;
  final String slug;
  final String permalink;

  final DateTime? dateCreated;
  final DateTime? dateCreatedGmt;
  final DateTime? dateModified;
  final DateTime? dateModifiedGmt;

  final String type;
  final String status;
  final bool featured;
  final String catalogVisibility;

  final String description;
  final String shortDescription;
  final String sku;

  final String price;
  final String regularPrice;
  final String? salePrice;

  final DateTime? dateOnSaleFrom;
  final DateTime? dateOnSaleFromGmt;
  final DateTime? dateOnSaleTo;
  final DateTime? dateOnSaleToGmt;

  final bool onSale;
  final bool purchasable;
  final int totalSales;

  final bool virtual;
  final bool downloadable;
  final List<ProductDownload> downloads;
  final int downloadLimit;
  final int downloadExpiry;

  final String externalUrl;
  final String buttonText;

  final String taxStatus;
  final String taxClass;

  final bool manageStock;
  final int? stockQuantity;
  final String backorders;
  final bool backordersAllowed;
  final bool backordered;
  final int? lowStockAmount;

  final bool soldIndividually;
  final String weight;
  final Dimensions dimensions;

  final bool shippingRequired;
  final bool shippingTaxable;
  final String shippingClass;
  final int shippingClassId;

  final bool reviewsAllowed;
  final String averageRating;
  final int ratingCount;

  final List<int> upsellIds;
  final List<int> crossSellIds;
  final int parentId;
  final String purchaseNote;

  final List<ProductCategory> categories;
  final List<ProductBrand> brands;
  final List<ProductTag> tags;
  final List<ProductImage> images;
  final List<ProductAttribute> attributes;
  final List<ProductDefaultAttribute> defaultAttributes;
  final List<int> variations;
  final List<int> groupedProducts;

  final int menuOrder;
  final String priceHtml;

  final List<int> relatedIds;
  final List<ProductMetaData> metaData;

  final String stockStatus;
  final bool hasOptions;
  final String postPassword;
  final String globalUniqueId;

  final List<ProductBrand> ethemeBrands;
  final bool isPurchased;
  final List<ProductAttribute> attributesData;

  const ProductModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.permalink,
    required this.dateCreated,
    required this.dateCreatedGmt,
    required this.dateModified,
    required this.dateModifiedGmt,
    required this.type,
    required this.status,
    required this.featured,
    required this.catalogVisibility,
    required this.description,
    required this.shortDescription,
    required this.sku,
    required this.price,
    required this.regularPrice,
    required this.salePrice,
    required this.dateOnSaleFrom,
    required this.dateOnSaleFromGmt,
    required this.dateOnSaleTo,
    required this.dateOnSaleToGmt,
    required this.onSale,
    required this.purchasable,
    required this.totalSales,
    required this.virtual,
    required this.downloadable,
    required this.downloads,
    required this.downloadLimit,
    required this.downloadExpiry,
    required this.externalUrl,
    required this.buttonText,
    required this.taxStatus,
    required this.taxClass,
    required this.manageStock,
    required this.stockQuantity,
    required this.backorders,
    required this.backordersAllowed,
    required this.backordered,
    required this.lowStockAmount,
    required this.soldIndividually,
    required this.weight,
    required this.dimensions,
    required this.shippingRequired,
    required this.shippingTaxable,
    required this.shippingClass,
    required this.shippingClassId,
    required this.reviewsAllowed,
    required this.averageRating,
    required this.ratingCount,
    required this.upsellIds,
    required this.crossSellIds,
    required this.parentId,
    required this.purchaseNote,
    required this.categories,
    required this.brands,
    required this.tags,
    required this.images,
    required this.attributes,
    required this.defaultAttributes,
    required this.variations,
    required this.groupedProducts,
    required this.menuOrder,
    required this.priceHtml,
    required this.relatedIds,
    required this.metaData,
    required this.stockStatus,
    required this.hasOptions,
    required this.postPassword,
    required this.globalUniqueId,
    required this.ethemeBrands,
    required this.isPurchased,
    required this.attributesData,
  });


  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      permalink: json['permalink'] ?? '',

      dateCreated: DateTime.tryParse(json['date_created'] ?? ''),
      dateCreatedGmt: DateTime.tryParse(json['date_created_gmt'] ?? ''),
      dateModified: DateTime.tryParse(json['date_modified'] ?? ''),
      dateModifiedGmt: DateTime.tryParse(json['date_modified_gmt'] ?? ''),

      type: json['type'] ?? '',
      status: json['status'] ?? '',
      featured: json['featured'] ?? false,
      catalogVisibility: json['catalog_visibility'] ?? '',

      description: json['description'] ?? '',
      shortDescription: json['short_description'] ?? '',
      sku: json['sku'] ?? '',

      price: (json['price'] ?? '').toString(),
      regularPrice: (json['regular_price'] ?? '').toString(),
      salePrice: json['sale_price']?.toString(),

      dateOnSaleFrom: DateTime.tryParse(json['date_on_sale_from'] ?? ''),
      dateOnSaleFromGmt: DateTime.tryParse(json['date_on_sale_from_gmt'] ?? ''),
      dateOnSaleTo: DateTime.tryParse(json['date_on_sale_to'] ?? ''),
      dateOnSaleToGmt: DateTime.tryParse(json['date_on_sale_to_gmt'] ?? ''),

      onSale: json['on_sale'] ?? false,
      purchasable: json['purchasable'] ?? false,
      totalSales: json['total_sales'] ?? 0,

      virtual: json['virtual'] ?? false,
      downloadable: json['downloadable'] ?? false,
      downloads: (json['downloads'] as List? ?? [])
          .map((e) => ProductDownload.fromJson(e))
          .toList(),

      downloadLimit: json['download_limit'] ?? -1,
      downloadExpiry: json['download_expiry'] ?? -1,

      externalUrl: json['external_url'] ?? '',
      buttonText: json['button_text'] ?? '',

      taxStatus: json['tax_status'] ?? '',
      taxClass: json['tax_class'] ?? '',

      manageStock: json['manage_stock'] ?? false,
      stockQuantity: json['stock_quantity'],
      backorders: json['backorders'] ?? '',
      backordersAllowed: json['backorders_allowed'] ?? false,
      backordered: json['backordered'] ?? false,
      lowStockAmount: json['low_stock_amount'],

      soldIndividually: json['sold_individually'] ?? false,
      weight: json['weight'] ?? '',
      dimensions: Dimensions.fromJson(json['dimensions'] ?? {}),

      shippingRequired: json['shipping_required'] ?? false,
      shippingTaxable: json['shipping_taxable'] ?? false,
      shippingClass: json['shipping_class'] ?? '',
      shippingClassId: json['shipping_class_id'] ?? 0,

      reviewsAllowed: json['reviews_allowed'] ?? false,
      averageRating: (json['average_rating'] ?? "0").toString(),
      ratingCount: json['rating_count'] ?? 0,

      upsellIds: List<int>.from(json['upsell_ids'] ?? []),
      crossSellIds: List<int>.from(json['cross_sell_ids'] ?? []),
      parentId: json['parent_id'] ?? 0,
      purchaseNote: json['purchase_note'] ?? '',

      categories: (json['categories'] as List? ?? []).map((e) {
        if (e is String) {
          return ProductCategory(id: 0, name: e, slug: '');
        }
        return ProductCategory.fromJson(e);
      }).toList(),

      brands: (json['brands'] as List? ?? []).map((e) {
        if (e is String) {
          return ProductBrand(id: 0, name: e, slug: '');
        }
        return ProductBrand.fromJson(e);
      }).toList(),
      tags: (json['tags'] as List? ?? [])
          .map((e) => ProductTag.fromJson(e))
          .toList(),
      images: (json['images'] as List? ?? []).map((e) {
        if (e is String) {
          return ProductImage(
            id: 0,
            src: e,
            name: '',
            alt: '',
          );
        }
        return ProductImage.fromJson(e);
      }).toList(),

      attributes: (json['attributes'] as List? ?? []).map((e) {
        if (e is String) {
          return ProductAttribute(id: 0, name: e, options: []);
        }
        return ProductAttribute.fromJson(e);
      }).toList(),
      defaultAttributes: (json['default_attributes'] as List? ?? [])
          .map((e) => ProductDefaultAttribute.fromJson(e))
          .toList(),
      variations: List<int>.from(json['variations'] ?? []),
      groupedProducts: List<int>.from(json['grouped_products'] ?? []),

      menuOrder: json['menu_order'] ?? 0,
      priceHtml: json['price_html']?.toString() ?? '',

      relatedIds: List<int>.from(json['related_ids'] ?? []),
      metaData: (json['meta_data'] as List? ?? [])
          .map((e) => ProductMetaData.fromJson(e))
          .toList(),

      stockStatus: json['stock_status'] ?? '',
      hasOptions: json['has_options'] ?? false,
      postPassword: json['post_password'] ?? '',
      globalUniqueId: json['global_unique_id'] ?? '',

      ethemeBrands: (json['etheme_brands'] as List? ?? [])
          .map((e) => ProductBrand.fromJson(e))
          .toList(),

      isPurchased: json['is_purchased'] ?? false,
      attributesData: (json['attributesData'] as List? ?? [])
          .map((e) => ProductAttribute.fromJson(e))
          .toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'permalink': permalink,

      'date_created': dateCreated?.toIso8601String(),
      'date_created_gmt': dateCreatedGmt?.toIso8601String(),
      'date_modified': dateModified?.toIso8601String(),
      'date_modified_gmt': dateModifiedGmt?.toIso8601String(),

      'type': type,
      'status': status,
      'featured': featured,
      'catalog_visibility': catalogVisibility,

      'description': description,
      'short_description': shortDescription,
      'sku': sku,

      'price': price,
      'regular_price': regularPrice,
      'sale_price': salePrice,

      'date_on_sale_from': dateOnSaleFrom?.toIso8601String(),
      'date_on_sale_from_gmt': dateOnSaleFromGmt?.toIso8601String(),
      'date_on_sale_to': dateOnSaleTo?.toIso8601String(),
      'date_on_sale_to_gmt': dateOnSaleToGmt?.toIso8601String(),

      'on_sale': onSale,
      'purchasable': purchasable,
      'total_sales': totalSales,

      'virtual': virtual,
      'downloadable': downloadable,
      'downloads': downloads.map((e) => e.toJson()).toList(),
      'download_limit': downloadLimit,
      'download_expiry': downloadExpiry,

      'external_url': externalUrl,
      'button_text': buttonText,

      'tax_status': taxStatus,
      'tax_class': taxClass,

      'manage_stock': manageStock,
      'stock_quantity': stockQuantity,
      'backorders': backorders,
      'backorders_allowed': backordersAllowed,
      'backordered': backordered,
      'low_stock_amount': lowStockAmount,

      'sold_individually': soldIndividually,
      'weight': weight,
      'dimensions': dimensions.toJson(),

      'shipping_required': shippingRequired,
      'shipping_taxable': shippingTaxable,
      'shipping_class': shippingClass,
      'shipping_class_id': shippingClassId,

      'reviews_allowed': reviewsAllowed,
      'average_rating': averageRating,
      'rating_count': ratingCount,

      'upsell_ids': upsellIds,
      'cross_sell_ids': crossSellIds,
      'parent_id': parentId,
      'purchase_note': purchaseNote,

      'categories': categories.map((e) => e.toJson()).toList(),
      'brands': brands.map((e) => e.toJson()).toList(),
      'tags': tags.map((e) => e.toJson()).toList(),
      'images': images.map((e) => e.toJson()).toList(),

      'attributes': attributes.map((e) => e.toJson()).toList(),
      'default_attributes':
      defaultAttributes.map((e) => e.toJson()).toList(),
      'variations': variations,
      'grouped_products': groupedProducts,

      'menu_order': menuOrder,
      'price_html': priceHtml,

      'related_ids': relatedIds,
      'meta_data': metaData.map((e) => e.toJson()).toList(),

      'stock_status': stockStatus,
      'has_options': hasOptions,
      'post_password': postPassword,
      'global_unique_id': globalUniqueId,

      'etheme_brands': ethemeBrands.map((e) => e.toJson()).toList(),
      'is_purchased': isPurchased,
      'attributesData': attributesData.map((e) => e.toJson()).toList(),
    };
  }


}
class ProductImage {
  final int id;
  final String src;
  final String name;
  final String alt;

  ProductImage({
    required this.id,
    required this.src,
    required this.name,
    required this.alt,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      id: json['id'],
      src: json['src'] ?? '',
      name: json['name'] ?? '',
      alt: json['alt'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'src': src,
      'name': name,
      'alt': alt,
    };
  }

}
class ProductCategory {
  final int id;
  final String name;
  final String slug;

  ProductCategory({required this.id, required this.name, required this.slug});

  factory ProductCategory.fromJson(Map<String, dynamic> json) {
    return ProductCategory(
      id: json['id'],
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
    };
  }

}
class ProductTag {
  final int id;
  final String name;
  final String slug;

  ProductTag({required this.id, required this.name, required this.slug});

  factory ProductTag.fromJson(Map<String, dynamic> json) {
    return ProductTag(
      id: json['id'],
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
    };
  }

}
class ProductAttribute {
  final int id;
  final String name;
  final List<String> options;

  ProductAttribute({required this.id, required this.name, required this.options});

  factory ProductAttribute.fromJson(Map<String, dynamic> json) {
    final rawOptions = json['options'] as List? ?? [];

    return ProductAttribute(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      options: rawOptions.map((e) {
        if (e is String) return e;
        if (e is Map && e['name'] != null) return e['name'].toString();
        return e.toString();
      }).toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'options': options,
    };
  }

}
class Dimensions {
  final String length;
  final String width;
  final String height;

  Dimensions({required this.length, required this.width, required this.height});

  factory Dimensions.fromJson(Map<String, dynamic> json) {
    return Dimensions(
      length: json['length'] ?? '',
      width: json['width'] ?? '',
      height: json['height'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'length': length,
      'width': width,
      'height': height,
    };
  }

}

class ProductBrand {
  final int id;
  final String name;
  final String slug;

  ProductBrand({
    required this.id,
    required this.name,
    required this.slug,
  });

  factory ProductBrand.fromJson(Map<String, dynamic> json) {
    return ProductBrand(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
    };
  }

}

class ProductDefaultAttribute {
  final int id;
  final String name;
  final String option;

  ProductDefaultAttribute({
    required this.id,
    required this.name,
    required this.option,
  });

  factory ProductDefaultAttribute.fromJson(Map<String, dynamic> json) {
    return ProductDefaultAttribute(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      option: json['option'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'option': option,
    };
  }

}

class ProductMetaData {
  final int id;
  final String key;
  final dynamic value;

  ProductMetaData({
    required this.id,
    required this.key,
    required this.value,
  });

  factory ProductMetaData.fromJson(Map<String, dynamic> json) {
    return ProductMetaData(
      id: json['id'] ?? 0,
      key: json['key'] ?? '',
      value: json['value'], // DO NOT CAST
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'key': key,
      'value': value, // keep dynamic
    };
  }

}

class ProductDownload {
  final String name;
  final String file;

  ProductDownload({required this.name, required this.file});

  factory ProductDownload.fromJson(Map<String, dynamic> json) {
    return ProductDownload(
      name: json['name'] ?? '',
      file: json['file'] ?? '',
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'file': file,
    };
  }

}

