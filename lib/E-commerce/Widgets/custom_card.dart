import 'package:flutter/material.dart';
import 'package:movie/E-commerce/Models/card_model.dart';
import 'package:movie/E-commerce/Models/model_product.dart';
import 'package:movie/E-commerce/Provider/card_provider.dart';
import 'package:provider/provider.dart';

class CustomCard extends StatelessWidget {
  final CardModel model;
  const CustomCard({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(model.image),
        title: Text(model.productName),
        subtitle: Text("\$${model.price}"),
        trailing: Row(
          children: [
            IconButton(
              onPressed: () {
                if (model.quantity > 1) {
                  context.read<CardProvider>().update(
                    id: model.id,
                    quantity: model.quantity - 1,
                  );
                }
              },
              icon: const Icon(Icons.remove, size: 16),
            ),
            Text(
              "${model.quantity}",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            IconButton(
              onPressed: () {
                if (model.quantity > 1) {
                  context.read<CardProvider>().update(
                    id: model.id,
                    quantity: model.quantity + 1,
                  );
                }
              },
              icon: const Icon(Icons.add, size: 16),
            ),

            IconButton(
              onPressed: () {
                context.read<CardProvider>().delete(id: model.id);
              },
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.red,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
