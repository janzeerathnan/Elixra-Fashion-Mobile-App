import 'package:flutter/material.dart';
import 'package:luxe_fashion/shared/widgets/custom_button.dart';
import 'package:luxe_fashion/shared/widgets/custom_text_field.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final nameController = TextEditingController(text: 'Alexander Sterling');
  final addressController = TextEditingController(text: '742 Everest Terrace');
  final cityController = TextEditingController(text: 'Springfield');
  final stateController = TextEditingController(text: 'IL');
  final zipController = TextEditingController(text: '62704');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout (v2)')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Shipping Address',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            CustomTextField(label: 'FULL NAME', controller: nameController),
            const SizedBox(height: 12),
            CustomTextField(
              label: 'STREET ADDRESS',
              controller: addressController,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    label: 'CITY',
                    controller: cityController,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomTextField(
                    label: 'STATE',
                    controller: stateController,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomTextField(
                    label: 'ZIP',
                    controller: zipController,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            const Text(
              'Delivery Method',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const ListTile(
              leading: Icon(Icons.local_shipping),
              title: Text('Express Delivery'),
              subtitle: Text('2-3 business days • Rs. 15.00'),
              trailing: Text('Rs. 15.00'),
            ),
            const ListTile(
              leading: Icon(Icons.local_shipping_outlined),
              title: Text('Standard Shipping'),
              subtitle: Text('5-7 business days • Free'),
              trailing: Text('Free'),
            ),
            const SizedBox(height: 30),
            const Text(
              'Payment Method',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            CustomButton(text: ' Pay', onPressed: () {}),
            const SizedBox(height: 12),
            const Text('or pay with card'),
            const SizedBox(height: 20),
            CustomButton(
              text: 'PLACE ORDER',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Order placed successfully!')),
                );
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
    );
  }
}
