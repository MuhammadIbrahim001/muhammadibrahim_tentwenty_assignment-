import 'package:equatable/equatable.dart';

class Movie extends Equatable {
  final int id;
  final String title;
  final String overview;
  final String posterPath;

  final String genre; // Primary genre for list view
  final List<String> genres; // Full list for detail view
  final String releaseDate;
  final String? backdropPath;

  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.genre,
    this.genres = const [],
    this.releaseDate = 'In Theaters December 22, 2021',
    this.backdropPath,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    overview,
    posterPath,
    genre,
    genres,
    releaseDate,
    backdropPath,
  ];

  static const List<Movie> dummyMovies = [
    Movie(
      id: 1,
      title: 'Free Guy',
      overview:
          'Bank teller discovers he is a background player in an open world video game.',
      posterPath: '/xmbU4XBJ0s8PTpdJDjFaD2mYPr.jpg',
      genre: 'Comedy',
      genres: ['Comedy', 'Action', 'Adventure', 'Sci-Fi'],
      releaseDate: 'In Theaters August 13, 2021',
    ),
    Movie(
      id: 2,
      title: 'The King\'s Man',
      overview:
          'In the early years of the 20th century, the Kingsman agency is formed to stand against a cabal plotting a war to wipe out millions.',
      posterPath: '/nj5HmHRZsrYQEYYXyAusFv35erP.jpg',
      genre: 'Action',
      genres: ['Action', 'Thriller', 'Adventure', 'History'],
      releaseDate: 'In Theaters December 22, 2021',
    ),
    Movie(
      id: 3,
      title: 'Jojo Rabbit',
      overview:
          'A lonely German boy has his world view turned upside down when he discovers his single mother is hiding a young Jewish girl in their attic.',
      posterPath: '/7GsM4mtM0worCtIVeiQt28HdeeH.jpg',
      genre: 'Drama',
      genres: ['Drama', 'Comedy', 'War'],
      releaseDate: 'In Theaters October 18, 2019',
    ),
    Movie(
      id: 4,
      title: 'Spider-Man: No Way Home',
      overview:
          'Peter Parker is unmasked and no longer able to separate his normal life from the high-stakes of being a super-hero.',
      posterPath: '/1g0dhYtq4irTY1GPXvft6k4GY0d.jpg',
      genre: 'Fantasy',
      genres: ['Action', 'Adventure', 'Fantasy'],
      releaseDate: 'In Theaters December 17, 2021',
    ),
    Movie(
      id: 5,
      title: 'Dune',
      overview:
          'Paul Atreides, a brilliant and gifted young man born into a great destiny beyond his understanding, must travel to the most dangerous planet in the universe to ensure the future of his family and his people.',
      posterPath: '/d5NXSklXo0qyIYkgV94XAgMIckC.jpg',
      genre: 'Sci-Fi',
      genres: ['Sci-Fi', 'Adventure'],
      releaseDate: 'In Theaters October 22, 2021',
    ),
    Movie(
      id: 6,
      title: 'Encanto',
      overview:
          'The tale of an extraordinary family, the Madrigals, who live hidden in the mountains of Colombia, in a magical house, in a vibrant town, in a wondrous, charmed place called an Encanto.',
      posterPath: '/4j0PNHkMr5ax3IA8tjtxcmPU3QT.jpg',
      genre: 'Family',
      genres: ['Animation', 'Comedy', 'Family', 'Fantasy'],
      releaseDate: 'In Theaters November 24, 2021',
    ),
    // Search result examples from design
    Movie(
      id: 7,
      title: 'Timeless',
      overview:
          'An unlikely trio travel through time to battle unknown criminals in order to protect history as we know it.',
      posterPath: '/vQWrc55o125fGvF1l6WbH46d0Kj.jpg', // Placeholder ID
      genre: 'Fantasy',
      genres: ['Drama', 'Action', 'Adventure'],
    ),
    Movie(
      id: 8,
      title: 'In Time',
      overview:
          'In a future where people stop aging at 25, but are engineered to live only one more year, having the means to buy your way out of the situation is a shot at immortal youth.',
      posterPath: '/3Hp36b5Hh7XnQk8i5q36gJ8k5.jpg', // Placeholder ID
      genre: 'Sci-Fi',
      genres: ['Action', 'Sci-Fi', 'Thriller'],
    ),
    Movie(
      id: 9,
      title: 'A Time To Kill',
      overview:
          'A young lawyer defends a black man accused of murdering two white men who raped his ten-year-old daughter.',
      posterPath: '/mF5l3A0g0p1k5k3p1k3p1k3p1.jpg', // Placeholder ID
      genre: 'Crime',
      genres: ['Drama', 'Thriller', 'Crime'],
    ),
  ];
}
