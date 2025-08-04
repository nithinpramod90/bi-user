import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class ListBusinessPage extends StatelessWidget {
  const ListBusinessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "Add Your Business",
          style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                height: 100,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Positioned.fill(
                      child: Opacity(
                        opacity:
                            0.15, // Adjust opacity (0.0 - fully transparent, 1.0 - fully visible)
                        child: Image.asset(
                          "assets/images/bm-4.png", // Replace with your image path
                          fit: BoxFit
                              .fill, // ✅ Ensures full cover without shrinking
                          // alignment: Alignment.topCenter, // ✅ Aligns the image to the top
                        ),
                      ),
                    ),
                    Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: "List Your ",
                                  style: GoogleFonts.roboto(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                TextSpan(
                                  text: "Business ",
                                  style: GoogleFonts.roboto(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.orange,
                                  ),
                                ),
                                TextSpan(
                                  text: "for FREE",
                                  style: GoogleFonts.roboto(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const Center(
                            child: Text(
                              "# Unlock Local Success with Our Premium Business Platform",
                              textAlign: TextAlign.center,
                              style:
                                  TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Why List Your Business with Us?",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    ...[
                      "Reach a larger audience by listing your business for free and gain more visibility.",
                      "Enjoy instant online visibility without any fees or hidden charges.",
                      "Get your business in front of local customers who are actively searching for your products or services.",
                      "No website required! Just list your services and start gaining customers.",
                      "Start getting leads now, absolutely free of cost."
                    ].map((text) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "❝ ",
                                style: GoogleFonts.roboto(
                                    fontSize: 20, color: Colors.orange),
                                overflow: TextOverflow.visible,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  text,
                                  style: GoogleFonts.roboto(fontSize: 14),
                                  overflow: TextOverflow.visible,
                                ),
                              ),
                            ],
                          ),
                        )),
                    SizedBox(
                      height: 30,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Center(
                          child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                  onPressed: launchURL,
                                  child: Text("Register")))),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void launchURL() async {
    final url = Uri.parse('https://brandsinfo.in/business-listing');

    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }
}
