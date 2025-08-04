// import 'package:brands_info/network/api_constants.dart';
import 'package:brands_info/network/api_constants.dart';
import 'package:brands_info/presentation/home/model/category_model.dart';
import 'package:brands_info/presentation/home/widgets/image_shimmer_widget.dart';
import 'package:brands_info/presentation/ps_list/ps_list_screen.dart';
// import 'package:brands_info/presentation/home/model/section_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Widget buildImageGrid(List<CategoryModel> items) {
//   return GridView.builder(
//     shrinkWrap: true,
//     physics: NeverScrollableScrollPhysics(),
//     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//       crossAxisCount: 3,
//       childAspectRatio: .8,
//       crossAxisSpacing: 5,
//       mainAxisSpacing: 5,
//     ),
//     itemCount: items.length,
//     itemBuilder: (context, index) {
//       final item = items[index];
//       return GestureDetector(
//         onTap: () {
//           Get.to(() => PSListScreen(searchquery: item.name));
//         },
//         child: Card(
//           elevation: 2,
//           color: Colors.transparent,
//           clipBehavior: Clip.antiAlias,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(5),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Expanded(
//                 child: item.image != null
//                     ? ShimmerImage(
//                         imageUrl: '${ApiConstants.apiurl}${item.image}')
//                     : Container(
//                         color: Colors.grey[300],
//                         child: const Icon(Icons.image_not_supported),
//                       ),
//               ),
//               Container(
//                 color: Colors.white
//                     .withOpacity(0.8), // ✅ Semi-transparent background
//                 padding: const EdgeInsets.all(8),
//                 child: Text(
//                   item.name,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w300,
//                     fontSize: 12,
//                     color: Colors.black,
//                   ),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     },
//   );
// }

Widget buildImageGrid(List<CategoryModel> items) {
  final screenWidth = Get.size.width;
  final isTablet = screenWidth >= 600;

  final crossAxisCount = isTablet ? 3 : 3;
  final childAspectRatio = isTablet ? 1.2 : 0.8;

  return GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    padding: const EdgeInsets.all(8),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: crossAxisCount,
      childAspectRatio: childAspectRatio,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
    ),
    itemCount: items.length,
    itemBuilder: (context, index) {
      final item = items[index];
      return GestureDetector(
        onTap: () {
          Get.to(() => PSListScreen(searchquery: item.name));
        },
        child: Card(
          elevation: 2,
          color: Colors.transparent,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: item.image != null
                    ? ShimmerImage(
                        imageUrl: '${ApiConstants.apiurl}${item.image}')
                    : Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.image_not_supported),
                      ),
              ),
              Container(
                color: Colors.white.withOpacity(0.9),
                padding: const EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 4,
                ),
                child: Text(
                  item.name,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: Get.size.shortestSide >= 600 ? 16 : 14,
                    color: Colors.black87,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
