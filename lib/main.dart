import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_api/locator_service.dart';
import 'package:rick_and_morty_api/presentation/bloc/character_list/character_list_cubit.dart';
import 'package:rick_and_morty_api/presentation/bloc/favorites_list/favorite_list_cubit.dart';
import 'package:rick_and_morty_api/presentation/bloc/search/search_bloc.dart';
import 'package:rick_and_morty_api/presentation/bloc/theme/theme_cubit.dart';
import 'package:rick_and_morty_api/presentation/bloc/theme/theme_state.dart';
import 'package:rick_and_morty_api/presentation/pages/general_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CharacterListCubit>(
          create: (context) => sl<CharacterListCubit>()..loadCharacter(),
        ),
        BlocProvider<CharacterSearchBloc>(
          create: (context) => sl<CharacterSearchBloc>(),
        ),
        BlocProvider<FavoriteListCubit>(
          create: (context) => sl<FavoriteListCubit>()..loadFavorite(),
        ),
        BlocProvider<ThemeCubit>(create: (context) => sl<ThemeCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme:
                state is ThemeDark
                    ? ThemeData.dark(useMaterial3: true)
                    : ThemeData.light(useMaterial3: true),
            home: GeneralPage(),
          );
        },
      ),
    );
  }
}
