// ignore_for_file: non_constant_identifier_names

class PsListModel {
  final bool metadata;
  final List<Business> exactMatches;
  final List<Business> relatedMatches;
  final List<Business> others;

  PsListModel({
    required this.metadata,
    required this.exactMatches,
    required this.relatedMatches,
    required this.others,
  });

  factory PsListModel.fromJson(Map<String, dynamic> json) {
    return PsListModel(
      metadata: json['metadata'] ?? false,
      exactMatches: (json['exact_matches'] as List? ?? [])
          .map((e) => Business.fromJson(e))
          .toList(),
      relatedMatches: (json['related_matches'] as List? ?? [])
          .map((e) => Business.fromJson(e))
          .toList(),
      others: (json['others'] as List? ?? [])
          .map((e) => Business.fromJson(e))
          .toList(),
    );
  }
}

// Add this class for backward compatibility with your controller
class RestaurantResponse {
  final List<RestaurantModel> results;
  final String? next;

  RestaurantResponse({
    required this.results,
    this.next,
  });

  factory RestaurantResponse.fromJson(Map<String, dynamic> json) {
    final psListModel = PsListModel.fromJson(json);

    // Combine exact and related matches for backward compatibility
    List<RestaurantModel> allResults = [
      ...psListModel.exactMatches.map((b) => RestaurantModel.fromBusiness(b)),
      ...psListModel.relatedMatches.map((b) => RestaurantModel.fromBusiness(b)),
      ...psListModel.others.map((b) => RestaurantModel.fromBusiness(b)),
    ];

    return RestaurantResponse(
      results: allResults,
      next: null, // This field doesn't exist in the new API response
    );
  }
}

// Add this class for backward compatibility
class RestaurantModel {
  final int id;
  final String name;
  final String businessType;
  final String city;
  final String state;
  final String? buildingName;
  final String? locality;
  final int noOfViews;
  final int user;
  final String score;
  final String image;
  final RedirectLink redirectLink;
  final String? whatsappNumber;
  final double rating;
  final bool verified;
  final bool assured;
  final Plan plan;
  final List<Product> products;
  final List<Service> services;
  final List<Keyword> keywords;
  final List<Offer> offers;
  final MatchedInfo matchedInfo;

  RestaurantModel({
    required this.id,
    required this.name,
    required this.businessType,
    required this.city,
    required this.state,
    this.buildingName,
    this.locality,
    required this.noOfViews,
    required this.user,
    required this.score,
    required this.image,
    required this.redirectLink,
    this.whatsappNumber,
    required this.rating,
    required this.verified,
    required this.assured,
    required this.plan,
    required this.products,
    required this.services,
    required this.keywords,
    required this.offers,
    required this.matchedInfo,
  });

  factory RestaurantModel.fromBusiness(Business business) {
    return RestaurantModel(
      id: business.id,
      name: business.name,
      businessType: business.businessType,
      city: business.city,
      state: business.state,
      buildingName: business.buildingName,
      locality: business.locality,
      noOfViews: business.noOfViews,
      user: business.user,
      score: business.score,
      image: business.image,
      redirectLink: business.redirectLink,
      whatsappNumber: business.whatsappNumber,
      rating: business.rating,
      verified: business.verified,
      assured: business.assured,
      plan: business.plan,
      products: business.products,
      services: business.services,
      keywords: business.keywords,
      offers: business.offers,
      matchedInfo: business.matchedInfo,
    );
  }
}

class Business {
  final int id;
  final int searchPriority;
  final String name;
  final String businessType;
  final String city;
  final String state;
  final String? buildingName;
  final String? locality;
  final int noOfViews;
  final int user;
  final String score;
  final String image;
  final RedirectLink redirectLink;
  final String? whatsappNumber;
  final double rating;
  final bool verified;
  final bool assured;
  final Plan plan;
  final List<Product> products;
  final List<Service> services;
  final List<Keyword> keywords;
  final List<Offer> offers;
  final MatchedInfo matchedInfo;

