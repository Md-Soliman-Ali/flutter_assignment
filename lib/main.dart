import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<String> countryFlags = [
    'https://flagcdn.com/w320/cn.png',
    'https://flagcdn.com/w320/in.png',
    'https://flagcdn.com/w320/us.png',
    'https://flagcdn.com/w320/id.png',
    'https://flagcdn.com/w320/pk.png',
    'https://flagcdn.com/w320/br.png',
    'https://flagcdn.com/w320/ng.png',
    'https://flagcdn.com/w320/bd.png',
    'https://flagcdn.com/w320/ru.png',
    'https://flagcdn.com/w320/mx.png',
    'https://flagcdn.com/w320/jp.png',
    'https://flagcdn.com/w320/ph.png',
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Responsive Design',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: AppBar(
              title: Text('Responsive Flag Cards'),
              centerTitle: true,
              foregroundColor: Colors.white,
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),
          ),
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            int crossAxisCount;
            if (constraints.maxWidth < 768) {
              crossAxisCount = 2;
            } else if (constraints.maxWidth <= 1024) {
              crossAxisCount = 3;
            } else {
              crossAxisCount = 4;
            }

            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.count(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children:
                    countryFlags.map((flagUrl) {
                      return Card(
                        elevation: 5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(10),
                                ),
                                child: Image.network(
                                  flagUrl,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                                vertical: 2.0,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    flagUrl
                                        .split('/')
                                        .last
                                        .split('.')
                                        .first
                                        .toUpperCase(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Divider(
                                    thickness: 1,
                                    color: Colors.grey[300],
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Country Flag',
                                    style: TextStyle(
                                      color: Colors.grey[700],
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: TextButton(
                                        onPressed: () {},
                                        style: TextButton.styleFrom(
                                          backgroundColor: Colors.black38,
                                          foregroundColor: Colors.black,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                        ),
                                        child: Text('Show Details'),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
              ),
            );
          },
        ),
      ),
    );
  }
}
