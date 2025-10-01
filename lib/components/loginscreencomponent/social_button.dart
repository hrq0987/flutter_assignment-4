import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
   SocialButton({super.key,
     required this.icon,
     required this.color,
     required this.onTap
   });
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border:  Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10)
      ),
      child: IconButton(onPressed: onTap,
          icon: Icon(icon, color: color,)
      ),
    );
  }
}
