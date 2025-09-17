import 'package:flutter/material.dart';
import 'package:rebuy_app/screens/sidebar_screen.dart';
import '../custom_bottom_navbar.dart';

class LikedScreen extends StatefulWidget {
  const LikedScreen({super.key});

  @override
  State<LikedScreen> createState() => _LikedScreenState();
}

class _LikedScreenState extends State<LikedScreen> {
  bool isDarkMode = false;

  // ✅ Sidebar open function
  void _showSidebar(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.9,
          minChildSize: 0.6,
          maxChildSize: 0.95,
          builder: (_, controller) {
            return Container(
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 158, 158, 158),
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: const SidebarScreen(isDarkMode: false),
              
            );
          },
        );
      },
    );
  }

  final List<Map<String, String>> likedProducts = [
    {
      "title": "Apple AirPods Pro",
      "date": "21 Jan 2021",
      "price": "8,999",
      "image": "assets/airpods.jpg",
    },
    {
      "title": "JBL Charge 2 Speaker",
      "date": "20 Dec 2020",
      "price": "6,499",
      "image": "assets/speaker.jpg",
    },
    {
      "title": "PlayStation Controller",
      "date": "14 Nov 2020",
      "price": "1,299",
      "image": "assets/controller.jpg",
    },
    {
      "title": "Nexus Mountain Bike",
      "date": "05 Oct 2020",
      "price": "9,900",
      "image": "assets/bike.jpg",
    },
    {
      "title": "WildCraft Ranger Tent",
      "date": "30 Sep 2020",
      "price": "999",
      "image": "assets/tent.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final bgColor = isDarkMode ? Colors.black : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: Text(
          "Liked Items",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.menu, color: textColor),
            onPressed: () => _showSidebar(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(
          itemCount: likedProducts.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final product = likedProducts[index];
            return ProductListCard(
              title: product["title"]!,
              date: product["date"]!,
              price: product["price"]!,
              image: product["image"]!,
            );
          },
        ),
      ),

      // ✅ Custom Bottom Navbar
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: 2, // 👈 Liked screen ka index
        isDarkMode: isDarkMode,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFF5A5F),
        child: const Icon(Icons.camera_alt, color: Colors.white),
        onPressed: () {},
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}

// ✅ Product List Card Widget
class ProductListCard extends StatelessWidget {
  final String title;
  final String date;
  final String price;
  final String image;

  const ProductListCard({
    super.key,
    required this.title,
    required this.date,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // ✅ Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              image,
              height: 70,
              width: 70,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 70,
                  width: 70,
                  color: Colors.grey[300],
                  child: const Icon(Icons.image, size: 30),
                );
              },
            ),
          ),
          const SizedBox(width: 12),

          // ✅ Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(date,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                const SizedBox(height: 6),
                Text("₹$price",
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFF5A5F))),
              ],
            ),
          ),

          // ✅ Heart Icon
          IconButton(
            icon: const Icon(Icons.favorite, color: Color(0xFFFF5A5F)),
            onPressed: () {
              // remove from liked (future functionality)
            },
          )
        ],
      ),
    );
  }
}
