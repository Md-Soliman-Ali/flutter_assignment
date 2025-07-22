import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  final String title;
  final String badge;
  final String imagePath;
  final List<String> userImages;

  const EventCard({
    super.key,
    required this.title,
    required this.badge,
    required this.imagePath,
    required this.userImages,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 144,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
            ),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: SizedBox(
                  height: 28,
                  child: Stack(
                    children: [
                      ...List.generate(userImages.length, (index) {
                        return Positioned(
                          left: index * 18.0,
                          child: CircleAvatar(
                            radius: 14,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 12,
                              backgroundImage: AssetImage(userImages[index]),
                            ),
                          ),
                        );
                      }),
                      Positioned(
                        left: userImages.length * 18.0,
                        child: CircleAvatar(
                          radius: 14,
                          backgroundColor: const Color.fromRGBO(88, 76, 244, 1),
                          child: Text(
                            badge,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontWeight: FontWeight.w400,
                fontFamily: 'inter',
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
