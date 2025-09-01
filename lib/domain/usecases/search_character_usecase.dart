import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/domain/repository/character_repository.dart';

class SearchCharacterUseCase {
  final CharacterRepository characterRepository;

  SearchCharacterUseCase(this.characterRepository);

  Future<List<CharacterEntity>> call(SearchCharacterParams params) async {
    return await characterRepository.searchCharacter(params.query);
  }
}

class SearchCharacterParams {
  final String query;

  SearchCharacterParams({required this.query});
}
