import 'package:store_app_am/features/home/data/models/banner_model.dart';

class BannersModel {
  final bool success;
  final List<BannerModel> banners;

  BannersModel({
    required this.success,
    required this.banners,
  });

  factory BannersModel.fromjson(Map<String, dynamic> map) {
    return BannersModel(
      success: map['success'] as bool,
      banners: (map['data'] as List<dynamic>)
          .map((category) => BannerModel.fromMap(category as Map<String, dynamic>))
          .toList(),
    );
  }
}