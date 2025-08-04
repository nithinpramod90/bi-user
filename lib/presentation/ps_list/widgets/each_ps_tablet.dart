import 'package:brands_info/network/api_constants.dart';
import 'package:brands_info/presentation/detail/detail_screen.dart';
import 'package:brands_info/presentation/ps_list/model/ps_list_model.dart';
import 'package:brands_info/presentation/ps_list/widgets/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class TabletRestaurantCard extends StatelessWidget {
  final RestaurantModel restaurant;

  const TabletRestaurantCard({
    super.key,
    required this.restaurant,
  });

  @override
  Widget build(BuildContext context) {
    List<String> tags = restaurant.redirectLink.metaKeywords
        .split(',')
        .map((e) => e.trim())
        .where((tag) => tag.isNotEmpty)
        .take(4)
        .toList();

    final imageUrl = restaurant.image.startsWith('http')
        ? restaurant.image
        : ApiConstants.apiurl + restaurant.image;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    Detailv2Screen(mapId: restaurant.redirectLink.id),
              ),
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        imageUrl,
                        height: 200,
                        width: 160,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return Shimmer.fromColors(
                            baseColor: Colors.grey[300]!,
                            highlightColor: Colors.grey[100]!,
                            child: Container(
                              height: 200,
                              width: 160,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, _, __) => Container(
                          height: 200,
                          width: 160,
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.image_not_supported_outlined,
                              color: Colors.grey, size: 40),
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            restaurant.name,
                            style: GoogleFonts.roboto(
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                              color: Colors.black87,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              if (restaurant.rating > 0) ...[
                                _buildRatingBadge(restaurant.rating),
                                const SizedBox(width: 12),
                              ],
                              if (restaurant.verified) ...[
                                Image.asset(
                                  "assets/images/verified.png",
                                  height: 28,
                                  width: 70,
                                ),
                                const SizedBox(width: 8),
                              ],
                              if (restaurant.assured) ...[
                                Image.asset(
                                  "assets/images/assured.png",
                                  height: 28,
                                  width: 70,
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              const Icon(Icons.location_on,
                                  color: Colors.red, size: 20),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  "${restaurant.locality}, ${restaurant.city}",
                                  style: GoogleFonts.roboto(
                                    fontSize: 16,
                                    color: Colors.grey[700],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          restaurant.offers.isNotEmpty
                              ? Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: restaurant.offers
                                      .take(2)
                                      .map<Widget>(_buildOfferBadge)
                                      .toList(),
                                )
                              : Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: tags
                                      .map((tag) => Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 16, vertical: 8),
                                            decoration: BoxDecoration(
                                              color: Colors.blue[50],
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                color: Colors.blue[200]!,
                                              ),
                                            ),
                                            child: Text(
                                              tag,
                                              style: GoogleFonts.roboto(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.blue[800],
                                              ),
                                            ),
                                          ))
                                      .toList(),
                                ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          launchDialer(restaurant.whatsappNumber!);
                        },
                        icon: const Icon(Icons.phone, color: Colors.white),
                        label: Text("Call Now",
                            style: GoogleFonts.roboto(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            )),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF16a149),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    if (restaurant.whatsappNumber!.isNotEmpty &&
                        restaurant.plan.whatsappChat == true)
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            openWhatsAppChat(
                              restaurant.whatsappNumber!,
                              context: context,
                            );
                          },
                          icon: const Icon(Icons.chat,
                              color: Color(0xFF16a353), size: 20),
                          label: Text("WhatsApp",
                              style: GoogleFonts.roboto(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF16a353),
                              )),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFdcfce7),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRatingBadge(double rating) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF16a149), Color(0xFF22c55e)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, color: Colors.white, size: 16),
          const SizedBox(width: 6),
          Text(
            rating.toStringAsFixed(1),
            style: GoogleFonts.roboto(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOfferBadge(Offer offer) {
    final offerText = offer.is_percent.isNotEmpty && offer.is_percent != '0'
        ? "${offer.is_percent}% OFF on purchase above ₹${offer.minimum_bill_amount}"
        : "₹${offer.is_flat} OFF on purchase above ₹${offer.minimum_bill_amount}";

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.orange[50]!, Colors.orange[100]!],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange[200]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.local_offer, size: 16, color: Colors.orange[700]),
          const SizedBox(width: 6),
          Text(
            offerText,
            style: GoogleFonts.roboto(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.orange[800],
            ),
          ),
        ],
      ),
    );
  }
}
