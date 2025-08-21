import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart.dart';

class CartPage extends StatelessWidget {
  static const routeName = '/cart';

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<Cart>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Your Cart')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (ctx, idx) {
                String key = cart.items.keys.toList()[idx];
                var cartItem = cart.items[key]!;

                return ListTile(
                  title: Text(cartItem.title),
                  subtitle: Text(
                    'Price: \$${cartItem.price.toStringAsFixed(2)}\n'
                        'Total: \$${(cartItem.price * cartItem.quantity).toStringAsFixed(2)}',
                  ),
                  trailing: Container(
                    width: 120,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          icon: Icon(Icons.remove),
                          onPressed: () {
                            cart.decreaseQuantity(key);
                          },
                        ),
                        Text('${cartItem.quantity}'),
                        IconButton(
                          icon: Icon(Icons.add),
                          onPressed: () {
                            cart.increaseQuantity(key);
                          },
                        ),
                      ],
                    ),
                  ),
                  isThreeLine: true,
                );
              },
            ),
          ),
          Card(
            margin: EdgeInsets.all(15),
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total', style: TextStyle(fontSize: 20)),
                  Spacer(),
                  Chip(
                    label: Text('\$${cart.totalAmount.toStringAsFixed(2)}'),
                  ),
                  TextButton(
                    child: Text('ORDER NOW'),
                    onPressed: cart.items.isEmpty
                        ? null
                        : () {
                      cart.clear();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content:
                            Text('Order placed!')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
