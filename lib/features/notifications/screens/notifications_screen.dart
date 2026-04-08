import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text('TODAY', style: TextStyle(fontWeight: FontWeight.bold)),
          ListTile(leading: Icon(Icons.local_offer, color: Colors.amber), title: Text('Your order #12345 has been shipped!'), subtitle: Text('Your premium selection is on the way to your doorstep.')),
          ListTile(leading: Icon(Icons.card_giftcard), title: Text('Exclusive Early Access: The Autumn Drop is here.'), subtitle: Text('Shop Now')),
          Divider(),
          Text('YESTERDAY', style: TextStyle(fontWeight: FontWeight.bold)),
          ListTile(leading: Icon(Icons.favorite, color: Colors.red), title: Text('An item in your wishlist is now back in stock!'), subtitle: Text('The Silk Dress in Midnight is now available on your size.')),
          Divider(),
          Text('LAST WEEK', style: TextStyle(fontWeight: FontWeight.bold)),
          ListTile(leading: Icon(Icons.style), title: Text('New Lookbook: 5 ways to style your trench coat.'), subtitle: Text('Check out our latest editorial with our trend guides.')),
        ],
      ),
    );
  }
}