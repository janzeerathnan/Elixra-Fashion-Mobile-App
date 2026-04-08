import 'package:flutter/material.dart';

import 'package:luxe_fashion/features/shop/screens/product_details_screen.dart';
import 'package:luxe_fashion/features/shop/widgets/product_card.dart';
import 'package:luxe_fashion/core/data/app_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero banner
            Stack(
              children: [
                Image.network(
                  'https://picsum.photos/id/1016/600/400',
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                const Positioned(
                  bottom: 40,
                  left: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'REDEFINE YOUR STYLE',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Luxe collections for the modern gentleman',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'THE MONACO COLLECTION',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  // Trending categories grid (simplified)
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    childAspectRatio: 1.6,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: [
                      _categoryCard(
                        'Summer Collection',
                        'https://picsum.photos/id/201/300/200',
                      ),
                      _categoryCard(
                        'Evening Wear',
                        'https://picsum.photos/id/29/300/200',
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Just For You',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 280,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        ...AppData.products
                            .take(6)
                            .map(
                              (product) => Container(
                                width: 160,
                                margin: const EdgeInsets.only(right: 12),
                                child: ProductCard(
                                  product: product,
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ProductDetailsScreen(
                                        product: product,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        // more cards...
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryCard(String title, String img) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(img, fit: BoxFit.cover),
          Container(color: Colors.black.withValues(alpha: 0.3)),
          Center(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
