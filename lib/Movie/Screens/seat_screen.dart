import 'package:flutter/material.dart';
import 'package:movie/Movie/Models/movie_data.dart';
import 'package:movie/Movie/Screens/booking_details.dart';
import 'package:movie/Movie/Screens/seat_booking.dart';
import 'package:movie/Movie/providers/movie_providers.dart';
import 'package:movie/Movie/widgets/custom_home.dart';
import 'package:movie/Movie/widgets/custom_seat.dart';
import 'package:provider/provider.dart';

class SeatScreen extends StatelessWidget {
  final Movie data;
  const SeatScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.deepPurple),
      body: Column(
        children: [
          CustomHome(movie: data),
          Expanded(
            child: Consumer<MovieProviders>(
              builder: (context, value, child) {
                final movList = value.data?.movies;

                if (movList == null) {
                  // value.get();
                  return Center(child: CircularProgressIndicator());
                }
                final currentMov = movList.firstWhere(
                  (item) => item.id == data.id,
                );
                debugPrint("========== SEATS ==========");

                for (var seat in currentMov.seat) {
                  debugPrint(
                    "Seat: ${seat.seatNumber} | Status: ${seat.status}",
                  );
                }
                return GridView.builder(
                  itemCount: currentMov.seat.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    final s = currentMov.seat[index];
                    return CustomSeat(
                      seatNumber: s.seatNumber,
                      status: s.status,
                      onTap: () async {
                        if (s.status == "Available") {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  SeatBooking(movie: currentMov, seat: s),
                            ),
                          );
                          await context.read<MovieProviders>().get();
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  BookingDetails(movie: currentMov, seat: s),
                            ),
                          );
                        }
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