  Business({
    required this.id,
    required this.searchPriority,
    required this.name,
    required this.businessType,
    required this.city,
    required this.state,
    this.buildingName,
    this.locality,
    required this.noOfViews,
    required this.user,
    required this.score,
    required this.image,
    required this.redirectLink,
    this.whatsappNumber,
    required this.rating,
    required this.verified,
    required this.assured,
    required this.plan,
    required this.products,
    required this.services,
    required this.keywords,
    required this.offers,
    required this.matchedInfo,
  });

  factory Business.fromJson(Map<String, dynamic> json) {
    return Business(
      id: json['id'] ?? 0,
      searchPriority: json['search_priority'] ?? 0,
      name: json['name'] ?? '',
      businessType: json['buisness_type'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      buildingName: json['building_name'],
      locality: json['locality'],
      noOfViews: json['no_of_views'] ?? 0,
      user: json['user'] ?? 0,
      score: json['score']?.toString() ?? '0',
      image: json['image'] ?? '',
      redirectLink: RedirectLink.fromJson(json['redirect_link'] ?? {}),
      whatsappNumber: json['whatsapp_number'],
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      verified: json['verified'] ?? false,
      assured: json['assured'] ?? false,
      plan: Plan.fromJson(json['plan'] ?? {}),
      products: (json['products'] as List? ?? [])
          .map((e) => Product.fromJson(e))
          .toList(),
      services: (json['services'] as List? ?? [])
          .map((e) => Service.fromJson(e))
          .toList(),
      keywords: (json['keywords'] as List? ?? [])
          .map((e) => Keyword.fromJson(e))
          .toList(),
      offers: (json['offers'] as List? ?? [])
          .map((e) => Offer.fromJson(e))
          .toList(),
      matchedInfo: MatchedInfo.fromJson(json['matched_info'] ?? {}),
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
      id: json['id'] ?? 0,
      link: json['link'] ?? '',
      metaKeywords: json['meta_keywords'] ?? '',
    );
  }
}

class Plan {
  final int id;
  final List<Variant> variants;
  final String planName;
  final String verboseName;
  final bool businessHours;
  final bool reviewRatings;
  final bool socialMedia;
  final bool offers;
  final bool enquiry;
  final bool call;
  final bool profileVisit;
  final bool averageTimeSpend;
  final bool chat;
  final bool searchPriority1;
  final bool imageGallery;
  final bool googleMap;
  final bool whatsappChat;
  final bool profileViewCount;
  final bool saRate;
  final bool keywords;
  final bool searchPriority2;
  final bool videoGallery;
  final bool biVerification;
  final bool productsAndServiceVisibility;
  final bool socialMediaPaidPromotionInBiYoutube;
  final bool mostSearchedPs;
  final bool searchPriority3;
  final bool todaysOffer;
  final bool biAssured;
  final bool biCertification;

  Plan({
    required this.id,
    required this.variants,
    required this.planName,
    required this.verboseName,
    required this.businessHours,
    required this.reviewRatings,
    required this.socialMedia,
    required this.offers,
    required this.enquiry,
    required this.call,
    required this.profileVisit,
    required this.averageTimeSpend,
    required this.chat,
    required this.searchPriority1,
    required this.imageGallery,
    required this.googleMap,
    required this.whatsappChat,
    required this.profileViewCount,
    required this.saRate,
    required this.keywords,
    required this.searchPriority2,
    required this.videoGallery,
    required this.biVerification,
    required this.productsAndServiceVisibility,
    required this.socialMediaPaidPromotionInBiYoutube,
    required this.mostSearchedPs,
    required this.searchPriority3,
    required this.todaysOffer,
    required this.biAssured,
    required this.biCertification,
  });

