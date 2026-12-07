import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sushi_app/components/button.dart';
import 'package:sushi_app/models/food.dart';
import 'package:sushi_app/models/shop.dart';
import 'package:sushi_app/themes/colors.dart';

class FoodDetails extends StatefulWidget {
  final Food food;
  const FoodDetails({super.key, required this.food});

  @override
  State<FoodDetails> createState() => _FoodDetailsState();
}

class _FoodDetailsState extends State<FoodDetails> {
  // quantity

  int quantityCount = 0;

  // decrement count
  void decrementCount() {
    setState(() {
      if(quantityCount > 0) {
        quantityCount--;
      }
    });
  }

  //increment count
  void incrementQuantity() {
    setState(() {
      quantityCount++;
    });
  }

  //add to cart

  void addToCart() {
    // only add ro cart if there is something in the cart
    if(quantityCount > 0) {
      // get access to shop
      final shop = context.read<Shop>();

      // add to cart
      shop.addToCart(widget.food, quantityCount);

      // let the user know is was successfull

      showDialog(
        context: context, 
        barrierDismissible: false,
        builder:(context) => AlertDialog(
          backgroundColor: primaryColor,
          content: Text(
            'Successfully added to cart',
            style: TextStyle(
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          actions: [
            IconButton(
              onPressed: () {
                // pop once to remove dialog box
                Navigator.pop(context);

                // pop again to go previous box
                Navigator.pop(context);
              }, 
              icon: const Icon(
                Icons.done,
                color: Colors.white,
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.grey[900],
      ),
      body: Column(
        children: [
          // listview of food details
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: ListView(
                children: [
                  // image
                  Image.asset(widget.food.imagePath, height: 200),
                  SizedBox(height: 25),
                  Row(
                    children: [
                      // star icon
                      Icon(Icons.star, color: Colors.yellow[800]),
                      const SizedBox(width: 5),
                      //rating
                      Text(
                        widget.food.rating,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // food name
                  Text(
                    widget.food.name,
                    style: TextStyle(
                      color: Colors.grey[900],
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 10),
                  // description
                  Text(
                    'Delicate sliced, fresh salmon drapes elegantly over a pillow of perfectly season sushi rice',
                    style: TextStyle(
                      color: Colors.grey[900],
                      fontSize: 14,
                      height: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),

          //price quantity + button
          Container(
            padding: EdgeInsets.all(25),
            color: primaryColor,
            child: Column(
              children: [
                // price + quntity
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$' + widget.food.price,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Row(
                      children: [
                        // minus button
                        Container(
                          decoration: BoxDecoration(
                            color: secondaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: decrementCount,
                            icon: Icon(Icons.remove, color: Colors.white),
                          ),
                        ),
                        SizedBox(
                          width: 40,
                          child: Center(
                            child: Text(
                              quantityCount.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                        // quantity count
                        Container(
                          decoration: BoxDecoration(
                            color: secondaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: incrementQuantity,
                            icon: Icon(Icons.add, color: Colors.white),
                          ),
                        ),
                        // plus button
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                // add to cart button
                MyButton(
                  title: 'Add To Cart', 
                  onPressed: addToCart
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
