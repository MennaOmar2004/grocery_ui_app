class CartProductModel {
  String image;
  String title;
  String supTitle;
  int count;
  double price;

  CartProductModel({
    required this.image,
    required this.title,
    required this.count,
    required this.supTitle,
    required this.price,
  });
}

List<CartProductModel> cartItems = [
  CartProductModel(
    image: "assets/pepper.png",
    title: "Bell Pepper Red",
    count: 1,
    supTitle: "1kg, Price",
    price: 4.99,
  ),
  CartProductModel(
    image: "assets/eggs.png",
    title: "Egg Chicken Red",
    count: 1,
    supTitle: "4pcs, Price",
    price: 1.99,
  ),
  CartProductModel(
    image: "assets/banana.png",
    title: "Organic Bananas",
    count: 1,
    supTitle: "12kg, Price",
    price: 3.00,
  ),
  CartProductModel(
    image: "assets/ginger.png",
    title: "Ginger",
    count: 1,
    supTitle: "250gm, Price",
    price: 2.99,
  ),
];
