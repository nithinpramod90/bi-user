class Business {
  final int id;
  final String businessName;
  final String locality;
  final String city;
  final String image;
  final RedirectLink redirectLink;

  Business({
    required this.id,
    required this.businessName,
    required this.locality,
    required this.city,
    required this.image,
    required this.redirectLink,
  });

  factory Business.fromJson(Map<String, dynamic> json) {
    return Business(
      id: json['id'],
      businessName: json['business_name'],
      locality: json['locality'],
      city: json['city'],
      image: json['image'],
      redirectLink: RedirectLink.fromJson(json['redirect_link']),
    );
  }
}

class RedirectLink {
  final int id;
  final String link;
  final String metaKeywords;

  RedirectLink({
    required this.id,
    required this.link,
    required this.metaKeywords,
  });

  factory RedirectLink.fromJson(Map<String, dynamic> json) {
    return RedirectLink(
      id: json['id'],
      link: json['link'],
      metaKeywords: json['meta_keywords'],
    );
  }
}

class UserGroup {
  final int id;
  final String name;
  final List<Business> likedBusinesses;

  UserGroup({
    required this.id,
    required this.name,
    required this.likedBusinesses,
  });

  factory UserGroup.fromJson(Map<String, dynamic> json) {
    return UserGroup(
      id: json['id'],
      name: json['name'],
      likedBusinesses: (json['liked_buisnesses'] as List)
          .map((business) => Business.fromJson(business))
          .toList(),
    );
  }
}
