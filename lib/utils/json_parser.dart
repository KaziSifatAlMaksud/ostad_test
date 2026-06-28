import 'dart:convert';
import '../models/recipe.dart';

List<Recipe> parseRecipes(String jsonString) {
  final Map<String, dynamic> data = jsonDecode(jsonString);
  final List<dynamic> recipeList  = data['recipes'];
  return recipeList.map((item) => Recipe.fromJson(item)).toList();
}