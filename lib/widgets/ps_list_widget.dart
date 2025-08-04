import 'package:flutter/material.dart';

class Product {
  final String name;
  Product(this.name);
}

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final ScrollController _scrollController = ScrollController();
  final List<Product> _products = [];
  int _currentPage = 1;
  bool _isLoading = false;
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    _fetchProducts();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        if (!_isLoading && _hasMore) {
          _fetchProducts();
        }
      }
    });
  }

  Future<void> _fetchProducts() async {
    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    List<Product> fetched = List.generate(
        20, (i) => Product('Product ${(i + 1) + (_currentPage - 1) * 20}'));

    setState(() {
      _products.addAll(fetched);
      _isLoading = false;
      _currentPage++;

      // If the response length is less than expected, assume it's the last page
      if (fetched.length < 20) {
        _hasMore = false;
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildLoader() {
    return _hasMore
        ? const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(child: CircularProgressIndicator()),
          )
        : const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: _scrollController,
      itemCount: _products.length + 1, // Add 1 for loader
      itemBuilder: (context, index) {
        if (index < _products.length) {
          return ListTile(title: Text(_products[index].name));
        } else {
          return _buildLoader(); // Loader at bottom
        }
      },
    );
  }
}
