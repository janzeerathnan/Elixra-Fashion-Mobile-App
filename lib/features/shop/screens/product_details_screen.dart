import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:luxe_fashion/features/cart/providers/cart_provider.dart';
import 'package:luxe_fashion/features/shop/models/product_model.dart';
import 'package:luxe_fashion/features/checkout/screens/checkout_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  String? _selectedSize;

  @override
  void initState() {
    super.initState();
    if (widget.product.sizes.isNotEmpty) {
      _selectedSize = widget.product.sizes.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  widget.product.imageUrl,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              widget.product.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              'Rs. ${widget.product.price.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 20),
            const Text(
              'SELECT SIZE',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            Wrap(
              spacing: 8,
              children: widget.product.sizes
                  .map(
                    (size) => ChoiceChip(
                      label: Text(size),
                      selected: _selectedSize == size,
                      onSelected: (selected) {
                        setState(() {
                          _selectedSize = size;
                        });
                      },
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),
            Text(widget.product.description),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_selectedSize != null) {
                    Provider.of<CartProvider>(
                      context,
                      listen: false,
                    ).addToCart(widget.product, _selectedSize!);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CheckoutScreen()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please select a size first'),
                      ),
                    );
                  }
                },
                child: const Text('Add to Cart & Checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
