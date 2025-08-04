// import 'package:brands_info/presentation/ps_list/ps_list_screen.dart';
import 'package:brands_info/presentation/search/widgets/search_skeleton_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'search_controller.dart';

class SearchScreen extends StatelessWidget {
  final TextEditingController textController = TextEditingController();
  final SearchScreenController searchController =
      Get.put(SearchScreenController());

  SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchAppBar(),
            Expanded(
              child: Obx(() {
                return searchController.showSuggestions.value
                    ? _buildSuggestionsList()
                    : _buildRecentSearchesList();
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchAppBar() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              searchController.resetState();
              Get.back();
            },
          ),
          Expanded(
            child: TextField(
              controller: textController,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Search',
                border: InputBorder.none,
              ),
              onChanged: (value) {
                searchController.updateSearchQuery_controller(value);
              },
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  _handleSearch(value);
                }
              },
            ),
          ),
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              textController.clear();
              searchController.clearSearch();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionsList() {
    if (searchController.isLoading.value) {
      return SkeletonSearch();
    }

    // if (searchController.suggestions.isEmpty) {
    //   return const Center(child: Text('No suggestions found'));
    // }

    return ListView.builder(
      itemCount: searchController.suggestions.length,
      itemBuilder: (context, index) {
        final suggestion = searchController.suggestions[index];
        return ListTile(
          leading: const Icon(Icons.search),
          title: Text(suggestion),
          onTap: () => _handleSearch(suggestion),
        );
      },
    );
  }

  Widget _buildRecentSearchesList() {
    // if (searchController.recentSearches.isEmpty) {
    //   return const Center(child: Text('No recent searches'));
    // }

    if (searchController.isLoading.value) {
      return SkeletonSearch();
    }

    return ListView.builder(
      itemCount: searchController.recentSearches.length,
      itemBuilder: (context, index) {
        final recentSearch = searchController.recentSearches[index];
        return ListTile(
          leading: const Icon(Icons.history),
          title: Text(recentSearch),
          trailing: IconButton(
            icon: const Icon(Icons.north_west),
            onPressed: () {
              textController.text = recentSearch;
              searchController.updateSearchQuery(recentSearch);
            },
          ),
          onTap: () => _handleSearch(recentSearch),
        );
      },
    );
  }

  void _handleSearch(String query) {
    if (query.trim().isNotEmpty) {
      // textController.clear();
      searchController.navigateToSearchResult(query);
    }
  }
}
