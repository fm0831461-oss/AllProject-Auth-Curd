import 'package:flutter/material.dart';
import 'package:movie/E-commerce/Models/model_product.dart';
import 'package:movie/E-commerce/Provider/card_provider.dart';
import 'package:provider/provider.dart';

class CustomProduct extends StatelessWidget {
  final ModelProduct model;
  const CustomProduct({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final cPro = context.read<CardProvider>();
    return Expanded(
      child: Card(
        child: Column(
          children: [
            SizedBox(
              height: 100,
              width: 100,
              child: Image.network(
                model.image,
                errorBuilder: (context, error, stackTrace) => Icon(Icons.image),
              ),
            ),
            Text(model.name),
            // SizedBox(height: 10),
            // Text(model.description),
            // SizedBox(height: 10),
            // Text("\$${model.price}"),
            // Spacer(),

            ElevatedButton(
              onPressed: () async {
                await cPro.add(productId: model.id, quantity: 1);
              },

              child: Text("Add"),
            ),
          ],
        ),
      ),
    );
  }
}
