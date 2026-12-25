class InterestResponse {
  final String status;
  final List<Category> categories;

  InterestResponse({required this.status, required this.categories});

  factory InterestResponse.fromJson(Map<String, dynamic> json) {
    return InterestResponse(
      status: json['status'] as String? ?? '',
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }
}

class Category {
  final int id;
  final int? parentId;
  final String name;
  final List<SubCategory> subCategories;

  Category({
    required this.id,
    this.parentId,
    required this.name,
    required this.subCategories,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as int? ?? 0,
      parentId: json['parent_id'] as int?,
      name: json['name'] as String? ?? '',
      subCategories: (json['sub_categories'] as List<dynamic>?)
          ?.map((e) => SubCategory.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }
}

class SubCategory {
  final int id;
  final int parentId;
  final String name;

  SubCategory({
    required this.id,
    required this.parentId,
    required this.name,
  });

  factory SubCategory.fromJson(Map<String, dynamic> json) {
    return SubCategory(
      id: json['id'] as int? ?? 0,
      parentId: json['parent_id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
    );
  }
}