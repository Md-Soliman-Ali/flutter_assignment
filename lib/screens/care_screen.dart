import 'package:flutter/material.dart';

import '../widgets/custom_app_bar.dart';
import '../widgets/custom_header.dart';
import '../widgets/mini_care_item.dart';
import '../widgets/section_header.dart';
import '../widgets/service_package_card.dart';

class CareScreen extends StatelessWidget {
  const CareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width > 600;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const CustomAppBar(title: "Care"),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CustomHeader(title: "Bike Name", actionText: "Change", onActionTap: () {}),
          const SizedBox(height: 20),
          const SectionHeader(title: "Care Recommendations"),
          const SizedBox(height: 15),
          SizedBox(
            height: 130,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                MiniCareItem(title: "Spark Plug", image: "assets/images/Spark_Plug.png"),
                MiniCareItem(title: "Clutch Shoe", image: "assets/images/Clutch_Shoe.png"),
                MiniCareItem(title: "Hose Fuel", image: "assets/images/Hose_Fuel.png"),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const SectionHeader(title: "Buy Service Packages"),
          const SizedBox(height: 14),
          GridView.count(
            crossAxisCount: isTablet ? 3 : 2,
            crossAxisSpacing: 15,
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
