import 'package:flutter/material.dart';
import 'package:movie/Library/Models/lib_model.dart';

class LibDetailsScreen extends StatelessWidget {
  final LibModel lib;
  const LibDetailsScreen({super.key, required this.lib});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 42, 106, 138),
        title: Text("Book Details"),
      ),
      body: Center(
        child: Card(
          elevation: 10,

          child: Column(
            children: [
              SizedBox(
                height: 200,
                width: 200,
                child: Image.network(
                  lib!.imageUrl,
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.broken_image),
                ),
              ),
              SizedBox(height: 15),
              Text(lib.title),
              SizedBox(height: 15),
              Text(lib.author),
              SizedBox(height: 15),
              Text("${lib.price}"),
              SizedBox(height: 15),
              Text(lib.description),
            ],
          ),
        ),
      ),
    );
  }
}
