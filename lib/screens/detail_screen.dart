import 'package:flutter/material.dart';
import '../components/detailscreencomponent/property.dart';
import '../components/detailscreencomponent/wishlist_data.dart';

class DetailScreen extends StatefulWidget {
  final Property property;
  const DetailScreen({super.key, required this.property});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool isBookmarked = false;

  @override
  void initState() {
    super.initState();
    isBookmarked = wishlist.contains(widget.property);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                 EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                     Text(
                      "Detail",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                          color:  Color(0xFFEAF1FF),
                          borderRadius: BorderRadius.circular(5)),
                      child: IconButton(
                        icon:  Icon(Icons.arrow_back_ios_new,
                            color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                margin:  EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    widget.property.imageUrl,
                    height: 240,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
               SizedBox(height: 16),

              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.property.title,
                          style:  TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color:  Color(0xFFEAF1FF),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: IconButton(
                            onPressed: () {
                              setState(() {
                                isBookmarked = !isBookmarked;
                                if (isBookmarked) {
                                  wishlist.add(widget.property);
                                } else {
                                  wishlist.remove(widget.property);
                                }
                              });
                            },
                            icon: Icon(
                              isBookmarked
                                  ? Icons.bookmark
                                  : Icons.bookmark_border,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                     SizedBox(height: 4),
                    Text(
                      widget.property.address,
                      style:  TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                     SizedBox(height: 16),

                    Row(
                      children: [
                        _buildInfo(Icons.bed, "${widget.property.beds} Beds"),
                         SizedBox(width: 12),
                        _buildInfo(
                            Icons.bathtub, "${widget.property.baths} Baths"),
                         SizedBox(width: 12),
                        _buildInfo(
                            Icons.garage, "${widget.property.garage} Garage"),
                      ],
                    ),
                     SizedBox(height: 20),

                    Row(
                      children: [
                         CircleAvatar(
                          radius: 24,
                          backgroundImage: AssetImage("assets/images/agent.jpg"),
                        ),
                         SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Rebecca Tetha",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              Text(
                                "Owner Craftsman House",
                                style: TextStyle(
                                    fontSize: 12, color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:  Color(0xFF0A2D45),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {},
                          icon:  Icon(Icons.call, color: Colors.white),
                          label:  Text(
                            "Call",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                     SizedBox(height: 16),

                     Text(
                      "Completely redone in 2021. 4 bedrooms, 2 bathrooms. "
                          "1 garage. Amazing curb appeal and attention "
                          "crosswater views. Tons of built-ins & extras. Read More",
                      style:
                      TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                     SizedBox(height: 16),

                     Text(
                      "Gallery",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                     SizedBox(height: 8),
                    SizedBox(
                      height: 80,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildGalleryImage("assets/images/img1.jpg"),
                          _buildGalleryImage("assets/images/img2.jpg"),
                          _buildGalleryImage("assets/images/img3.jpg"),
                          _buildGalleryImage("assets/images/img4.jpg"),
                        ],
                      ),
                    ),
                     SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                         Text(
                          "\$5990000",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:  Color(0xFF0A2D45),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding:  EdgeInsets.symmetric(
                                horizontal: 28, vertical: 12),
                          ),
                          onPressed: () {},
                          child:  Text(
                            "BUY NOW",
                            style: TextStyle(
                                color: Colors.white, fontSize: 16),
                          ),
                        )
                      ],
                    ),
                     SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfo(IconData icon, String text) {
    return Container(
      padding:  EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color:  Color(0xFFF5F7FA),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.amber, size: 18),
           SizedBox(width: 4),
          Text(text, style:  TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildGalleryImage(String img) {
    return Container(
      margin:  EdgeInsets.only(right: 8),
      width: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage(img),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
