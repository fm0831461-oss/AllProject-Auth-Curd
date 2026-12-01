// import 'package:flutter/material.dart';
// import 'package:movie/E-commerce/Provider/card_provider.dart';
// import 'package:movie/E-commerce/Widgets/custom_card.dart';
// import 'package:provider/provider.dart';

// class CartScreen extends StatelessWidget {
//   const CartScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Your Cart",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: const Color(0xFF123B63),
//         foregroundColor: Colors.white,
//         centerTitle: true,
//       ),

//       body: Consumer<CardProvider>(
//         builder: (context, cartProvider, child) {
//           final cartItems = cartProvider.cart?.carts;

//           if (cartItems == null) {
//             cartProvider.get();

//             return const Center(child: CircularProgressIndicator());
//           }

//           return ListView.builder(
//             itemCount: cartItems.length,
//             itemBuilder: (context, index) {
//               return CustomCard(model: cartItems[index]);
//             },
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:movie/E-commerce/Provider/card_provider.dart';
import 'package:movie/E-commerce/Widgets/custom_card.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var providerObject = context.read<CardProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Your Cart",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF123B63),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Consumer<CardProvider>(
        builder: (context, cartProvider, child) {
          final cartItems = cartProvider.cart?.carts;

          if (cartItems == null) {
            providerObject.get();

            return const Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: cartItems.length,
            itemBuilder: (context, index) {
              return CustomCard(model: cartItems[index]);
            },
          );
        },
      ),
    );
  }
}
