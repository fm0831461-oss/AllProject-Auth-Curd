// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:movie/Movie/Screens/seat_screen.dart';
// import 'package:movie/Movie/providers/movie_providers.dart';
// import 'package:movie/Movie/widgets/custom_home.dart';
// import 'package:provider/provider.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(backgroundColor: Colors.deepPurple),
//       body: Consumer<MovieProviders>(
//         builder: (context, value, child) {
//           final data = value.data?.movie;
//           if (data == null) {
//             value.get();
//             return Center(child: CircularProgressIndicator());
//           } else {
//             return ListView.builder(
//               itemCount: data.length,
//               itemBuilder: (context, index) {
//                 return InkWell(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => SeatScreen(data: data[index]),
//                       ),
//                     );
//                   },
//                   child: CustomHome(movie: data[index]),
//                 );
//               },
//             );
//           }
//         },
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:movie/Movie/Screens/seat_screen.dart';
import 'package:movie/Movie/providers/movie_providers.dart';
import 'package:movie/Movie/widgets/custom_home.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.deepPurple),
      body: Consumer<MovieProviders>(
        builder: (context, value, child) {
          final data = value.data?.movies;
          if (data == null) {
            value.get();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SeatScreen(data: data[index]),
                      ),
                    );
                  },
                  child: CustomHome(movie: data[index]),
                );
              },
            );
          }
        },
      ),
    );
  }
}
