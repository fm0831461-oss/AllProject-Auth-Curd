import 'package:flutter/material.dart';
import 'package:movie/Library/Models/lib_model.dart';
import 'package:movie/Library/Screens/lib_details_screen.dart';

class CustomLib extends StatelessWidget {
  final LibModel lib;
  const CustomLib({super.key, required this.lib});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LibDetailsScreen(lib: lib)),
        );
      },
      child: Card(
        elevation: 10,
        child: ListTile(
          leading: SizedBox(
            height: 100,
            width: 100,
            child: Image.network(
              lib.imageUrl,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.broken_image),
            ),
          ),
          title: Text(lib.title),
          subtitle: Text("${lib.price}"),
          trailing: Row(
            children: [Icon(Icons.star_sharp), Text("${lib.rate}")],
          ),
        ),
      ),
    );
  }
}
