// each_ps_widget.dart
import 'package:brands_info/network/api_constants.dart';
import 'package:brands_info/presentation/detail/detail_screen.dart';
import 'package:brands_info/presentation/ps_list/model/ps_list_model.dart';
import 'package:brands_info/presentation/ps_list/widgets/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class RestaurantCard extends StatelessWidget {
  final RestaurantModel restaurant;

  const RestaurantCard({
    super.key,
    required this.restaurant,
  });

  @override
  Widget build(BuildContext context) {
    // Extract tags from meta keywords
    List<String> tags = restaurant.redirectLink.metaKeywords
        .split(',')
        .map((e) => e.trim())
        .where((tag) => tag.isNotEmpty)
        .take(3) // Limit to 3 tags for better display
        .toList();

    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Detailv2Screen(
                  mapId: restaurant.redirectLink.id,
                ),
              ),
            );
          },
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
            child: Column(spacing: 5, children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Image section
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(5),
                      topRight: Radius.circular(5),
                    ),
                    child: restaurant.image.startsWith('http')
                        ? Image.network(
                            restaurant.image,
                            height: 150,
                            width: 120,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  height: 150,
                                  width: 120,
                                  color: Colors.white,
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return SizedBox(
                                height: 150,
                                width: 120,
                                child: Center(
                                  child:
                                      Icon(Icons.image_not_supported_outlined),
                                ),
                              );
                            },
                          )
                        : Image.network(
                            ApiConstants.apiurl + restaurant.image,
                            height: 150,
                            width: 120,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  height: 150,
                                  width: 120,
                                  color: Colors.white,
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return SizedBox(
                                height: 150,
                                width: 120,
                                child: Center(
                                  child:
                                      Icon(Icons.image_not_supported_outlined),
                                ),
                              );
                            },
                          ),
                  ),

                  // Content Section
                  Expanded(
                    child: Stack(children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header Row
                            Text(
                              restaurant.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              spacing: 10,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                if (restaurant.rating > 0)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10.0, vertical: 2.0),
                                    decoration: BoxDecoration(
                                      color: Color(0xFF16a149),
                                      borderRadius: const BorderRadius.only(
                                        topRight: Radius.circular(10.0),
                                        bottomLeft: Radius.circular(10.0),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Icon(
                                          Icons.star_border,
                                          color: Colors.yellow,
                                          size: 14.0,
                                        ),
                                        const SizedBox(width: 4.0),
                                        Text(
                                          restaurant.rating.toStringAsFixed(1),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                if (restaurant.verified)
                                  Image.asset(
                                    "assets/images/verified.png",
                                    height: 20,
                                    width: 50,
                                    fit: BoxFit.fitWidth,
                                    alignment: Alignment.bottomCenter,
                                  ),
                                if (restaurant.assured)
                                  Image.asset(
                                    "assets/images/assured.png",
                                    height: 20,
                                    width: 50,
                                    fit: BoxFit.fitWidth,
                                    alignment: Alignment.bottomCenter,
                                  ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.location_on, size: 14),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    "${restaurant.locality}, ${restaurant.city}",
                                    style: const TextStyle(fontSize: 12),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),

                            // Tags or Offers
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: restaurant.offers.isNotEmpty
                                    ? restaurant.offers.take(1).map((offer) {
                                        String offerText;
                                        if (offer.is_percent.isNotEmpty &&
                                            offer.is_percent != '0') {
                                          offerText =
                                              "${offer.is_percent}% OFF on purchase above ₹${offer.minimum_bill_amount}";
                                        } else if (offer.is_flat.isNotEmpty &&
                                            offer.is_flat != '0') {
                                          offerText =
                                              "₹${offer.is_flat} OFF on purchase above ₹${offer.minimum_bill_amount}";
                                        } else {
                                          offerText =
                                              "Special offer available!";
                                        }

                                        return Padding(
                                          padding: const EdgeInsets.all(4.0),
                                          child: Chip(
                                            label: Text(offerText),
                                            padding: EdgeInsets.zero,
                                            labelStyle:
                                                const TextStyle(fontSize: 12),
                                            backgroundColor:
                                                const Color.fromARGB(
                                                    255, 246, 247, 243),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                              side: BorderSide(
                                                  color: Colors.transparent),
                                            ),
                                            elevation: 0,
                                          ),
                                        );
                                      }).toList()
                                    : tags.map((tag) {
                                        return Padding(
                                          padding: const EdgeInsets.all(4.0),
                                          child: Chip(
                                            label: Text(tag),
                                            padding: EdgeInsets.zero,
                                            labelStyle:
                                                const TextStyle(fontSize: 12),
                                            backgroundColor:
                                                const Color.fromARGB(
                                                    255, 246, 247, 243),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                              side: BorderSide(
                                                  color: Colors.transparent),
                                            ),
                                            elevation: 0,
                                          ),
                                        );
                                      }).toList(),
                              ),
                            ),
                            const SizedBox(height: 6),
                          ],
                        ),
                      ),
                    ]),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        launchDialer(restaurant.whatsappNumber!);
                      },
                      style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: Colors.green),
                      child: const Text("Call Now"),
                    ),
                  ),
                  const SizedBox(width: 6),
                  if (restaurant.whatsappNumber != "" &&
                      restaurant.plan.whatsappChat == true)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          await openWhatsAppChat(restaurant.whatsappNumber!,
                              context: context);
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: Color(0xFFdcfce7),
                        ),
                        child: Text(
                          "WhatsApp",
                          style: GoogleFonts.roboto(color: Color(0xFF16a353)),
                        ),
                      ),
                    )
                ],
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
