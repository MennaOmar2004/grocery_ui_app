class FavoriteProductModel {
  String image;
  String title;
  String supTitle;
  double price;

  FavoriteProductModel({
    required this.image,
    required this.title,
    required this.supTitle,
    required this.price,
  });
}

List<FavoriteProductModel> favItems = [
  FavoriteProductModel(
    image: "assets/cokacola.png",
    title: "Coca Cola Can",
    supTitle: "325ml, Price",
    price: 4.99,
  ),
  FavoriteProductModel(
    image: "assets/sprite.png",
    title: "Sprite Can",
    supTitle: "325ml, Price",
    price: 1.50,
  ),
  FavoriteProductModel(
    image: "assets/pepsi.png",
    title: "Pepsi Can ",
    supTitle: "330ml, Price",
    price: 4.99,
  ),
  FavoriteProductModel(
    image: "assets/apple_juice.png",
    title: "Apple & Grape Juice",
    supTitle: "2L, Price",
    price: 15.50,
  ),
  FavoriteProductModel(
    image: "assets/diet_coke.png",
    title: "Diet Coke",
    supTitle: "330ml, Price",
    price: 1.99,
  ),
  
];
