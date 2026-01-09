// Widget to display a restaurant stars chip
import 'package:flutter/material.dart';

Chip starsChip(int stars) {
  return Chip(
    label: Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        stars,
        (index) => const Icon(
          Icons.star,
          color: Colors.amber,
          size: 16,
        ),
      ),
    ),
    backgroundColor: Colors.grey[200],
  );
}