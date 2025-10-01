import 'package:flutter/material.dart';
import '../components/detailscreencomponent/property_card.dart';
import '../components/detailscreencomponent/wishlist_data.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Wishlist"),
        leading: BackButton(onPressed: () => Navigator.pop(context)),
      ),
      body: wishlist.isEmpty
          ?  Center(child: Text("No bookmarked properties"))
          : ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: wishlist.length,
        itemBuilder: (context, index) {
          final property = wishlist[index];
          return Container(
            margin:  EdgeInsets.only(bottom: 12),
            child: PropertyCard(
              imageUrl: property.imageUrl,
              title: property.title,
              address: property.address,
              beds: property.beds,
              baths: property.baths,
              garage: property.garage,
            ),
          );
        },
      ),
    );
  }
}
