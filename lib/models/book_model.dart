
class BookModel {
  final int id;
  final String title;
  final String author;
  final double rating;
  final String genre;
  final int pageCount;
  final String description;
  final String coverImage;

  BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.rating,
    required this.genre,
    required this.pageCount,
    required this.description,
    required this.coverImage,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title']?.toString() ?? 'Untitled',
      author: json['author']?.toString() ?? 'Unknown Author',
      rating: double.tryParse(
        json['rating'].toString(),
      ) ??
          0.0,
      genre: json['genre']?.toString() ?? '',
      pageCount: int.tryParse(
        json['pageCount'].toString(),
      ) ??
          0,
      description:
      json['description']?.toString() ?? '',
      coverImage:
      json['coverImage']?.toString() ?? '',
    );
  }
}
