import 'package:brands_info/presentation/home/model/subcategory_model.dart';
import 'package:brands_info/presentation/ps_list/ps_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BusinessCategories extends StatelessWidget {
  final List<SubCategoryModel> subcategories;

  const BusinessCategories({
    super.key,
    required this.subcategories,
  });

  @override
  Widget build(BuildContext context) {
    final bool showMore = subcategories.length > 13;
    final displayedCategories =
        showMore ? subcategories.take(13).toList() : subcategories;

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: Get.size.shortestSide >= 600 ? 14 : 8,
      runSpacing: Get.size.shortestSide >= 600 ? 18 : 8,
      children: [
        ...displayedCategories.map((category) => _buildCategoryItem(category)),
        if (showMore) _buildShowAllButton(),
      ],
    );
  }

  Widget _buildCategoryItem(SubCategoryModel item) {
    return GestureDetector(
      onTap: () {
        Get.to(() => PSListScreen(searchquery: item.name));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(5),
          // boxShadow: [
          //   BoxShadow(
          //     color: Colors.black.withOpacity(0.1),
          //     blurRadius: 3,
          //     offset: const Offset(1, 1),
          //   ),
          // ],
        ),
        child: Text(
          item.name,
          style: TextStyle(
              fontSize: Get.size.shortestSide >= 600 ? 16 : 14,
              fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _buildShowAllButton() {
    return GestureDetector(
      onTap: () {
        Get.to(() => AllSubCategoriesScreen(subcategories: subcategories));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.deepOrangeAccent,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Text(
          "Show All",
          style: TextStyle(
            fontSize: Get.size.shortestSide >= 600 ? 16 : 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class AllSubCategoriesScreen extends StatelessWidget {
  final List<SubCategoryModel> subcategories;

  const AllSubCategoriesScreen({super.key, required this.subcategories});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Categories",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 10,
          runSpacing: 10,
          children: subcategories.map((item) {
            return GestureDetector(
              onTap: () => Get.to(() => PSListScreen(searchquery: item.name)),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
