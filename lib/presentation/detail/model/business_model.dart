// business_model.dart
class BusinessResponse {
  final Business business;
  final List<Offer> offers;
  final List<Service> services;
  final List<String> dcats;
  final List<Product> products;

  BusinessResponse({
    required this.business,
    required this.offers,
    required this.services,
    required this.dcats,
    required this.products,
  });

  factory BusinessResponse.fromJson(Map<String, dynamic> json) {
    return BusinessResponse(
      business: Business.fromJson(json['buisness']),
      offers: (json['offers'] as List).map((x) => Offer.fromJson(x)).toList(),
      services: (json['services'] as List?)
              ?.map((x) => Service.fromJson(x))
              .toList() ??
          [],
      dcats: List<String>.from(json['dcats'] ?? []),
      products: (json['products'] as List?)
              ?.map((x) => Product.fromJson(x))
              .toList() ??
          [],
    );
  }
}

class Business {
  final int id;
  final String name;
  final String? description;
  final String businessType;
  final String managerName;
  final String buildingName;
  final String locality;
  final String city;
  final String state;
  final String pincode;
  final String latitude;
  final String longitude;
  final String? opensAt;
  final String? closesAt;
  final String? since;
  final int noOfViews;
  final String instagramLink;
  final String facebookLink;
  final String webLink;
  final String xLink;
  final String youtubeLink;
  final String whatsappNumber;
  final String inchargeNumber;
  final int user;
  final String image;
  final SiteData siteData;
  final String email;
  final bool verified;
  final bool assured;
  final List<ReviewRating> reviewRating;
  final double rating;
  final Plan plan;
  final List<Gallery> imageGallery;
  final List<YoutubeVideo> videoGallery;

  Business({
    required this.id,
    required this.name,
    this.description,
    required this.businessType,
    required this.managerName,
    required this.buildingName,
    required this.locality,
    required this.city,
    required this.state,
    required this.pincode,
    required this.latitude,
    required this.longitude,
    required this.opensAt,
    required this.closesAt,
    this.since,
    required this.noOfViews,
    required this.instagramLink,
    required this.facebookLink,
    required this.webLink,
    required this.xLink,
    required this.youtubeLink,
    required this.whatsappNumber,
    required this.inchargeNumber,
    required this.user,
    required this.image,
    required this.siteData,
    required this.email,
    required this.verified,
    required this.assured,
    required this.reviewRating,
    required this.rating,
    required this.plan,
    required this.imageGallery,
    required this.videoGallery,
  });

  factory Business.fromJson(Map<String, dynamic> json) {
    return Business(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      businessType: json['buisness_type'],
      managerName: json['manager_name'] ?? '',
      buildingName: json['building_name'] ?? '',
      locality: json['locality'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      pincode: json['pincode'] ?? '',
      latitude: json['latittude'] ?? '',
      longitude: json['longitude'] ?? '',
      opensAt: json['opens_at'] ?? '',
      closesAt: json['closes_at'] ?? '',
      since: json['since'],
      noOfViews: json['no_of_views'],
      instagramLink: json['instagram_link'] ?? '',
      facebookLink: json['facebook_link'] ?? '',
      webLink: json['web_link'] ?? '',
      xLink: json['x_link'] ?? '',
      youtubeLink: json['youtube_link'] ?? '',
      whatsappNumber: json['whatsapp_number'] ?? '',
      inchargeNumber: json['incharge_number'] ?? '',
      user: json['user'],
      image: json['image'] ?? '',
      siteData: SiteData.fromJson(json['site_data']),
      email: json['email'] ?? '',
      verified: json['verified'],
      assured: json['assured'],
      reviewRating: (json['review_rating'] as List)
          .map((x) => ReviewRating.fromJson(x))
          .toList(),
      rating: json['rating'] != null ? json['rating'].toDouble() : 0.0,
      plan: Plan.fromJson(json['plan']),
      imageGallery: (json['image_gallery'] as List)
          .map((x) => Gallery.fromJson(x))
          .toList(),
      videoGallery: (json["youtube_videos"] as List)
          .map((x) => YoutubeVideo.fromJson(x))
          .toList(),
    );
  }
}

class Offer {
  final int id;
  final int value;
  final bool isPercent;
  final bool isFlat;
  final int minBillAmount;
  final DateTime validUntil;

  Offer({
    required this.id,
    required this.value,
    required this.isPercent,
    required this.isFlat,
    required this.minBillAmount,
    required this.validUntil,
  });

  factory Offer.fromJson(Map<String, dynamic> json) => Offer(
        id: json['id'],
        value: (json['offer'] as num).toInt(),
        isPercent: json['is_percent'],
        isFlat: json['is_flat'],
        minBillAmount: (json['minimum_bill_amount'] as num).toInt(),
        validUntil: DateTime.parse(json['valid_upto']),
      );

  // Add this method to convert to display string
  String toDisplayString() {
    final type = isPercent ? '%' : '₹';
    return '$value$type OFF on orders above ₹$minBillAmount';
  }
}

class SiteData {
  final int id;
  final String link;

  SiteData({
    required this.id,
    required this.link,
  });

  factory SiteData.fromJson(Map<String, dynamic> json) {
    return SiteData(
      id: json['id'],
      link: json['link'],
    );
  }
}

class ReviewRating {
  final int id;
  final int rating;

