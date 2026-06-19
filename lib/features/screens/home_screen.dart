import 'package:double_o/components/home_cart_componet.dart';
import 'package:double_o/core/constants/color_constant.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/material.dart'; 

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: colorScheme.tertiary,
      appBar: AppBar(
        shadowColor: Colors.grey.shade50, 
        surfaceTintColor: Colors.transparent,
        backgroundColor: colorScheme.tertiary,
        titleSpacing: 14,
        title: Row(
          children: [
            CircleAvatar(backgroundImage: AssetImage("assets/playstore.png")),
            SizedBox(width: 5),
            Text(
              "Double",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: colorScheme.primary,
              ),
            ),
            Text("-", style: TextStyle(fontWeight: FontWeight.bold)),
            Text(
              "O",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.orange,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.shopping_cart_outlined,
              size: 24,
              color: colorScheme.primary,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hello Seyha!",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              Text(
                "Let's find you style to day",
                style: TextStyle(fontSize: 14, color: colorScheme.onSecondary),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      enabled: false,
                      onTapOutside: (event) {
                        FocusScope.of(context).unfocus();
                      },
                      decoration: InputDecoration(
                        filled: true,
                        hintText: "Search product...",
                        fillColor: colorScheme.onPrimary,
                        prefixIcon: Icon(Icons.search, size: 25),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            width: 1,
                            color: colorScheme.primary,
                          ),
                        ),
                        // focusedBorder: OutlineInputBorder(
                        //   borderRadius: BorderRadius.circular(12),
                        //   borderSide: BorderSide(
                        //     width: 2,
                        //     color: colorScheme.primary,
                        //   ),
                        // ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  IconButton.filled(
                    color: colorScheme.onPrimary,
                    style: IconButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.menu_book_outlined),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              SizedBox(
                height: size.height * 0.24,
                width: double.infinity,
                child: Image.asset(
                  "assets/images/banner.png",
                  fit: BoxFit.cover,
                ),
              ),
              Row(
                children: [
                  Text(
                    "Categories",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSecondary,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "View All",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: colorScheme.secondary,
                        child: Icon(
                          Icons.checkroom_outlined,
                           color: colorScheme.primary,
                          size: 28,
                        ),
                      ),
                      Text(
                        "Clothes",
                        style: TextStyle(
                          fontSize: 14, 
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: colorScheme.secondary,
                        child: FaIcon(     
                            FontAwesomeIcons.shoePrints,     
                          color: colorScheme.primary, 
                          size: 28,
                        ),
                      ),
                      Text(
                        "Shoes",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: colorScheme.secondary,
                        child: Icon(
                          Icons.chair_outlined, 
                          color: colorScheme.primary,
                          size: 28,
                        ),
                      ),
                      Text(
                        "Furniture",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ), 
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: colorScheme.secondary,
                        child: Icon(
                          Icons.devices,
                          color: colorScheme.primary,
                          size: 28,
                        ),
                      ),
                      Text(
                        "Electronics",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 15),
              Text(
                "Recently Viewed",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              SizedBox(
                height: size.height * 0.25,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    HomeCartComponet(
                      title: "Premium Headphone",
                      rating: 4.8,
                      reviewCount: 2500,
                      price: 120.00,
                      imageUrl: "assets/images/cute_girl.jpg",
                    ),
                    const SizedBox(width: 10),
                    HomeCartComponet(
                      title: "Premium Headphone",
                      rating: 4.8,
                      reviewCount: 2500,
                      price: 120.00,
                      imageUrl: "assets/images/cute_girl2.jpg",
                    ),
                    const SizedBox(width: 10),
                    HomeCartComponet(
                      title: "Premium Headphone",
                      rating: 4.8,
                      reviewCount: 2500,
                      price: 120.00,
                      imageUrl: "assets/images/cute_girl.jpg",
                    ),
                    const SizedBox(width: 10),
                    HomeCartComponet(
                      title: "Premium Headphone",
                      rating: 4.8,
                      reviewCount: 2500,
                      price: 120.00,
                      imageUrl: "assets/images/cute_girl2.jpg",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
     );
  } 
 
}
