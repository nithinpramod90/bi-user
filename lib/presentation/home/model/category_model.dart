class CategoryModel {
  final String name;
  final String? image;
  final String title;

  CategoryModel({
    required this.name,
    required this.image,
    required this.title,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      name: json['name'] ?? '',
      image: json['image'],
      title: json['title'] ?? '',
    );
  }
}
