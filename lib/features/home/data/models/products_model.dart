
import 'package:store_app_am/core/models/product_model.dart';

class ProductsModel {
  final bool success;
  final List<ProductModel> products;

  ProductsModel({
    required this.success,
    required this.products,
  });

  // Create a ProductsModel instance from a Map (e.g., from database query)
  factory ProductsModel.fromjson(Map<String, dynamic> json) {
    return ProductsModel(
      success: json['success'] as bool,
      products: (json['data']['products'] as List<dynamic>)
          .map((category) => ProductModel.fromjson(category as Map<String, dynamic>))
          .toList(),
    );
  }
}