import '../../domain/entities/pokemon.dart';

class PokemonModel extends Pokemon {
  PokemonModel({
    required int id,
    required String name,
    required String imagenUrl,
  }) : super(id: id, name: name, imagenUrl: imagenUrl);

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    final url = json["url"];
    final parts = url.split("/");

    // id viene casi al final de la URL
    final id = int.parse(parts[parts.length - 2]);

    // SIN espacio al inicio
    final imgUrl =
        "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png";

    return PokemonModel(
      id: id,
      name: json["name"],
      imagenUrl: imgUrl,
    );
  }
}
