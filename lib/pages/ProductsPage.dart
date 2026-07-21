import 'package:flutter/material.dart';
import 'package:shop_in/pages/Modules.dart';

class Products extends StatelessWidget {
  const Products({super.key});

  @override
  Widget build(BuildContext context) {
    Product product=Product(image: "assets/images/chair.png", name: "chair", price: 124, color: Colors.blue, stars: 4.7, review: 124);
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        title: Text("Product List"),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
      ),
      body: PageView(
        children: [
          GridView.builder(
            itemCount: 10,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: 0.7,
              crossAxisCount: 2,
            ),
            itemBuilder: (context, index) {
              return  Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
                    Expanded(child: Stack(
                      children: [
                        Positioned.fill(child: Container(
                          decoration:BoxDecoration(
                            color: Color(0xFF84A7AB),
                            borderRadius: .circular(24),
                          ),
                          padding: EdgeInsets.all(16),
                          child: Image.asset(product.image, fit: BoxFit.contain,)))
                      ],
                    )),
                    Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.0),
                child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                Text(
                '\$879.00',
                style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2440),
                ),
                ),
                IconButton(onPressed: (){}, icon: Icon(Icons.more_horiz))
                  ],
                ))]),
              );
            },
          ),
        ],
      ),
    );
  }
}
