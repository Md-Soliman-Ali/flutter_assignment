import 'package:flutter/material.dart';

import '../widgets/custom_app_bar.dart';
import '../widgets/event_card.dart';
import '../widgets/product_card.dart';
import '../widgets/section_header.dart';
import '../widgets/service_package_card.dart';
import '../widgets/user_avatar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width > 600;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const CustomAppBar(title: "Home"),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionHeader(title: "Nearby Users"),
          const SizedBox(height: 15),
          SizedBox(
            height: 80,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                UserAvatar(name: "Ankita", imagePath: "assets/images/Ankita.png"),
                UserAvatar(name: "Pankaj", imagePath: 'assets/images/Pankaj.png'),
                UserAvatar(name: "Manish", imagePath: 'assets/images/Manish.png'),
                UserAvatar(name: "Suresh", imagePath: 'assets/images/Suresh.png'),
                UserAvatar(name: "Ankur", imagePath: 'assets/images/Ankur.png'),
                UserAvatar(name: "Deepesh", imagePath: 'assets/images/Deepesh.png'),
              ],
            ),
          ),
          const SizedBox(height: 15),
          const SectionHeader(title: "Deals of the Day"),
          const SizedBox(height: 15),
          SizedBox(
            height: 220,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                ProductCard(
                  title: "Racing Dual Visor Helmet",
                  price: 4079,
                  originalPrice: 5099,
                  rating: 4.8,
                  reviews: 212,
                  image: "assets/images/Racing_Dual_Visor_Helmet.png",
                ),
                ProductCard(
                  title: "Aerodynamic Helmet",
                  price: 2799,
                  originalPrice: 3499,
                  rating: 4.5,
                  reviews: 154,
                  image: "assets/images/Aerodynamic_Helmet.png",
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          const SectionHeader(title: "Upcoming Events"),
          const SizedBox(height: 15),
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                EventCard(
                  title: "Shimla to Manali",
                  badge: "+12",
                  imagePath: "assets/images/Shimla_to_Manali.png",
                  userImages: [
                    "assets/images/Male_One_Events.png",
                    "assets/images/Female_Events.png",
                    "assets/images/Male_Two_Events.png",
                  ],
                ),
                SizedBox(width: 16),
                EventCard(
                  title: "Goa to Gujarat",
                  badge: "+20",
                  imagePath: "assets/images/Goa_to_Gujarat.png",
                  userImages: [
                    "assets/images/Male_One_Events.png",
                    "assets/images/Female_Events.png",
                    "assets/images/Male_Two_Events.png",
                  ],
                ),
                SizedBox(width: 16),
                EventCard(
                  title: "Kashmir",
                  badge: "+8",
                  imagePath: "assets/images/Kashmir_Trip.png",
                  userImages: [
                    "assets/images/Male_One_Events.png",
                    "assets/images/Female_Events.png",
                    "assets/images/Male_Two_Events.png",
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: "Buy Service Packages"),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: isTablet ? 3 : 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            childAspectRatio: 0.95,
            children: const [
              ServicePackageCard(
                title: "Annual Maintenance",
                price: 900,
                originalPrice: 1000,
                discount: "10%",
                image: "assets/images/Annual_Maintenance.png",
              ),
              ServicePackageCard(
                title: "Teflon Coating",
                price: 1350,
                originalPrice: 1500,
                discount: "10%",
                image: "assets/images/Teflon_Coating.png",
              ),
            ],
          ),
        ],
      ),
    );
  }
}
