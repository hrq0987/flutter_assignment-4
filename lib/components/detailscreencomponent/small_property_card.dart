import 'package:flutter/material.dart';

class SmallPropertyCard extends StatelessWidget {
   String imageUrl;
   String title;
   String address;
   int beds;
   int baths;
   int garage;

   SmallPropertyCard({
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
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Color(0xFFEAF1FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imageUrl,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),
           SizedBox(width: 12),


          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                 SizedBox(height: 4),
                Text(
                  address,
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                ),
                 SizedBox(height: 8),


                Row(
                  children: [
                    _buildIconText(Icons.bed, "$beds Beds"),
                     SizedBox(width: 12),
                    _buildIconText(Icons.bathtub, "$baths Baths"),
                     SizedBox(width: 12),
                    _buildIconText(Icons.garage, "$garage Garage"),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildIconText(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.yellow[700], size: 18),
         SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(color: Colors.black87, fontSize: 12),
        ),
      ],
    );
  }
}
