import 'package:flutter/material.dart';

class LocationPicker extends StatefulWidget {
  const LocationPicker({super.key});

  @override
  State<LocationPicker> createState() => _LocationPickerState();
}

class _LocationPickerState extends State<LocationPicker> {
  final List<String> allLocations = [
    'Chennai',
    'Kochi',
    'Delhi',
    'Mumbai',
    'Bangalore',
    'Hyderabad',
    'Pune',
    'Jaipur',
    'Ahmedabad',
    'Kolkata',
  ];

  List<String> filteredLocations = [];
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredLocations = allLocations;
    searchController.addListener(_filterLocations);
  }

  void _filterLocations() {
    final query = searchController.text.toLowerCase();
    setState(() {
      filteredLocations = allLocations
          .where((location) => location.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 600,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: searchController,
              decoration: const InputDecoration(
                hintText: 'Search location',
                border: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 2),
                ),
                contentPadding:
                    EdgeInsets.only(left: 10, top: 12, bottom: 12, right: 10),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: filteredLocations.length,
                itemBuilder: (context, index) {
                  final location = filteredLocations[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(
                          160, 243, 244, 246), // Background color
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.location_on,
                          color: Colors.orangeAccent),
                      title: Text(
                        location,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      onTap: () => Navigator.of(context).pop(location),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
