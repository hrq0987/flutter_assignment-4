import 'package:flutter/material.dart';
import '../components/detailscreencomponent/property_card.dart';
import '../components/detailscreencomponent/small_property_card.dart';
import '../components/detailscreencomponent/wishlist_data.dart';

import 'wishlist_screen.dart';

class PropertyDetailScreen extends StatefulWidget {
  const PropertyDetailScreen({super.key});

  @override
  State<PropertyDetailScreen> createState() => _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends State<PropertyDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Location",
                          style: TextStyle(color: Colors.grey, fontSize: 14)),
                      Text("Los Angeles, CA",
                          style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16)),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) =>  WishlistScreen()),
                      ).then((_) => setState(() {}));
                    },
                    child: Container(
                      padding:  EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color:  Color(0xFFEAF1FF),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Stack(
                        children: [
                           Icon(Icons.bookmark_border),
                          if (wishlist.isNotEmpty)
                            Positioned(
                              right: 0,
                              top: 0,
                              child: CircleAvatar(
                                radius: 8,
                                backgroundColor: Colors.red,
                                child: Text(
                                  "${wishlist.length}",
                                  style:  TextStyle(
                                      fontSize: 10, color: Colors.white),
                                ),
                              ),
                            )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
               SizedBox(height: 20),
               Text(
                "Discover best \nsuitable property",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
               SizedBox(height: 16),
               Text("Best for you",
                  style: TextStyle(color: Colors.black)),
               SizedBox(height: 10),
              SizedBox(
                height: 260,
                child: PageView(
                  controller: PageController(viewportFraction: 0.9),
                  children:  [
                    PropertyCard(
                      imageUrl: "assets/images/img1.jpg",
                      title: "CRAFTSMAN HOUSE",
                      address: "520 N Btoudry Ave Los Angeles",
                      beds: 4,
                      baths: 4,
                      garage: 1,
                    ),
                    PropertyCard(
                      imageUrl: "assets/images/img2.jpg",
                      title: "MODERN VILLA",
                      address: "123 Sunset Blvd California",
                      beds: 5,
                      baths: 3,
                      garage: 2,
                    ),
                    PropertyCard(
                      imageUrl: "assets/images/img3.jpg",
                      title: "MODERN VILLA",
                      address: "123 Sunset Blvd California",
                      beds: 5,
                      baths: 3,
                      garage: 2,
                    ),
                    PropertyCard(
                      imageUrl: "assets/images/img4.jpg",
                      title: "MODERN VILLA",
                      address: "123 Sunset Blvd California",
                      beds: 5,
                      baths: 3,
                      garage: 2,
                    ),
                  ],
                ),
              ),
               SizedBox(height: 10),
               Text("Nearby your location",
                  style: TextStyle(color: Colors.black)),
               SizedBox(height: 10),
               SmallPropertyCard(
                imageUrl: "assets/images/img2.jpg",
                title: "RANCH HOME",
                address: "520 N Btoudry Ave Los Angeles",
                beds: 4,
                baths: 4,
                garage: 1,
              ),
               SizedBox(height: 10),
               Text("Famous are "),
               SizedBox(height: 10),
               SmallPropertyCard(
                imageUrl: "assets/images/img3.jpg",
                title: "BUNGALOW",
                address: "630 M NewTown Ave Los Austin Taxis",
                beds: 4,
                baths: 4,
                garage: 1,
              ),

            ],
          ),
        ),
      ),
    );
  }
}
