class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl =
      'https://image.tmdb.org/t/p/w500'; // Standard size
  static const String backdropBaseUrl = 'https://image.tmdb.org/t/p/original';

  // JWT Token from User (New)
  static const String apiToken =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJjOWE2YTY5NWQ0ZjA1NDlhNGJmNGEyNGNhOTg0ZjI1MyIsIm5iZiI6MTc3MDE2NDc2NC45LCJzdWIiOiI2OTgyOTIxYzQ2NDgyMTgxZmEzMDExZTkiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.PKx0KoAIR9aymK84hHMh1_oM9hij62bfpttotbf1y9I';

  static const String moviesPath = '/movie';
  static const String upcomingMoviesPath = '$moviesPath/upcoming';
}
