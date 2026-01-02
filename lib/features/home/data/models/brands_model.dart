import 'package:store_app_am/features/home/data/models/brand_model.dart';

class BrandsModel {
  bool? success;
  List<BrandModel>? brands;
  BrandsModel({
    this.success,
    this.brands,
  });

  factory BrandsModel.fromJson(Map<String, dynamic> json) {
    return BrandsModel(
      success: json['success'],
      brands: (json['data'] as List<dynamic>)
          .map((category) =>
              BrandModel.fromJson(category as Map<String, dynamic>))
          .toList(),
    );
  }
}
