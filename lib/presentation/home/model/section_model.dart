class SectionModel {
  final String title;
  final List<dynamic> data;

  SectionModel({required this.title, required this.data});

  factory SectionModel.fromJson(Map<String, dynamic> json) {
    return SectionModel(
      title: json['title'] ?? '',
      data: json['data'] ?? [],
    );
  }
}
