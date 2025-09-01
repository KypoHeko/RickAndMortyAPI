import 'package:flutter/material.dart';
import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/presentation/pages/character_detail_page.dart';
import 'package:rick_and_morty_api/presentation/widgets/character_cache_image.dart';
import 'package:rick_and_morty_api/presentation/widgets/favorite_button.dart';

class SearchResult extends StatelessWidget {
  const SearchResult({super.key, required this.characterResult});

  final CharacterEntity characterResult;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => CharacterDetailPage(character: characterResult),
          ),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 2.0,
        child: Row(
          children: [
            SizedBox(
              height: 100,
              width: 100,
              child: CharacterCacheImage(
                imageUrl: characterResult.image,
                width: 100,
                height: 100,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  characterResult.name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26.0),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            FavoriteButton(character: characterResult),
          ],
        ),
      ),
    );
  }
}
