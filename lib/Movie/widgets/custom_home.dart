// import 'package:flutter/material.dart';
// import 'package:movie/Movie/Models/movie_data.dart';

// class CustomHome extends StatelessWidget {
//   final Movie movie;
//   const CustomHome({super.key, required this.movie});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 10,
//       child: Row(
//         children: [
//           Image.network(
//             movie.poster,
//             errorBuilder: (context, error, stackTrace) =>
//                 Icon(Icons.broken_image),
//           ),
//           Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(movie.name),
//               SizedBox(height: 10),
//               Row(children: [Icon(Icons.event), Text(movie.showDate)]),
//               SizedBox(height: 5),
//               Row(children: [Icon(Icons.schedule), Text(movie.showTime)]),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:movie/Movie/Models/movie_data.dart';

class CustomHome extends StatelessWidget {
  final Movie movie;
  const CustomHome({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,

      child: Row(
        children: [
          SizedBox(
            height: 150,
            width: 150,
            child: Image.network(
              movie.poster,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.broken_image),
            ),
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(movie.name),
                SizedBox(height: 10),
                Row(children: [Icon(Icons.event), Text(movie.showDate)]),
                SizedBox(height: 10),

                Row(children: [Icon(Icons.schedule), Text(movie.showTime)]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
