import 'dart:developer';

import 'package:brands_info/network/api_constants.dart';
import 'package:brands_info/presentation/home/model/district_model.dart';
import 'package:brands_info/presentation/home/widgets/image_shimmer_widget.dart';
import 'package:flutter/material.dart';

// class DistrictGridWidget extends StatelessWidget {

//   const DistrictGridWidget({super.key });

//   @override
//   Widget build(BuildContext context) {

//     return ListView.builder(
//       scrollDirection: Axis.horizontal,
//       // shrinkWrap: true, // ✅ Takes only needed space
//   // physics: NeverScrollableScrollPhysics(), // ✅ Disables ListView's scrolling
//       itemCount: 2,
//       itemBuilder:(context ,index){
//         // final item = items[index];
//         return Container(
//           width: 200,
//           height: 240,
//           color: Colors.amber,
//         );
//       }
//     );
//   }
// }

// class DistrictGridWidget extends StatelessWidget {
//   final List<DistrictModel> items;
//   const DistrictGridWidget({super.key ,required this.items});
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 240, // ✅ Sets a fixed height
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: 2,
//         itemBuilder: (context, index) {
//           final item = items[index];
//           return Container(
//             height: 240,
//            child: Column(
//             children: [
//               Expanded(
//                 child: item.image != null
//                 ? Image.asset(
//                     item.image!,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return Container(
//                         color: Colors.grey[300],
//                         child: Icon(Icons.image_not_supported),
//                       );
//                     },
//                     alignment: Alignment.topCenter,
//                   )
//                 : Container(
//                     color: Colors.grey[300],
//                     child: Icon(Icons.image_not_supported),
//                   ),
//               ),
//               Positioned.fill(
//                 child: DecoratedBox(
//                   decoration: BoxDecoration(
//                     color: Colors.black.withOpacity(0.4),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 bottom: 5,
//                 left: 5,
//                 child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: Colors.black.withOpacity(0.6),
//                     borderRadius: BorderRadius.circular(4),
//                   ),
//                   child: Text(
//                     item.name,
//                     style: TextStyle(
//                       color: const Color.fromARGB(255, 216, 4, 4),
//                       fontWeight: FontWeight.bold,
//                       fontSize: 12,
//                     ),
//                   ),
//                 ),
//               )
//             ],
//           ),
//           );
//         },
//       ),
//     );
//   }
// }

Widget buildistrictGrid(List<DistrictModel> items) {
  return SizedBox(
    height: 240, // ✅ Ensures height constraint
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: items.length, // ✅ Uses dynamic length
      itemBuilder: (context, index) {
        final item = items[index];
        log("$index");
        return Container(
          width: 200, // ✅ Prevents infinite width issue
          height: 240,
          margin: EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(color: Colors.black26, blurRadius: 4, spreadRadius: 1)
            ],
          ),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: item.image != null
                    ? ShimmerImage(
                        imageUrl: '${ApiConstants.apiurl}${item.image}')
                    : Container(
                        color: Colors.grey[300],
                        child: Icon(Icons.image_not_supported, size: 40),
                      ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Positioned(
                bottom: 5,
                left: 5,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    item.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
