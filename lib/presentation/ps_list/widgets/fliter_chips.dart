// fliter_chips.dart
import 'package:brands_info/presentation/ps_list/ps_list_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterChipsWidget extends StatelessWidget {
  final RestaurantController controller;

  const FilterChipsWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final List<String> filters = [
      'All',
      'Open Now',
      "Top Rated",
      'BI Verified',
      'BI Assured'
    ];

    return Obx(() {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: 10,
          children: filters.map((label) {
            bool isSelected = false;

            switch (label) {
              case 'All':
                isSelected = controller.filterAll.value;
                break;
              case 'Open Now':
                isSelected = controller.filterOpenNow.value;
                break;
              case 'Top Rated':
                isSelected = controller.filterTopRated.value;
                break;
              case 'BI Verified':
                isSelected = controller.filterVerified.value;
                break;
              case 'BI Assured':
                isSelected = controller.filterAssured.value;
                break;
            }

            return RawChip(
              showCheckmark: false,
              label: Text(label),
              selected: isSelected,
              selectedColor: Colors.black,
              backgroundColor: Colors.grey[200],
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
              onSelected: (_) => controller.toggleFilter(label),
            );
          }).toList(),
        ),
      );
    });
  }
}
