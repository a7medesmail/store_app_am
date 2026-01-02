
class BannerModel {
  final int id;
  final String title;
  final String slug;
  final String? description;
  final String image;
  final String? link;
  final String? buttonText;
  final String position;
  final String positionLabel;
  final int sortOrder;
  final bool isActive;
  final bool isFeatured;
  final bool isCurrentlyActive;
  final String? startsAt;
  final String? endsAt;
  final String createdAt;
  final String updatedAt;

  BannerModel({
    required this.id,
    required this.title,
    required this.slug,
    this.description,
    required this.image,
    this.link,
    this.buttonText,
    required this.position,
    required this.positionLabel,
    required this.sortOrder,
    required this.isActive,
    required this.isFeatured,
    required this.isCurrentlyActive,
    this.startsAt,
    this.endsAt,
    required this.createdAt,
    required this.updatedAt,
  });

  // Create a BannerModel instance from a Map (e.g., from database query)
  factory BannerModel.fromMap(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id'] as int,
      title: json['title'] as String,
      slug: json['slug'] as String,
      description: json['description'] as String?,
      image: json['image'] as String,
      link: json['link'] as String?,
      buttonText: json['button_text'] as String?,
      position: json['position'] as String,
      positionLabel: json['position_label'] as String,
      sortOrder: json['sort_order'] as int,
      isActive: json['is_active'] as bool,
      isFeatured: json['is_featured'] as bool,
      isCurrentlyActive: json['is_currently_active'] as bool,
      startsAt: json['starts_at'] as String?,
      endsAt: json['ends_at'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }
}