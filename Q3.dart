class Movie {
  String rating;
  String studio;
  String title;

  Movie({this.rating = 'PG', required this.studio, required this.title});
 static List<Movie> getPg(List<Movie> films) {
    List<Movie> newFilms = [];
    for (var film in films) {
      if (film.rating.trim() == 'PG') {
        newFilms.add(film);
        print(film.title);
      }
    }
    return newFilms;
  }
}

void main() {
  Movie m1 = Movie(studio: 'Marvel', title: 'Spider man', rating: 'PG13');
  Movie m3 = Movie(studio: 'Eon Productions', title: 'Casino Royale', rating: ' PG13');
  Movie m2 = Movie(studio: 'Dc', title: 'Bat man', rating: 'PG');

  List<Movie> m = Movie.getPg([m1, m2, m3]);
  print(m.length);
}
