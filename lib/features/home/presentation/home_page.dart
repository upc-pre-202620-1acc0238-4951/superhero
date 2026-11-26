import 'package:flutter/material.dart';
import 'package:superhero/features/home/presentation/home_view_model.dart';

class HomePage extends StatelessWidget {
  const new({super.key, required this.viewModel});
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        return Scaffold(
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  onSubmitted: (query) {
                    viewModel.searchHeroes(query);
                  },
                  decoration: const InputDecoration(
                    labelText: 'Search for a superhero',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              if (viewModel.isLoading)
                const CircularProgressIndicator()
              else if (viewModel.errorMessage != null)
                Text(viewModel.errorMessage!)
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: viewModel.heroes.length,
                    itemBuilder: (context, index) {
                      final hero = viewModel.heroes[index];
                      return ListTile(
                        title: Text(hero.name),
                        subtitle: Text('ID: ${hero.id}'),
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
