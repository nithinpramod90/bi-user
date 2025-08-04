class AdModel {
  final String banner;
  final String name;

  AdModel({required this.banner, required this.name});

  factory AdModel.fromJson(Map<String, dynamic> json) {
    return AdModel(
      banner: json['banner'] ?? '',
      name: json['name'] ?? '',
    );
  }
}
