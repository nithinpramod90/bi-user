import 'package:brands_info/presentation/location/location_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class LocationScreenV1 extends StatelessWidget {
  final LocationController controller = Get.put(LocationController());

  LocationScreenV1({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        title: Text(
          'Location',
          style: GoogleFonts.roboto(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Current Location:',
                    style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: const Color.fromARGB(255, 56, 55, 55),
                        fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        controller.appCtrl.location.value,
                        style: GoogleFonts.roboto(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: const Color.fromARGB(255, 46, 45, 45)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                    width: double.infinity,
                    height: 1,
                    color: const Color.fromARGB(73, 224, 224, 224)),
                const SizedBox(height: 24),
                Text('Search and Select Location:',
                    style: GoogleFonts.roboto(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                TextField(
                  controller: controller.searchController,
                  decoration: InputDecoration(
                    hintText: 'Search location...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: controller.updateSearchQuery,
                ),
                const SizedBox(height: 15),
                Expanded(
                  child: Obx(() => ListView.builder(
                        itemCount: controller.suggestions.length,
                        itemBuilder: (context, index) {
                          final item = controller.suggestions[index];
                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            child: ListTile(
                                tileColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                title: Text(item["place"] ?? ''),
                                // subtitle: Text(item["title"] ?? ''),
                                trailing:
                                    const Icon(Icons.location_on_outlined),
                                // onTap: () {
                                //   log("Place: ${item["place"]}");
                                //   log("Text: ${item["title"]}");
                                // },

                                onTap: () {
                                  controller.selectLocationFromSuggestion(
                                      item['title']!, context);
                                }),
                          );
                        },
                      )),
                ),
              ],
            )),
      ),
    );
  }
}
