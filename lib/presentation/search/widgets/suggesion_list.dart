import 'package:flutter/material.dart';

class SuggestionList extends StatelessWidget {
  final List<String> suggestions;
  final Function(String) onTap;
  final bool isLoading;

  const SuggestionList({
    super.key,
    required this.suggestions,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (suggestions.isEmpty) {
      return const Center(child: Text('No suggestions found'));
    }

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.search),
          title: Text(suggestions[index]),
          onTap: () => onTap(suggestions[index]),
        );
      },
    );
  }
}
