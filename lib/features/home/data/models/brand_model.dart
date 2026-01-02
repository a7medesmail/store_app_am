class BrandModel {
  int? id;
  String? name;
  String? slug;
  String? description;
  String? logo;
  bool? isActive;
  String? createdAt;
  String? updatedAt;

  BrandModel({
    this.id,
    this.name,
    this.slug,
    this.description,
    this.logo,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });
  factory BrandModel.fromJson(Map<String, dynamic> json) {
    return BrandModel(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      description: json['description'],
      logo: json['logo'],
      isActive: json['is_active'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  } 
}