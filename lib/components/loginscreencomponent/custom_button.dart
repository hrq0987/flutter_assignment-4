import 'package:assignement_5/utiles/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
   CustomButton({super.key,
     required this.text,
     required this.onPressed
   });

  String text;
  VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: Padding(
        padding: EdgeInsets.only(left: 10, right: 10),
        child: ElevatedButton(onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              )
            ),
            child: Text(
              text,
              style: TextStyle(color: AppColors.white,fontSize: 16),
            )
        ),
      ),
    );
  }
}
