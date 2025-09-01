import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/domain/repository/character_repository.dart';

class GetAllCharactersUseCase {
  final CharacterRepository characterRepository;

  GetAllCharactersUseCase(this.characterRepository);

  Future<List<CharacterEntity>> call(PageCharacterParams params) async {
    return await characterRepository.getAllCharacters(params.page);
  }
}

class PageCharacterParams {
  final int page;

  PageCharacterParams({required this.page});
}
