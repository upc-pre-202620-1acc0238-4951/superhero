import 'package:flutter/material.dart';
import 'package:superhero/features/home/presentation/home_view_model.dart';
import 'package:superhero/features/home/domain/hero.dart' as hero;

class HomePage extends StatelessWidget {
  const new({super.key, required this._viewModel});
  final HomeViewModel _viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {

        List<hero.Hero> heroes = _viewModel.heroes;
        bool isLoading = _viewModel.isLoading;
        String? errorMessage = _viewModel.errorMessage;
        return Scaffold(
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  onSubmitted: (query) {
                    _viewModel.searchHeroes(query);
                  },
                  decoration: const InputDecoration(
                    labelText: 'Search for a superhero',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              if (isLoading)
                const CircularProgressIndicator()
              else if (errorMessage != null)
                Text(errorMessage)
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: heroes.length,
                    itemBuilder: (context, index) {
                      final hero.Hero item = heroes[index];
                      return ListTile(
                        title: Text(item.name)
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
