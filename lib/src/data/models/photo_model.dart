import '../../domain/entities/photo.dart';

class PhotoModel extends Photo {
  PhotoModel({
    required String id,
    required String author,
    required String imageUrl,
  }) : super(id: id, author: author, imageUrl: imageUrl);

  factory PhotoModel.fromJson(Map<String, dynamic> json) {
    return PhotoModel(
      id: json['id'].toString(),
      author: json['author'] ?? '',
      imageUrl: json['download_url'] ?? '',
    );
  }
}
