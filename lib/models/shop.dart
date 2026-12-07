import 'package:material_ui/material_ui.dart';
import 'package:sushi_app/models/food.dart';

class Shop extends ChangeNotifier {
  // food menu
  final List<Food> _foodMenu = [
    //salmon sushi
    Food(
      name: 'Salmon Sushi',
      price: '21.00',
      imagePath: 'assets/images/classic.png',
      rating: '4.9',
    ),
    // tuna
    Food(
      name: 'Basic Sushi',
      price: '10.00',
      imagePath: 'assets/images/basic.png',
      rating: '3.0',
    ),
    Food(
      name: 'Tuna Sushi',
      price: '23.00',
      imagePath: 'assets/images/tuna_sushi.png',
      rating: '2.5',
    ),
    Food(
      name: 'California Sushi',
      price: '25.00',
      imagePath: 'assets/images/california.png',
      rating: '4.7',
    ),
    Food(
      name: 'Onigiri Sushi',
      price: '30.00',
      imagePath: 'assets/images/ebat.png',
      rating: '5.0',
    ),
  ];

  // customer cart
  List<Food> _cart = [];

  // getter
  List<Food> get foodMenu => _foodMenu;
  List<Food> get cart => _cart;

  // add to cart

  void addToCart(Food foodItem, int quantity) {
    for(int i = 0; i < quantity; i++) {
      cart.add(foodItem);
    }
    notifyListeners();
  }

  //remove from cart
  void removeFromCart(Food food) {
    cart.remove(food);
    notifyListeners();
  }
}