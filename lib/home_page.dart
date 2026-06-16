import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final Function(String, String) onPlay;

  const HomePage({
    super.key,
    required this.onPlay,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> animals = [
      {
        "name": "Kelinci",
        "image": "assets/images/kelinci.jpg",
      },
      {
        "name": "Kucing",
        "image": "assets/images/kucing.jpg",
      },
      {
        "name": "Anjing",
        "image": "assets/images/anjing.jpg",
      },
      {
        "name": "Burung",
        "image": "assets/images/burung.jpg",
      },
      {
        "name": "Gajah",
        "image": "assets/images/gajah.jpg",
      },
      {
        "name": "Hiu",
        "image": "assets/images/hiu.jpg",
      },
      {
        "name": "Jerapah",
        "image": "assets/images/jerapah.jpg",
      },
      {
        "name": "Komodo",
        "image": "assets/images/komodo.jpg",
      },
      {
        "name": "Katak",
        "image": "assets/images/katak.jpg",
      },
      {
        "name": "Gajah",
        "image": "assets/images/gajah.jpg",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "PRAKTIKUM PAB",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8),
        child: GridView.builder(
          itemCount: animals.length,

          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.55,
          ),

          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(12),
              ),

              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius:
                          const BorderRadius.only(
                        topLeft:
                            Radius.circular(12),
                        topRight:
                            Radius.circular(12),
                      ),
                      child: Image.asset(
                        animals[index]["image"]!,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    animals[index]["name"]!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Padding(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 10,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          onPlay(
                            animals[index]
                                ["image"]!,
                            animals[index]
                                ["name"]!,
                          );
                        },
                        child:
                            const Text("Klik"),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}