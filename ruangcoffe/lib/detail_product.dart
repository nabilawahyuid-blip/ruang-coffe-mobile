import 'package:flutter/material.dart';
import 'cart_screen.dart'; // Import the cart_screen.dart file

class DetailProduct extends StatefulWidget {
  @override
  _DetailProductState createState() => _DetailProductState();
}

class _DetailProductState extends State<DetailProduct> {
  String selectedTemperature = 'Cold';
  String selectedSize = 'Regular';
  String selectedMilkOption = 'Fresh Milk';
  String selectedSugar = 'Normal Sugar';
  String selectedIce = 'Normal Ice';
  List<String> selectedToppings = [];

  final Color starbucksGreen = Color(0xFF036635); // Updated Starbucks Green color

  void toggleSelection(String category, String value) {
    setState(() {
      switch (category) {
        case 'Temperature':
          selectedTemperature = value;
          break;
        case 'Size':
          selectedSize = value;
          break;
        case 'Milk':
          selectedMilkOption = value;
          break;
        case 'Sugar':
          selectedSugar = value;
          break;
        case 'Ice':
          selectedIce = value;
          break;
        case 'Topping':
          if (selectedToppings.contains(value)) {
            selectedToppings.remove(value);
          } else {
            selectedToppings.add(value);
          }
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dreamy Choco Orange'),
        backgroundColor: starbucksGreen, // Use the updated Starbucks Green
      ),
      body: SingleChildScrollView( // Wrap the body with SingleChildScrollView
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset('assets/images/6.png'), // Placeholder for product image
            SizedBox(height: 10),
            Text(
              'Rp 19.000',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: starbucksGreen),
            ),
            SizedBox(height: 10),
            buildSelectionRow('Suhu', ['Cold', 'Hot'], selectedTemperature, 'Temperature'),
            buildSelectionRow('Ukuran', ['Regular', 'Large', 'Jumbo'], selectedSize, 'Size'),
            buildSelectionRow('Milk Option', ['Fresh Milk', 'Oatside Milk'], selectedMilkOption, 'Milk'),
            buildSelectionRow('Sugar', ['Normal Sugar', 'Less Sugar'], selectedSugar, 'Sugar'),
            buildSelectionRow('Ice Level', ['Normal Ice', 'Less Ice', 'No Ice'], selectedIce, 'Ice'),
            SizedBox(height: 20),
            Text('Topping', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            buildToppingOptions(),
            SizedBox(height: 20), // Added spacing
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: starbucksGreen, // Use backgroundColor instead of primary
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: () {
                // Navigate to cart_screen.dart when the button is clicked
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CartScreen()),
                );
              },
              child: Text(
                'Keranjang Rp 19.000',
                style: TextStyle(color: Colors.white), // Change text color to white
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSelectionRow(String title, List<String> options, String selectedOption, String category) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Row(
          children: options.map((option) {
            bool isSelected = option == selectedOption;
            return GestureDetector(
              onTap: () => toggleSelection(category, option),
              child: Container(
                margin: EdgeInsets.only(right: 10),
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: isSelected ? starbucksGreen : Colors.white,
                  border: Border.all(color: starbucksGreen),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  option,
                  style: TextStyle(color: isSelected ? Colors.white : starbucksGreen),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget buildToppingOptions() {
    List<String> toppings = [
      'Grass Jelly', 'Golden Boba', 'Gula Aren', 'Juwara Beans', 'Kenangan Blend',
      'Oreo', 'Vanilla Syrup', 'Hazelnut Syrup', 'Caramel Syrup', 'Salted Caramel Sauce'
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: toppings.map((topping) {
        bool isSelected = selectedToppings.contains(topping);
        return GestureDetector(
          onTap: () => toggleSelection('Topping', topping),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: isSelected ? starbucksGreen : Colors.white,
              border: Border.all(color: starbucksGreen),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isSelected ? Icons.check : Icons.check_box_outline_blank,
                  color: isSelected ? Colors.white : starbucksGreen,
                  size: 16,
                ),
                SizedBox(width: 5),
                Text(
                  topping,
                  style: TextStyle(color: isSelected ? Colors.white : starbucksGreen),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
