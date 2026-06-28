import 'package:flutter/material.dart';
import '../models/recipe.dart';

void showRecipeDetail(BuildContext context, Recipe recipe) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            recipe.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            recipe.description,
            style: TextStyle(color: Colors.grey.shade700),
          ),
          const SizedBox(height: 16),
          const Text(
            'Ingredients:',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: recipe.ingredients
                .map((i) => Chip(
              label: Text(i),
              backgroundColor: Colors.orange.shade50,
            ))
                .toList(),
          ),
        ],
      ),
    ),
  );
}