  ReviewRating({
    required this.id,
    required this.rating,
  });

  factory ReviewRating.fromJson(Map<String, dynamic> json) {
    return ReviewRating(
      id: json['id'],
      rating: json['rating'],
    );
  }
}

class Plan {
  final int id;
  final String planName;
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
  final bool mostSearchedPS;
  final bool searchPriority3;
  final bool todaysOffer;
  final bool biAssured;
  final bool biCertification;
  final bool socialmediapermission;
  final bool offerpermission;
  final bool enquirypermission;
  Plan({
    required this.id,
    required this.planName,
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
    required this.mostSearchedPS,
    required this.searchPriority3,
    required this.todaysOffer,
    required this.biAssured,
    required this.biCertification,
    required this.socialmediapermission,
    required this.offerpermission,
    required this.enquirypermission,
  });

  factory Plan.fromJson(Map<String, dynamic> json) {
    return Plan(
      id: json['id'],
      planName: json['plan_name'],
      profileVisit: json['profile_visit'],
      averageTimeSpend: json['average_time_spend'],
      chat: json['chat'],
      searchPriority1: json['search_priority_1'],
      imageGallery: json['image_gallery'],
      googleMap: json['google_map'],
      whatsappChat: json['whatsapp_chat'],
      profileViewCount: json['profile_view_count'],
      saRate: json['sa_rate'],
      keywords: json['keywords'],
      searchPriority2: json['search_priority_2'],
      videoGallery: json['video_gallery'],
      biVerification: json['bi_verification'],
      productsAndServiceVisibility: json['products_and_service_visibility'],
      socialMediaPaidPromotionInBiYoutube:
          json['social_media_paid_promotion_in_bi_youtube'],
      mostSearchedPS: json['most_searhed_p_s'],
      searchPriority3: json['search_priority_3'],
      todaysOffer: json['todays_offer'],
      biAssured: json['bi_assured'],
      biCertification: json['bi_certification'],
      socialmediapermission: json['social_meida'],
      offerpermission: json['offers'],
      enquirypermission: json['enquiry'],
    );
  }
}

class PlanVariant {
  final int id;
  final String duration;
  final String price;
  final int plan;

  PlanVariant({
    required this.id,
    required this.duration,
    required this.price,
    required this.plan,
  });

  factory PlanVariant.fromJson(Map<String, dynamic> json) {
    return PlanVariant(
      id: json['id'],
      duration: json['duration'],
      price: json['price'],
      plan: json['plan'],
    );
  }
}

class Gallery {
  final int id;
  final String image;

  Gallery({
    required this.id,
    required this.image,
  });

  factory Gallery.fromJson(Map<String, dynamic> json) {
    return Gallery(
      id: json['id'],
      image: json['image'],
    );
  }
}

// class VideoGallery {
//   final int id;
//   final String image;
//   final String hlsPath;
//   VideoGallery({
//     required this.id,
//     required this.image,
//     required this.hlsPath,
//   });

//   factory VideoGallery.fromJson(Map<String, dynamic> json) {
//     return VideoGallery(
//       id: json['id'],
//       image: json['video_file'],
//       hlsPath: json['hls_path'],
//     );
//   }
// }

class YoutubeVideo {
  final int id;
  final String youtubeLink;
  final int business;

  YoutubeVideo({
    required this.id,
    required this.youtubeLink,
    required this.business,
  });

  factory YoutubeVideo.fromJson(Map<String, dynamic> json) {
    return YoutubeVideo(
      id: json['id'],
      youtubeLink: json['youtube_link'],
      business: json['business'],
    );
  }
}

class Product {
  final int id;
  final String name;
  final String price;
  final String catName;
  final String description;
  final int business;
  final int searched;
  final List<ProductImage> productImages;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.catName,
    required this.description,
    required this.business,
    required this.searched,
    required this.productImages,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      price: json['price'],
      catName: json['cat_name'],
      description: json['description'],
      business: json['buisness'],
      searched: json['searched'],
      productImages: (json['product_images'] as List)
          .map((x) => ProductImage.fromJson(x))
          .toList(),
    );
  }
}

class Service {
  final int id;
  final String name;
  final String price;
  final String catName;
  final String description;
  final int business;
  final int searched;
  final List<ServiceImage> serviceImages;

  Service({
    required this.id,
    required this.name,
    required this.price,
    required this.catName,
    required this.description,
    required this.business,
    required this.searched,
    required this.serviceImages,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'],
      name: json['name'],
      price: json['price'],
      catName: json['cat_name'],
      description: json['description'],
      business: json['buisness'],
      searched: json['searched'],
      serviceImages: (json['service_images'] as List)
          .map((x) => ServiceImage.fromJson(x))
          .toList(),
    );
  }
}

class ProductImage {
  final int id;
  final String image;

  ProductImage({
    required this.id,
    required this.image,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      id: json['id'],
      image: json['image'],
    );
  }
}

class ServiceImage {
  final int id;
  final String image;

  ServiceImage({
    required this.id,
    required this.image,
  });

  factory ServiceImage.fromJson(Map<String, dynamic> json) {
    return ServiceImage(
      id: json['id'],
      image: json['image'],
    );
  }
}
