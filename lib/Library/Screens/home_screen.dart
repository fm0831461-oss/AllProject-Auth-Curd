import 'package:flutter/material.dart';
import 'package:movie/Library/Provider/lib_provider.dart';
import 'package:movie/Library/Widgets/custom_lib.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 42, 106, 138),
        title: Text("Book Store"),
      ),
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              hintText: "Search",
              prefixIcon: Icon(Icons.search),
            ),
            onSubmitted: (value) {
              context.read<LibProvider>().search(title: value);
            },
          ),
          SizedBox(height: 15),

          Expanded(
            child: Consumer<LibProvider>(
              builder: (context, value, child) {
                final data = value.book?.books;
                if (data == null) {
                  value.get();
                  return Center(child: CircularProgressIndicator());
                } else {
                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) =>
                        CustomLib(lib: data[index]),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
