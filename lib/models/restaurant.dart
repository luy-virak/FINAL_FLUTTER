import 'restaurant_type.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final int stars = 4; // Defaulting stars to 4 for demonstration
 
  Restaurant({required this.name, required this.address, required this.type});
}
