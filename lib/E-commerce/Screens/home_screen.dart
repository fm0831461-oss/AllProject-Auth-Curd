import 'package:flutter/material.dart';
import 'package:movie/E-commerce/Provider/product_provide.dart';
import 'package:movie/E-commerce/Screens/cart_screen.dart';
import 'package:movie/E-commerce/Widgets/custom_product.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 65, 83, 91),
        title: Text("Shopping"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Consumer<ProductProvide>(
        builder: (context, value, child) {
          final data = value.pro?.products;
          if (data == null) {
            value.get();
            return Center(child: CircularProgressIndicator());
          } else {
            return GridView.builder(
              itemCount: data.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 5,
                crossAxisSpacing: 5,
              ),
              itemBuilder: (context, index) {
                return CustomProduct(model: data[index]);
              },
            );
          }
        },
      ),
    );
  }
}
