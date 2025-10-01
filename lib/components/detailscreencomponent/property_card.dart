import 'package:assignement_5/components/detailscreencomponent/property.dart';
import 'package:flutter/material.dart';
import '../../screens/detail_screen.dart';


class PropertyCard extends StatelessWidget {
   String imageUrl;
   String title;
   String address;
   int beds;
   int baths;
   int garage;

   PropertyCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.address,
    required this.beds,
    required this.baths,
    required this.garage,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              property: Property(
                imageUrl: imageUrl,
                title: title,
                address: address,
                beds: beds,
                baths: baths,
                garage: garage,
              ),
            ),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(right: 16),
        width: 260,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
               BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(imageUrl,
                  height: 160, width: double.infinity, fit: BoxFit.cover),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xFF0A2D45),
                borderRadius:
                BorderRadius.vertical(bottom: Radius.circular(16)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16)),
                   SizedBox(height: 4),
                  Text(address,
                      style:
                       TextStyle(color: Colors.white70, fontSize: 12)),
                   SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildIconText(Icons.bed, "$beds Beds"),
                      _buildIconText(Icons.bathtub, "$baths Baths"),
                      _buildIconText(Icons.garage, "$garage Garage"),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildIconText(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.yellow[700], size: 18),
         SizedBox(width: 4),
        Text(text, style: TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}
