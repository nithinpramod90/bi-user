// import 'dart:developer';

import 'package:brands_info/network/api_constants.dart';
import 'package:brands_info/presentation/home/model/district_model.dart';
import 'package:brands_info/presentation/home/widgets/image_shimmer_widget.dart';
import 'package:brands_info/presentation/ps_list/ps_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget buildbestdealGrid(List<DistrictModel> items) {
  return SizedBox(
    height: 200, // ✅ Ensures height constraint
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: items.length, // ✅ Uses dynamic length
      itemBuilder: (context, index) {
        final item = items[index];
        // log("$index");
        return GestureDetector(
          onTap: () {
            Get.to(() => PSListScreen(searchquery: item.name));
          },
          child: Container(
            width: 240, // ✅ Prevents infinite width issue
            height: 200,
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
                    borderRadius: BorderRadius.circular(10),
                    gradient: LinearGradient(colors: [
                      Colors.transparent,
                      const Color.fromARGB(255, 0, 0, 0)
                    ], stops: [
                      .7,
                      1
                    ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 0,
                  right: 0,
                  child: Text(
                    item.name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
