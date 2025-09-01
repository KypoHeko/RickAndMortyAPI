import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_api/presentation/bloc/theme/theme_cubit.dart';
import 'package:rick_and_morty_api/presentation/pages/characters_list_page.dart';
import 'package:rick_and_morty_api/presentation/pages/favorites_list_page.dart';
import 'package:rick_and_morty_api/presentation/widgets/custom_search_delegate.dart';

class GeneralPage extends StatefulWidget {
  const GeneralPage({super.key});

  @override
  State<GeneralPage> createState() => _GeneralPageState();
}

class _GeneralPageState extends State<GeneralPage> {
  int _currentIndex = 0;
  final List<Widget> _screens = [CharactersListPage(), FavoritesListPage()];

  void _onItemTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.read<ThemeCubit>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            themeCubit.toggleTheme();
          },
          icon: Icon(
            Theme.of(context).brightness == Brightness.dark
                ? Icons.light_mode
                : Icons.dark_mode,
          ),
        ),
        title: Text(_currentIndex == 0 ? 'Characters' : 'Favorites'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              showSearch(context: context, delegate: CustomSearchDelegate());
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Characters'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
        ],
        currentIndex: _currentIndex,
        selectedItemColor: Colors.amber,
        onTap: _onItemTap,
      ),
    );
  }
}
