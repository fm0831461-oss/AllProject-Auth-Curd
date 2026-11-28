class Movie {
  final int id;
  final String name;
  final String poster;
  final String showDate;
  final String showTime;
  final List<Seats> seat;

  Movie({
    required this.id,
    required this.name,
    required this.poster,
    required this.showDate,
    required this.showTime,
    required this.seat,
  });
}

class Seats {
  final int? bookingId;
  final int seatId;
  final String seatNumber;
  final String status;
  final String? customerName;

  Seats({
    required this.bookingId,
    required this.seatId,
    required this.seatNumber,
    required this.status,
    required this.customerName,
  });
}

class MovieData {
  final List<Movie> movies;
  final bool status;
  final String message;

  MovieData({
    required this.movies,
    required this.status,
    required this.message,
  });
  factory MovieData.fromJson(Map<String, dynamic> json) {
    final tempList = json["data"]
        .map<Movie>(
          (item) => Movie(
            id: item["id"] ?? 0,
            name: item["name"] ?? "",
            poster: item["poster"] ?? "",
            showDate: item["showDate"] ?? "",
            showTime: item["showTime"] ?? "",
            seat: item["seats"]
                .map<Seats>(
                  (s) => Seats(
                    bookingId: s["bookingId"] ?? 0,
                    seatId: s["seatId"] ?? 0,
                    seatNumber: s["seatNumber"] ?? "",
                    status: s["status"] ?? "",
                    customerName: s["customerName"] ?? "",
                  ),
                )
                .toList(),
          ),
        )
        .toList();
    return MovieData(
      movies: tempList,
      status: json["status"],
      message: json["message"],
    );
  }
}
