import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../assets/data/recipe.dart';
import '../utils/json_parser.dart';
import '../widgets/recipe_detail_sheet.dart';

class RecipeListScreen extends StatefulWidget {
  const RecipeListScreen({super.key});

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  late final List<Recipe> _recipes;

  @override
  void initState() {
    super.initState();
    _recipes = parseRecipes(recipeJson);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🍽️ Recipe Book'),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: _recipes.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final recipe = _recipes[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.deepOrange.shade100,
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
            ),
            title: Text(
              recipe.title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            subtitle: Text(
              recipe.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.grey.shade600),
            ),
            trailing: Chip(
              label: Text('${recipe.ingredients.length} ingredients'),
              backgroundColor: Colors.orange.shade50,
            ),
            onTap: () => showRecipeDetail(context, recipe),
          );
        },
      ),
    );
  }
}