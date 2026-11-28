import 'package:flutter/material.dart';

class CustomSeat extends StatelessWidget {
  final String seatNumber;
  final String status;
  final VoidCallback onTap;
  const CustomSeat({
    super.key,
    required this.seatNumber,
    required this.status,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final seatColor = status == "Available"
        ? const Color.fromARGB(255, 80, 61, 5)
        : Colors.red;
    return Card(
      color: seatColor,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Text(
            seatNumber,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
