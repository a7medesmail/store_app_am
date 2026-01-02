class ProductModel {
  final int id;
  final String? name;
  final String? slug;
  final String? description;
  final String? shortDescription;
  final String? sku;
  final String? price;
  final String? salePrice;
  final String? effectivePrice;
  final bool? isOnSale;
  final int? stockQuantity;
  // final bool? inStock;
  final String? image;
  final String? weight;
  final String? length;
  final String? width;
  final String? height;
  final String? createdAt;
  final String? updatedAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.shortDescription,
    required this.sku,
    required this.price,
    required this.salePrice,
    required this.effectivePrice,
    required this.isOnSale,
    required this.stockQuantity,
    // required this.inStock,
    required this.image,
    required this.weight,
    required this.length,
    required this.width,
    required this.height,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductModel.fromjson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      description: json['description'] as String?,
      shortDescription: json['short_description'] as String?,
      sku: json['sku'] as String?,
      price: json['price'] as String?,
      salePrice: json['sale_price'] as String?,
      effectivePrice: json['effective_price'] as String?,
      isOnSale: json['is_on_sale'] as bool?,
      stockQuantity: json['stock_quantity'] as int?,
      // inStock: map['in_stock'] as bool?,
      image: json['image'] as String?,
      weight: json['weight'].runtimeType != String
          ? json['weight'].toString()
          : json['weight'] as String?,
      length: json['dimensions'] != null
          ? json['dimensions']['length'].runtimeType != String
              ? (json['dimensions']['length'] as num?)?.toString()
              : (json['dimensions']['length'] as String?)
          : '0',
      width: json['dimensions'] != null
          ? json['dimensions']['width'].runtimeType != String
              ? (json['dimensions']['width'] as num?)?.toString()
              : (json['dimensions']['width'] as String?)
          : '0',
      height: json['dimensions'] != null
          ? json['dimensions']['height'].runtimeType != String
              ? (json['dimensions']['height'] as num?)?.toString()
              : (json['dimensions']['height'] as String?)
          : '0',
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }
}
