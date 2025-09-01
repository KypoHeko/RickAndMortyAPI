import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:rick_and_morty_api/core/network_info.dart';
import 'package:rick_and_morty_api/data/datasources/character_local_data_source.dart';
import 'package:rick_and_morty_api/data/datasources/character_remote_data_source.dart';
import 'package:rick_and_morty_api/data/datasources/favorite_local_data_source.dart';
import 'package:rick_and_morty_api/data/repositories/character_repository_impl.dart';
import 'package:rick_and_morty_api/data/repositories/favorite_repository_impl.dart';
import 'package:rick_and_morty_api/domain/repository/character_repository.dart';
import 'package:rick_and_morty_api/domain/repository/favorite_repository.dart';
import 'package:rick_and_morty_api/domain/usecases/get_all_characters_usecase.dart';
import 'package:rick_and_morty_api/domain/usecases/get_favorites_usecase.dart';
import 'package:rick_and_morty_api/domain/usecases/is_favorite_usecase.dart';
import 'package:rick_and_morty_api/domain/usecases/search_character_usecase.dart';
import 'package:rick_and_morty_api/domain/usecases/toggle_favorite_usecase.dart';
import 'package:rick_and_morty_api/presentation/bloc/character_list/character_list_cubit.dart';
import 'package:rick_and_morty_api/presentation/bloc/favorites_list/favorite_list_cubit.dart';
import 'package:rick_and_morty_api/presentation/bloc/search/search_bloc.dart';
import 'package:rick_and_morty_api/presentation/bloc/theme/theme_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerFactory(() => ThemeCubit());
  sl.registerFactory(() => CharacterListCubit(getAllCharacters: sl()));
  sl.registerFactory(() => CharacterSearchBloc(searchCharacter: sl()));
  sl.registerFactory(() => FavoriteListCubit(getAllFavorites: sl()));

  sl.registerLazySingleton(() => GetAllCharactersUseCase(sl()));
  sl.registerLazySingleton(() => SearchCharacterUseCase(sl()));
  sl.registerLazySingleton(() => GetFavoritesUseCase(sl()));
  sl.registerLazySingleton(() => ToggleFavoriteUseCase(sl()));
  sl.registerLazySingleton(() => IsFavoriteUseCase(sl()));

  sl.registerLazySingleton<CharacterRepository>(
    () => CharacterRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  sl.registerLazySingleton<CharacterRemoteDataSource>(
    () => CharacterRemoteDataSourceImpl(client: http.Client()),
  );
  sl.registerLazySingleton<CharacterLocalDataSource>(
    () => CharacterLocalDataSourceImpl(sharedPreferences: sl()),
  );
  sl.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton<FavoriteLocalDataSource>(
    () => FavoriteLocalDataSourceImpl(sharedPreferences: sl()),
  );

  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => InternetConnectionChecker.instance);
}
