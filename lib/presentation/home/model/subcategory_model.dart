class SubCategoryModel {
  final String name;
  final String title;

  SubCategoryModel({
    required this.name,
    required this.title,
  });

  factory SubCategoryModel.fromJson(Map<String, dynamic> json) {
    return SubCategoryModel(
      name: json['name'] ?? '',
      title: json['title'] ?? '',
    );
  }
}
