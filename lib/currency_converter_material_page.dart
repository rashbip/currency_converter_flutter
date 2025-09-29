import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() =>
      _CurrencyConverterMaterialPageState();
}

class _CurrencyConverterMaterialPageState
    extends State<CurrencyConverterMaterialPage> {
  // ------------------------------
  // 1️⃣ State variables
  // ------------------------------
  // This will hold the final converted result
  double result = 0;

  // Controller to read the user’s input from the TextField
  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // ------------------------------
    // 2️⃣ Result text widget
    // ------------------------------
    // Shows the converted value
    Widget textRes = Text(
      "BDT:${result.toStringAsFixed(2)}", // show 2 decimal places
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 45,
        color: Colors.white,
      ),
    );

    // ------------------------------
    // 3️⃣ Input border style
    // ------------------------------
    const border = OutlineInputBorder(
      borderSide: BorderSide(width: 1, style: BorderStyle.solid),
      borderRadius: BorderRadius.all(Radius.circular(5)),
    );

    // ------------------------------
    // 4️⃣ Input field
    // ------------------------------
    final Widget textInput = Padding(
      padding: const EdgeInsets.all(8),
      child: TextField(
        // Visual settings
        decoration: InputDecoration(
          hintText: "Enter Amount in Euro:",
          hintStyle: const TextStyle(color: Colors.black, fontSize: 20),
          prefixIcon: const Icon(Icons.euro), // euro icon inside the box
          prefixIconColor: Colors.black,
          filled: true,
          fillColor: Colors.white,
          focusedBorder: border, // border when selected
          enabledBorder: border, // border normally
        ),

        // Text appearance inside the box
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),

        // Only allow numbers & decimals
        keyboardType: const TextInputType.numberWithOptions(decimal: true),

        // Controller → this connects the box with our variable
        controller: textEditingController,
      ),
    );

    // ------------------------------
    // 5️⃣ Convert button
    // ------------------------------
    final convertButton = Padding(
      padding: const EdgeInsets.all(10),
      child: TextButton(
        onPressed: () {
          // When the button is clicked, update result
          setState(() {
            // Parse input text → if invalid, return 0
            result = double.tryParse(textEditingController.text) ?? 0;

            // Conversion logic (example: Euro → BDT)
            result = result * 142.65;
          });
        },
        style: TextButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
          foregroundColor: Colors.white,
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        child: const Text(
          'Convert',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );

    // ------------------------------
    // 6️⃣ Build the page layout
    // ------------------------------
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        elevation: 0,
        title: const Text(
          "Currency Converter",
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            textRes,     // Show result first
            textInput,   // Input field
            convertButton, // Button
          ],
        ),
      ),
    );
  }
}
