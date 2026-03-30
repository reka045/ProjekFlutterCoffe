import 'package:flutter/material.dart';
import 'MenuPage.dart';

class PilihMenuPage extends StatelessWidget {
  const PilihMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> menu = [
      {
        "name": "Coffe Aren",
        "image": "assets/coffe_aren.jpg",
        "price": "\$ 4.53",
      },
      {
        "name": "Espresso",
        "image": "assets/espresso.jpg",
        "price": "\$ 3.90",
      },
      {
        "name": "Cappucino",
        "image": "assets/coffe.jpg",
        "price": "\$ 4.50",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pilih Menu"),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: menu.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          final item = menu[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MenuPage(
                    name: item["name"]!,
                    image: item["image"]!,
                    price: item["price"]!,
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// IMAGE
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20)),
                    child: Image.asset(
                      item["image"]!,
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  /// TEXT
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["name"]!,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item["price"]!,
                          style: const TextStyle(
                              color: Colors.orange),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}