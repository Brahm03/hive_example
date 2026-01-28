import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liny_app/constants/colors/app_colors.dart';

class PaymentWidget extends StatelessWidget {
  const PaymentWidget({
    super.key,
    required this.title,
    required this.subTitle,
    required this.hasTrailing,
    required this.isActive,
  });

  final String title;
  final String subTitle;
  final bool hasTrailing;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24),
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: isActive ? AppColors.purple : AppColors.purple.withAlpha(50),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.only(left: 20, right: 12),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.white,
              child: Icon(Icons.check),
            ),
            SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.ibmPlexSans(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        trailing: Visibility(
          visible: hasTrailing,
          child: Container(
            margin: EdgeInsets.only(bottom: 20),
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.orange,
            ),
            child: Text(
              '-40%',
              style: GoogleFonts.ibmPlexSans(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(subTitle, style: GoogleFonts.ibmPlexSans(fontSize: 15)),
        ),
      ),
    );
  }
}
