import 'package:flutter/material.dart';
import 'package:pertemuan_12/models/character.dart';
import 'package:pertemuan_12/pages/character_detail_page.dart';

class CharacterCard extends StatelessWidget {
  final Character character;

  const CharacterCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CharacterDetailPage(character: character),
            ),
          );
        },
        leading: CircleAvatar(
          backgroundImage: NetworkImage(character.imageUrl),
        ),
        title: Text(character.name),
        subtitle: Text(character.gender),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
