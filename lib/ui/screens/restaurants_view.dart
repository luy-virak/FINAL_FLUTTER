import 'package:flutter/material.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../../models/restaurant.dart';
import '../theme.dart';
import '../widgets/chip/stars_chip.dart';
import 'restaurant_detail_view.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Scaffold(
        backgroundColor: AppColors.secondary,
        body: Column(
          children: [
            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      isChecked = value ?? false;
                    });
                  },
                ),
                Text(
                  "Show Only Khmer Restaurants",
                  style: TextStyle(fontSize: AppTexts.normal),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: isChecked
                    ? widget.restaurants
                          .where((r) => r.type.name == 'khmer')
                          .length
                    : widget.restaurants.length,
                itemBuilder: (context, index) {
                  final filteredRestaurants = isChecked
                      ? widget.restaurants
                            .where((r) => r.type.name == 'khmer')
                            .toList()
                      : widget.restaurants;
                  final restaurant = filteredRestaurants[index];
                  final chip = restaurantTypeChip(
                    restaurant.type.name,
                    restaurant.type.color,
                  );
                  final stars = starsChip(restaurant.stars);
                  return Container(
                    
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: AppColors.column,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RestaurantDetailView(
                              restaurant: restaurant,
                            ),
                          ),
                        );
                      },
                      title: Text(
                        restaurant.name,
                        style: TextStyle(fontSize: AppTexts.normal),
                      ),
                      subtitle: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  stars,
                                  const SizedBox(width: 8),
                                  chip,
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ), // YOUR CODE
    );
  }
}
