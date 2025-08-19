class TvShow {
  final int id;
  final String title;
  final int year;
  final List<String> creator;
  final String rating;
  final List<String> genre;
  final int runtimeInMinutes;
  final int episodes;
  final String image;

  TvShow({
    required this.id,
    required this.title,
    required this.year,
    required this.creator,
    required this.rating,
    required this.genre,
    required this.runtimeInMinutes,
    required this.episodes,
    required this.image,
  });

  factory TvShow.fromJson(Map<String, dynamic> json) {
    return TvShow(
      id: json['id'],
      title: json['title'],
      year: json['year'],
      creator: List<String>.from(json['creator']),
      rating: json['rating'],
      genre: List<String>.from(json['genre']),
      runtimeInMinutes: json['runtime_in_minutes'],
      episodes: json['episodes'],
      image: json['image'],
    );
  }
}
