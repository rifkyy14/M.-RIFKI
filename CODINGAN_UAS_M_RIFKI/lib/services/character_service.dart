import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pertemuan_12/models/character.dart';

class CharacterService {
  static const String _baseUrl = "https://pokeapi.co/api/v2/pokemon";

  Future<List<Character>> getCharacter() async {
    try {
      // Ambil list Pokemon dengan limit 20
      final response = await http.get(Uri.parse('$_baseUrl?limit=20'));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final List results = jsonData['results'];

        // Ambil detail setiap Pokemon
        List<Character> characters = [];
        
        for (int i = 0; i < results.length; i++) {
          final pokemonUrl = results[i]['url'];
          final detailResponse = await http.get(Uri.parse(pokemonUrl));
          
          if (detailResponse.statusCode == 200) {
            final pokemonData = json.decode(detailResponse.body);
            characters.add(Character.fromJson(pokemonData));
          }
        }

        return characters;
      } else {
        throw Exception("Gagal mengambil data character!");
      }
    } catch (e) {
      throw Exception("Gagal mengambil data character: $e");
    }
  }
}
