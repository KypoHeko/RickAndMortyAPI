import 'package:rick_and_morty_api/core/failure.dart';
import 'package:rick_and_morty_api/core/network_info.dart';
import 'package:rick_and_morty_api/data/datasources/character_local_data_source.dart';
import 'package:rick_and_morty_api/data/datasources/character_remote_data_source.dart';
import 'package:rick_and_morty_api/data/models/character_model.dart';
import 'package:rick_and_morty_api/domain/entites/character_entity.dart';
import 'package:rick_and_morty_api/domain/repository/character_repository.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterRemoteDataSource remoteDataSource;
  final CharacterLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  CharacterRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<List<CharacterEntity>> getAllCharacters(int page) async {
    final characterModels = await _getCharacters(() {
      return remoteDataSource.getAllCharacters(page);
    });
    return characterModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<CharacterEntity>> searchCharacter(String query) async {
    final characterModels = await _getCharacters(() {
      return remoteDataSource.searchCharacter(query);
    });
    return characterModels.map((model) => model.toEntity()).toList();
  }

  Future<List<CharacterModel>> _getCharacters(
    Future<List<CharacterModel>> Function() getCharacters,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteCharacter = await getCharacters();
        localDataSource.charactersToCache(remoteCharacter);
        return remoteCharacter;
      } catch (e) {
        throw ServerFailure();
      }
    } else {
      try {
        final localCharacter = await localDataSource.getCharactersFromCache();
        return localCharacter;
      } catch (e) {
        throw CacheFailure();
      }
    }
  }
}
