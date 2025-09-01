import 'package:flutter/material.dart';
import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/presentation/widgets/character_cache_image.dart';
import 'package:rick_and_morty_api/presentation/widgets/favorite_button.dart';

class CharacterDetailPage extends StatelessWidget {
  const CharacterDetailPage({super.key, required this.character});

  final CharacterEntity character;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Character'),
        centerTitle: true,
        actions: [FavoriteButton(character: character)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 24),
            Text(
              character.name,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 12),
            CharacterCacheImage(
              imageUrl: character.image,
              width: 260,
              height: 260,
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color:
                        character.status == 'Alive' ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  character.status,
                  style: TextStyle(fontSize: 16),
                  maxLines: 1,
                ),
              ],
            ),
            SizedBox(height: 16),
            if (character.type.isNotEmpty) ...buildText('Type', character.type),
            ...buildText('Gender:', character.gender),
            ...buildText(
              'Number of episodes:',
              character.episode.length.toString(),
            ),
            ...buildText('Species:', character.species),
            ...buildText('Last known location:', character.location['name']),
            ...buildText('Origin:', character.origin['name']),
            ...buildText('Was created:', character.created.toString()),
          ],
        ),
      ),
    );
  }

  List<Widget> buildText(String text, String value) {
    return [
      Text(text, style: TextStyle(color: Colors.grey[600])),
      SizedBox(height: 4),
      Text(value),
      SizedBox(height: 12),
    ];
  }
}
