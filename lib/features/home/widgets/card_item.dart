import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';

class CardItem extends StatefulWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final double rating;
  const CardItem({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.rating,
  });

  @override
  State<CardItem> createState() => _CardItemState();
}

class _CardItemState extends State<CardItem> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              child: Image.asset(
                widget.imagePath,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: widget.title,
                  size: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                CustomText(
                  text: widget.subtitle,
                  fontWeight: FontWeight.bold,
                  size: 14,
                  color: Colors.grey.shade500,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.star,color: Colors.yellow.shade700,size: 18,),
                    CustomText(
                      text: widget.rating.toString(),
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                        size: 16,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
