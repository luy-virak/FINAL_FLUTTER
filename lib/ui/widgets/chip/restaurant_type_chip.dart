// Widget to display a restaurant type chip
import 'package:flutter/material.dart';

Chip restaurantTypeChip(String label, Color color) {
  return Chip(
    label: Text(label),
    backgroundColor: color,
  );
}