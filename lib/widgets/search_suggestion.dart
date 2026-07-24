import 'package:demoproject/providers/search_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SearchSuggestions extends StatelessWidget {
  const SearchSuggestions({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SearchProvider>(
      builder: (context, provider, child) {
        if (provider.suggestions.isEmpty) {
          return const SizedBox();
        }

        return Card(
          elevation: 5,
          margin: EdgeInsets.zero,
          child: SizedBox(
            height: 250,
            child: ListView.builder(
              itemCount: provider.suggestions.length,
              itemBuilder: (context, index) {
                final place = provider.suggestions[index];

                return ListTile(
                  leading: const Icon(
                    Icons.location_on,
                    color: Colors.blue,
                  ),
                  title: Text(
                    place["properties"]["label"],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () async {
                    await provider.selectSuggestion(
                      place,
                      context,
                    );
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}