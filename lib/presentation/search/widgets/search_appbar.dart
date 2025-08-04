import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../search_controller.dart';

class SearchAppBar extends StatelessWidget {
  final TextEditingController controller;
  final SearchScreenController searchController =
      Get.find<SearchScreenController>();

  SearchAppBar({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.back(),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Search',
                border: InputBorder.none,
              ),
              onChanged: (value) {
                // This triggers real-time suggestion fetching
                searchController.updateSearchQuery(value);
              },
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  searchController.addSearch(value);
                  // searchController.redirect();
                }
              },
            ),
          ),
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              controller.clear();
              searchController.clearSearch();
            },
          ),
        ],
      ),
    );
  }
}
