import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../theme.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../widgets/chip/stars_chip.dart';
import 'restaurant_comments_form.dart';

class RestaurantDetailView extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantDetailView({super.key, required this.restaurant});

  @override
  State<RestaurantDetailView> createState() => _RestaurantDetailViewState();
}

class _RestaurantDetailViewState extends State<RestaurantDetailView> {
  final List<String> _comments = [];

  void onCreate() async {
    // Initialization code can go here if needed
    final newComment = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => const RestaurantCommentsView(),
      ),
    );
    
    if (newComment != null) {
      setState(() {
        _comments.add(newComment);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.secondary,
        
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Restaurant Header Section
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(color: AppColors.main),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    widget.restaurant.name,
                    style: const TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.restaurant.address,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      restaurantTypeChip(
                        widget.restaurant.type.name,
                        widget.restaurant.type.color,
                      ),
                      const SizedBox(width: 8),
                      starsChip(widget.restaurant.stars),
                    ],
                  ),
                ],
              ),
            ),
            // Reviews/Comments Section
            Container(
              padding: const EdgeInsets.all(16.0),
              color: AppColors.secondary,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Text(
                    'Reviews',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (_comments.isEmpty)
                    const Text(
                      'No comments yet. Be the first to add one!',
                      style: TextStyle(fontSize: 16,),
                      textAlign: TextAlign.center,
                      
                    )
                  else
                  ..._comments.map((comment) => _buildReviewItem(comment)),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 30, right: 16),
        child: FloatingActionButton(
          onPressed: onCreate,
          backgroundColor: const Color.fromARGB(255, 49, 132, 237),
          child: const Icon(Icons.add, color: Colors.white, size: 32),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildReviewItem(String reviewText) {
    return Container(
      alignment: Alignment.centerLeft,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.column,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        reviewText,
        style: TextStyle(fontSize: AppTexts.normal),
      ),
    );
  }
}