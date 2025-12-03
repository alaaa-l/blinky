import 'package:blinky_app/models/meal.dart';
import 'package:blinky_app/providers/all_meals_provider.dart';
import 'package:blinky_app/providers/favorited_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ItemCard extends ConsumerWidget {
  const ItemCard({required this.meal, super.key});
  final Meal meal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteMeals = ref.watch(favoriteMealsProvider);
    final allMeals = ref.watch(MealsProvider);

    final isFavorite = favoriteMeals.contains(meal);
    final Map<Category, String> titles = {
      Category.healthyLife: "Healthy Life",
      Category.category2: "something",
    };
    double newPrice = meal.price - meal.price * (meal.offer / 100);
    return SizedBox(
      height: 390,
      width: 300,
      child: Card(
        color: Colors.white,
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  meal.imgPath,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 28,
                            width: 75,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 235, 107, 48),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: Text(
                                textAlign: TextAlign.center,
                                meal.offer.toStringAsFixed(1) + '% OFF',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                          Spacer(),

                          IconButton(
                            onPressed: () {
                              ref
                                  .read(favoriteMealsProvider.notifier)
                                  .toggleMealFavoriteStatus(meal);
                            },
                            icon: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,

                              color: Color.fromARGB(255, 255, 57, 30),
                              size: 30,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 50),
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Row(
                        children: [
                          Spacer(),
                          GestureDetector(
                            onTap: () {
                              ref.read(MealsProvider.notifier).addToMeals(meal);
                            },
                            child: Container(
                              height: 40,
                              width: 40,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(40),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 2,
                                    blurRadius: 7,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  '+',
                                  style: TextStyle(
                                    color: Colors.yellow,
                                    fontSize: 30,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      titles[meal.category].toString(),
                      style: TextStyle(color: Colors.grey, fontSize: 25),
                    ),
                    SizedBox(height: 10),
                    Text(
                      meal.title,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      '\$  ' + meal.price.toStringAsFixed(2),
                      style: TextStyle(
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: Colors.grey,
                        decorationThickness: 2,
                      ),
                    ),
                    Text(
                      '\$  ' + newPrice.toStringAsFixed(2),
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
