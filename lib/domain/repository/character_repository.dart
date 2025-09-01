import 'package:rick_and_morty_api/domain/entites/character_entity.dart';

abstract class CharacterRepository {
  Future<List<CharacterEntity>> getAllCharacters(int page);
  Future<List<CharacterEntity>> searchCharacter(String query);
}