  factory Plan.fromJson(Map<String, dynamic> json) {
    return Plan(
      id: json['id'] ?? 0,
      variants: (json['varients'] as List? ?? [])
          .map((e) => Variant.fromJson(e))
          .toList(),
      planName: json['plan_name'] ?? '',
      verboseName: json['verbouse_name'] ?? '',
      businessHours: json['business_hours'] ?? false,
      reviewRatings: json['review_ratings'] ?? false,
      socialMedia: json['social_meida'] ?? false,
      offers: json['offers'] ?? false,
      enquiry: json['enquiry'] ?? false,
      call: json['call'] ?? false,
      profileVisit: json['profile_visit'] ?? false,
      averageTimeSpend: json['average_time_spend'] ?? false,
      chat: json['chat'] ?? false,
      searchPriority1: json['search_priority_1'] ?? false,
      imageGallery: json['image_gallery'] ?? false,
      googleMap: json['google_map'] ?? false,
      whatsappChat: json['whatsapp_chat'] ?? false,
      profileViewCount: json['profile_view_count'] ?? false,
      saRate: json['sa_rate'] ?? false,
      keywords: json['keywords'] ?? false,
      searchPriority2: json['search_priority_2'] ?? false,
      videoGallery: json['video_gallery'] ?? false,
      biVerification: json['bi_verification'] ?? false,
      productsAndServiceVisibility:
          json['products_and_service_visibility'] ?? false,
      socialMediaPaidPromotionInBiYoutube:
          json['social_media_paid_promotion_in_bi_youtube'] ?? false,
      mostSearchedPs: json['most_searhed_p_s'] ?? false,
      searchPriority3: json['search_priority_3'] ?? false,
      todaysOffer: json['todays_offer'] ?? false,
      biAssured: json['bi_assured'] ?? false,
      biCertification: json['bi_certification'] ?? false,
    );
  }
}

class Variant {
  final int id;
  final String duration;
  final String price;
  final int plan;

  Variant({
    required this.id,
    required this.duration,
    required this.price,
    required this.plan,
  });

  factory Variant.fromJson(Map<String, dynamic> json) {
    return Variant(
      id: json['id'] ?? 0,
      duration: json['duration'] ?? '',
      price: json['price'] ?? '',
      plan: json['plan'] ?? 0,
    );
  }
}

class Product {
  final int id;
  final String name;
  final String price;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      price: json['price'] ?? '',
      description: json['description'] ?? '',
    );
  }
}

class Service {
  final int id;
  final String name;
  final String price;
  final String description;

  Service({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      price: json['price'] ?? '',
      description: json['description'] ?? '',
    );
  }
}

class Keyword {
  final int id;
  final String keyword;

  Keyword({required this.id, required this.keyword});

  factory Keyword.fromJson(Map<String, dynamic> json) {
    return Keyword(
      id: json['id'] ?? 0,
      keyword: json['keyword'] ?? '',
    );
  }
}

class Offer {
  final int id;
  final String minimum_bill_amount;
  final String is_percent;
  final String is_flat;
  final String valid_upto;

  Offer({
    required this.id,
    required this.is_percent,
    required this.minimum_bill_amount,
    required this.is_flat,
    required this.valid_upto,
  });

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'] ?? 0,
      minimum_bill_amount: json['minimum_bill_amount'] ?? '',
      is_percent: json['is_percent'] ?? '',
      is_flat: json['is_flat'] ?? '',
      valid_upto: json['valid_upto'] ?? '',
    );
  }
}

class MatchedInfo {
  final List<String> matchedPhrases;
  final String reason;

  MatchedInfo({
    required this.matchedPhrases,
    required this.reason,
  });

  factory MatchedInfo.fromJson(Map<String, dynamic> json) {
    return MatchedInfo(
      matchedPhrases: (json['matched_phrases'] as List? ?? [])
          .map((e) => e.toString())
          .toList(),
      reason: json['reason'] ?? '',
    );
  }
}
