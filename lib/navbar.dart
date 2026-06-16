import 'package:flutter/material.dart';
import 'home_page.dart';
import 'movie_page.dart';
import 'profil_page.dart';
import 'secret_page.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int currentIndex = 0;

  String selectedImage = '';
  String selectedName = '';

  void openMovie(String image, String name) {
    setState(() {
      selectedImage = image;
      selectedName = name;
      currentIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onPlay: openMovie),
      MoviePage(
        image: selectedImage,
        name: selectedName,
      ),
      const SecretPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,

        backgroundColor: const Color(0xFF1E2A52),

        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,

        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),

        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
        ),

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),

          const BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: 'Movie',
          ),

          BottomNavigationBarItem(
            icon: currentIndex == 2
                ? Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.lock,
                      color: Color(0xFF1E2A52),
                    ),
                  )
                : const Icon(Icons.lock_outline),
            label: 'Secret',
          ),
          BottomNavigationBarItem(
            icon: currentIndex == 3
                ? Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person,
                      color: Color(0xFF1E2A52),
                    ),
                  )
                : const Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}