import 'package:blinky_app/data/dummy_data.dart';
import 'package:blinky_app/models/meal.dart';
import 'package:blinky_app/widgets/item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    List<Meal> meals = dummy_meals;
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text(
                      'Special Offer',
                      style: TextStyle(
                        color: Color.fromARGB(255, 235, 61, 36),

                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 255, 149, 102),

                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Center(
                        child: Text(
                          '%',
                          style: TextStyle(
                            color: Color.fromARGB(255, 235, 61, 36),
                          ),
                        ),
                      ),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'See All',
                        style: TextStyle(
                          color: Color.fromARGB(255, 254, 107, 1),

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ItemCard(meal: dummy_meals[0]),
            ],
          ),
        ),
      ),
    );
  }
}
