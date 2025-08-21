import 'package:flutter/material.dart';
import 'product_list_page.dart';
import 'cart_page.dart';

class HomePage extends StatefulWidget {
  static const routeName = '/home';

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, dynamic>> products = [
    {'id': 'p1', 'title': 'Laptop', 'price': 899.99},
    {'id': 'p2', 'title': 'Phone', 'price': 499.99},
    {'id': 'p3', 'title': 'Headphones', 'price': 59.99},
    {'id': 'p4', 'title': 'Smartwatch', 'price': 199.99},
    {'id': 'p5', 'title': 'Tablet', 'price': 299.99},
  ];

  List<Map<String, dynamic>> _filteredProducts = [];

  @override
  void initState() {
    super.initState();
    _filteredProducts = products;
  }

  void _searchProducts(String query) {
    final filtered = products.where((product) {
      final titleLower = product['title'].toString().toLowerCase();
      final searchLower = query.toLowerCase();
      return titleLower.contains(searchLower);
    }).toList();

    setState(() {
      _filteredProducts = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search Products'),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () => Navigator.of(context).pushNamed(CartPage.routeName),
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(
                labelText: 'Search',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.search),
              ),
              onChanged: _searchProducts,
            ),
          ),
          Expanded(
            child: _filteredProducts.isEmpty
                ? Center(child: Text('No products found!'))
                : ListView.builder(
              itemCount: _filteredProducts.length,
              itemBuilder: (ctx, idx) {
                final product = _filteredProducts[idx];
                return ListTile(
                  title: Text(product['title']),
                  subtitle: Text('\$${product['price']}'),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => ProductListPage()),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
