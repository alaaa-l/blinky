enum Category { healthyLife, category2 }

class Meal {
  const Meal({
    required this.imgPath,
    required this.offer,

    required this.price,
    required this.category,
    required this.title,
  });
  final String title;
  final Category category;
  final double price;
  final double offer;

  final String imgPath;
}
