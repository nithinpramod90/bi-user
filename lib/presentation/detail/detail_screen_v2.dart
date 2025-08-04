import 'package:brands_info/presentation/detail/detail_controller.dart';
import 'package:brands_info/presentation/detail/widgets/enquiry_widget.dart';
import 'package:brands_info/presentation/detail/widgets/products_widget.dart';
import 'package:brands_info/presentation/detail/widgets/rating_widget.dart';
import 'package:brands_info/presentation/detail/widgets/review_card_widget.dart';
import 'package:brands_info/presentation/detail/widgets/skull_carouselsider.dart';
import 'package:brands_info/presentation/reviews/review_screen_v1.dart';
// import 'package:brands_info/widgets/ps_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Detailv2Screen extends StatelessWidget {
  Detailv2Screen({super.key});
  final BusinessDetailController controller =
      Get.put(BusinessDetailController());
  final List<Map<String, String>> products = [
    {
      "title": "Dragon Mandhi",
      "desc": "is a traditional dish that ori...",
      "price": "₹500",
      "image": "assets/images/biriyani.webp"
    },
    {
      "title": "Chicken mandhii.",
      "desc": "Chicken Mandhi is a traditio...",
      "price": "₹350",
      "image": "assets/images/chicken.webp"
    },
    {
      "title": "Chicken Grill.",
      "desc": "Chicken Mandhi is a traditio...",
      "price": "₹350",
      "image": "assets/images/porotta.webp"
    },
  ];

  void _onLocationTap(String locationName) {
    debugPrint("Location event triggered: $locationName");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 237, 237, 237),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          padding: EdgeInsets.zero,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: null, // Set title to null to remove the title
        centerTitle:
            false, // Set centerTitle to false if you don't want the title centered
        automaticallyImplyLeading:
            false, // Prevent Flutter from adding a default back button if not the root
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 10), // margin around the box
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 5),
                                  Text(
                                    "MEET",
                                    style: GoogleFonts.dmSans(
                                        fontSize: Get.size.shortestSide >= 600
                                            ? 24
                                            : 20,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFF6B7280),
                                        height: 1),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "Rahath Resturant",
                                    style: GoogleFonts.roboto(
                                        fontSize: 24,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text.rich(
                                    TextSpan(
                                      text: "Business Type - ",
                                      style: GoogleFonts.roboto(
                                          fontSize: 14,
                                          color:
                                              Color(0xFF6B7280)), // base style
                                      children: [
                                        TextSpan(
                                          text: "Product",
                                          style: GoogleFonts.roboto(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                              color: Colors.black),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    "Since 2017",
                                    style: GoogleFonts.dmSans(
                                      fontSize: 12,
                                      color: const Color(0xFF6B7280),
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Row(
                                    spacing: 2,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(6),
                                        child: Image.asset(
                                            "assets/images/verified.png", // Replace with your actual image URL
                                            height: 12,
                                            width: 58,
                                            fit: BoxFit.fitHeight,
                                            alignment: Alignment.topCenter),
                                      ),
                                      const SizedBox(width: 10),
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(6),
                                        child: Image.asset(
                                            "assets/images/assured.png", // Replace with your actual image URL
                                            height: 12,
                                            width: 65,
                                            fit: BoxFit.fitHeight,
                                            alignment: Alignment.topCenter),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 5),
                                  RatingDisplay(
                                      rating: 3.5,
                                      ratingText: "3.5 (2.5k ratings)"),
                                  const SizedBox(height: 3),
                                  InkWell(
                                    onTap: () =>
                                        _onLocationTap("Chennai, India"),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.location_on,
                                          color: Color(0xFF6B7280),
                                          size: 15,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          "Chennai, India",
                                          style: GoogleFonts.roboto(
                                            color: const Color.fromARGB(
                                                255, 27, 27, 27),
                                            fontSize: 14,
                                            // decoration: TextDecoration.underline,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.access_time_filled,
                                          color: Colors.green, size: 15),
                                      SizedBox(width: 6),
                                      Text(
                                        "Open",
                                        style: GoogleFonts.roboto(
                                            color: Colors.green,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14),
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        "close at 1:00 PM",
                                        style: GoogleFonts.roboto(
                                          color: Colors.black87,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(50),
                                  child: Image.asset(
                                    "assets/images/resturant.jpg", // Image 1 URL
                                    height: 100,
                                    width: 100,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 15),
                                const FaIcon(
                                  FontAwesomeIcons.solidBookmark,
                                  color: Color.fromARGB(255, 42, 41, 41),
                                  size: 20,
                                ),
                                const SizedBox(height: 15),
                                const FaIcon(
                                  FontAwesomeIcons.shareNodes,
                                  color: Color.fromARGB(255, 42, 41, 41),
                                  size: 20,
                                ),
                              ],
                            )
                          ],
                        ),
                        Row(
                          spacing: 5,
                          children: [
                            Expanded(
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 5),
                                decoration: BoxDecoration(
                                  color: Color(0xFF16a34a),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    FaIcon(
                                      FontAwesomeIcons.phone,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      "Call",
                                      style: GoogleFonts.roboto(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 5),
                                decoration: BoxDecoration(
                                  color: Color(0xFFdcfce7),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    FaIcon(FontAwesomeIcons.whatsapp,
                                        size: 16, color: Color(0xFF16a353)),
                                    SizedBox(width: 8),
                                    Text(
                                      "WhatsApp",
                                      style: GoogleFonts.roboto(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF16a353),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 5),
                                decoration: BoxDecoration(
                                  color: Color(0xFF3b82f6),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    FaIcon(
                                      FontAwesomeIcons.locationArrow,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      "Location",
                                      style: GoogleFonts.roboto(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    )),
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5)),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                  child: CarouselSlider(
                    options: _getBaseCarouselOptions(),
                    items: [
                      "assets/images/biriyani.webp",
                      "assets/images/manti.webp",
                      "assets/images/beef.webp",
                    ].map((img) => SkeletonImage(imagePath: img)).toList(),
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(
                    vertical: 20), // margin around the box
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "About",
                        style: GoogleFonts.roboto(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Food is ny substance consumed to provide nutritional support and energy to an organism. It can be raw, processed, or formulated and is consumed orally by animals for growth, health, or pleasure.Great deals are available",
                        style: GoogleFonts.roboto(
                            fontSize: 16,
                            color: Colors.black,
                            height: 1.2,
                            fontWeight: FontWeight.normal),
                        overflow: TextOverflow.visible,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_on,
                            color: Color(0xFF6B7280),
                            size: 20,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "Mughal street ,Buidling No 4 , Second Floor, Chinnakada, kollam, Kerala - 691019",
                              style: GoogleFonts.roboto(
                                color: const Color.fromARGB(255, 27, 27, 27),
                                fontSize: 16,
                                // decoration: TextDecoration.underline,
                              ),
                              overflow: TextOverflow.visible,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.mail,
                            color: Color(0xFF6B7280),
                            size: 20,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "nikhilappu112@gmail.com",
                              style: GoogleFonts.roboto(
                                color: const Color.fromARGB(255, 27, 27, 27),
                                fontSize: 16,
                                // decoration: TextDecoration.underline,
                              ),
                              overflow: TextOverflow.visible,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.public,
                            color: Color(0xFF6B7280),
                            size: 20,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "www.appminstudio.com",
                              style: GoogleFonts.roboto(
                                color: const Color.fromARGB(255, 27, 27, 27),
                                fontSize: 16,
                                // decoration: TextDecoration.underline,
                              ),
                              overflow: TextOverflow.visible,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        spacing: 15,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          FaIcon(
                            FontAwesomeIcons.facebook,
                            color: Color.fromARGB(255, 21, 128, 236),
                            size: 24,
                          ),
                          FaIcon(
                            FontAwesomeIcons.instagram,
                            color: Color.fromARGB(255, 245, 14, 68),
                            size: 24,
                          ),
                          FaIcon(
                            FontAwesomeIcons.squareXTwitter,
                            color: Color.fromARGB(255, 8, 8, 8),
                            size: 24,
                          ),
                          FaIcon(
                            FontAwesomeIcons.youtube,
                            color: Color.fromARGB(255, 243, 6, 6),
                            size: 24,
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white),
                child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Offers",
                          style: GoogleFonts.roboto(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              height: 2),
                        ),
                        Column(
                          spacing: 10,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 6,
                                    offset: const Offset(0, 3), // X, Y
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 7,
                                  children: [
                                    Row(
                                      spacing: 10,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        FaIcon(
                                          FontAwesomeIcons.tags,
                                          color:
                                              Color.fromARGB(255, 58, 58, 58),
                                          size: 20,
                                        ),
                                        Expanded(
                                            child: Text(
                                          "₹50 flat off on purchases over ₹1000 off on purchases over ₹1000 off on purchases over ₹1000 off on purchases over ₹1000",
                                          style: GoogleFonts.roboto(
                                              fontSize: 16,
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal),
                                          overflow: TextOverflow.visible,
                                        ))
                                      ],
                                    ),
                                    Text(
                                      "Valid till: 2025-04-23",
                                      style: GoogleFonts.kanit(
                                          fontSize: 14,
                                          color: const Color.fromARGB(
                                              255, 95, 94, 94),
                                          fontWeight: FontWeight.normal),
                                      overflow: TextOverflow.visible,
                                    )
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 6,
                                    offset: const Offset(0, 3), // X, Y
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 7,
                                  children: [
                                    Row(
                                      spacing: 10,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        FaIcon(
                                          FontAwesomeIcons.percent,
                                          color:
                                              Color.fromARGB(255, 58, 58, 58),
                                          size: 20,
                                        ),
                                        Expanded(
                                            child: Text(
                                          "100% off on purchases over ₹3000",
                                          style: GoogleFonts.roboto(
                                              fontSize: 16,
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal),
                                          overflow: TextOverflow.visible,
                                        ))
                                      ],
                                    ),
                                    Text(
                                      "Valid till: 2025-04-23",
                                      style: GoogleFonts.kanit(
                                          fontSize: 14,
                                          color: const Color.fromARGB(
                                              255, 95, 94, 94),
                                          fontWeight: FontWeight.normal),
                                      overflow: TextOverflow.visible,
                                    )
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 6,
                                    offset: const Offset(0, 3), // X, Y
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: 7,
                                  children: [
                                    Row(
                                      spacing: 10,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        FaIcon(
                                          FontAwesomeIcons.tags,
                                          color:
                                              Color.fromARGB(255, 58, 58, 58),
                                          size: 20,
                                        ),
                                        Expanded(
                                            child: Text(
                                          "₹50 flat off on purchases over ₹1000 off on purchases over ₹1000",
                                          style: GoogleFonts.roboto(
                                              fontSize: 16,
                                              color: Colors.black,
                                              fontWeight: FontWeight.normal),
                                          overflow: TextOverflow.visible,
                                        ))
                                      ],
                                    ),
                                    Text(
                                      "Valid till: 2025-04-23",
                                      style: GoogleFonts.kanit(
                                          fontSize: 14,
                                          color: const Color.fromARGB(
                                              255, 95, 94, 94),
                                          fontWeight: FontWeight.normal),
                                      overflow: TextOverflow.visible,
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    )),
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white),
                child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Products",
                          style: GoogleFonts.roboto(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              height: 2),
                        ),
                        SizedBox(
                          height: 280,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            itemCount: products.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final product = products[index];
                              return ProductCard(
                                title: product['title']!,
                                desc: product['desc']!,
                                price: product['price']!,
                                image: product['image']!,
                              );
                            },
                          ),
                        ),
                      ],
                    )),
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white),
                child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Reviews",
                          style: GoogleFonts.roboto(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              height: 2),
                        ),
                        Column(
                          children: [
                            ReviewCard(
                              userName: "Ayesha K.",
                              rating: 4.5,
                              ratingText: "4.5",
                              message:
                                  "Delicious food, well packed, and came warm. Loved the Dragon Mandhi!",
                              imageUrls: [
                                "assets/images/biriyani.webp",
                              ],
                            ),
                          ],
                        ),
                        TextButton.icon(
                          onPressed: () => {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      ReviewScreenV1(bid: "1")),
                            )
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.blueAccent,
                          ),
                          label: Text(
                            "More Reviews",
                            style: GoogleFonts.roboto(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    )),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: ContactBottomTab(),
    );
  }

  CarouselOptions _getBaseCarouselOptions({double height = 300}) {
    return CarouselOptions(
      height: height,
      autoPlay: true,
      autoPlayInterval: const Duration(seconds: 3),
      autoPlayAnimationDuration: const Duration(milliseconds: 800),
      enlargeCenterPage: true,
      viewportFraction: 1,
      aspectRatio: 16 / 9,
      initialPage: 0,
      enableInfiniteScroll: true,
      scrollDirection: Axis.horizontal,
      pauseAutoPlayOnTouch: true,
    );
  }
}
