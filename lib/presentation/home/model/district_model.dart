class DistrictModel {
  final String name;
  final String? image;
  
  DistrictModel({
    required this.name,
    this.image,
  });
  
  factory DistrictModel.fromJson(Map<String, dynamic> json) {
    return DistrictModel(
      name: json['name'] ?? '',
      image: json['image'],
    );
  }
}