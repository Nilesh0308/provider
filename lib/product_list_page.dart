import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart.dart';
import 'cart_page.dart';

class ProductListPage extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {'id': 'p1', 'title': 'Laptop', 'price': 899.99},
    {'id': 'p2', 'title': 'Phone', 'price': 499.99},
    {'id': 'p3', 'title': 'Headphones', 'price': 59.99},
    {'id': 'p4', 'title': 'Smartwatch', 'price': 199.99},
    {'id': 'p5', 'title': 'Tablet', 'price': 299.99},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Amazon Cart Example'),
        actions: [
          Consumer<Cart>(
            builder: (_, cart, ch) => Stack(
              children: [
                IconButton(
                  icon: Icon(Icons.shopping_cart),
                  onPressed: () =>
                      Navigator.of(context).pushNamed(CartPage.routeName),
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      cart.itemCount.toString(),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (ctx, idx) {
          final product = products[idx];
          return ListTile(
            title: Text(product['title']),
            subtitle: Text('\$${product['price']}'),
            trailing: IconButton(
              icon: Icon(Icons.add_shopping_cart),
              onPressed: () {
                Provider.of<Cart>(context, listen: false).addItem(
                  product['id'],
                  product['title'],
                  product['price'],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
