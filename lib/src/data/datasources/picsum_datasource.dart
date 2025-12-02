import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/photo_model.dart';

class PicsumDataSource {
  final String baseUrl = 'https://picsum.photos/v2/list';

  Future<List<PhotoModel>> fetchPhotos({
    required int page,
    required int limit,
  }) async {
    final uri = Uri.parse('$baseUrl?page=$page&limit=$limit');
    final resp = await http.get(uri);

    if (resp.statusCode != 200) {
      throw Exception('Error al consumir la API de Picsum');
    }

    final List<dynamic> data = jsonDecode(resp.body);
    return data
        .map((e) => PhotoModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
