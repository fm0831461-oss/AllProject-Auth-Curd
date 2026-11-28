import 'package:flutter/material.dart';
import 'package:movie/Movie/Models/movie_data.dart';
import 'package:movie/Movie/providers/movie_providers.dart';
import 'package:movie/Movie/Widgets/custom_home.dart';
import 'package:provider/provider.dart';

class BookingDetails extends StatelessWidget {
  final Movie movie;
  final Seats seat;

  BookingDetails({super.key, required this.movie, required this.seat});

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    controller.text = seat.customerName ?? '';

    final provider = context.read<MovieProviders>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Details"),
        backgroundColor: const Color(0xFF123B63),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            CustomHome(movie: movie),

            const SizedBox(height: 20),

            Text(
              "Seat: ${seat.seatNumber}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Customer Name",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 15),

            const Text("This seat is already booked."),

            const Spacer(),

            // Cancel Booking
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () async {
                  await provider.delete(bookingId: seat.bookingId!);

                  await provider.get();

                  if (!context.mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Booking Cancelled")),
                  );

                  Navigator.pop(context, true);
                },
                child: const Text(
                  "Cancel Booking",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Update Name
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await provider.update(
                    bookingId: seat.bookingId!,
                    customerName: controller.text,
                  );

                  await provider.get();

                  if (!context.mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Name Updated Successfully")),
                  );

                  Navigator.pop(context, true);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF123B63),
                  foregroundColor: Colors.white,
                ),
                child: const Text("Update Name"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
