import 'package:double_o/core/constants/color_constant.dart';
import 'package:flutter/material.dart';

class HomeCartComponet extends StatelessWidget {
  final String? imageUrl;
  final String title;
  final double rating;
  final double reviewCount;
  final double price;
  const HomeCartComponet({
    super.key,
    this.imageUrl,
    required this.title,
    required this.rating,
    required this.reviewCount,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: size.width * 0.4,
      decoration: BoxDecoration(
        color: colorScheme.secondary,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Expanded(
              flex: 2,

              child: SizedBox(
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(9),
                  child: Image.asset(
                    imageUrl ?? "assets/images/cute_girl2.jpg",
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.start,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),

                  Row(
                    children: [
                      Icon(
                        Icons.star_rate_rounded,
                        color: colorScheme.primary,
                        size: 15,
                      ),
                      Text(
                        "$rating",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: colorScheme.onTertiary,
                        ),
                      ),
                      Text(
                        "($reviewCount k)",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: colorScheme.onTertiary,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "\$${price.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
