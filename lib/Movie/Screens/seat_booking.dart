import 'package:flutter/material.dart';
import 'package:movie/Movie/Models/movie_data.dart';
import 'package:movie/Movie/providers/movie_providers.dart';
import 'package:movie/Movie/widgets/custom_home.dart';
import 'package:provider/provider.dart';

class SeatBooking extends StatelessWidget {
  final Movie movie;
  final Seats seat;
  SeatBooking({super.key, required this.movie, required this.seat});
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final mPro = context.read<MovieProviders>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.deepPurple),
      body: Column(
        children: [
          CustomHome(movie: movie),
          Text("Seat ${seat.seatNumber}"),
          Text("Enter your Name"),
          TextField(
            controller: controller,

            decoration: InputDecoration(
              hintText: "Full Name",

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Cancel"),
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    await mPro.add(
                      movieId: movie.id,
                      seatId: seat.seatId,
                      customerName: controller.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Booking Created")),
                    );
                    await mPro.get();

                    Navigator.pop(context, true);
                  },

                  child: const Text("Confirm"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
