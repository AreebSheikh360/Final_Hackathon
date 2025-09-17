import 'package:flutter/material.dart';
import 'package:rebuy_app/screens/profile_screen.dart';
import 'package:rebuy_app/screens/sidebar_screen.dart';
import '../custom_bottom_navbar.dart';
import 'product_detail_screen.dart'; // ✅ detail screen import

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isDark = false;

  // ✅ Sidebar open karne ka function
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
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: const SidebarScreen(isDarkMode: false),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: isDark ? Colors.black : Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            );
          },
          child: Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage("assets/profile.jpg"),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hey Alice",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  Text(
                    "Welcome back!",
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.grey[300] : Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.menu, color: isDark ? Colors.white : Colors.black),
            onPressed: () => _showSidebar(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Search bar
            Container(
              height: 50,
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[800] : Colors.grey[200],
                borderRadius: BorderRadius.circular(25),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search for books, gadgets and more...',
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  contentPadding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // New Arrivals
            _buildSectionTitle("New Arrivals", isDark),
            const SizedBox(height: 10),
            _buildHorizontalProducts([
              {"title": "Bluetooth Speaker", "price": "1500", "image": "assets/speaker.jpg"},
              {"title": "Casual Sneakers", "price": "2200", "image": "assets/sneakers.jpg"},
              {"title": "Smart Watch", "price": "3500", "image": "assets/watch.jpg"},
              {"title": "Novel: Atomic Habits", "price": "500", "image": "assets/atomic.jpg"},
              {"title": "Headphones", "price": "1800", "image": "assets/headphones.jpg"},
            ]),
            const SizedBox(height: 15),
            _buildHorizontalProducts([
              {"title": "Gaming Mouse", "price": "1200", "image": "assets/mouse.jpg"},
              {"title": "Denim Jacket", "price": "2500", "image": "assets/denim.jpg"},
              {"title": "Backpack", "price": "1400", "image": "assets/backpack.jpg"},
              {"title": "Digital Camera", "price": "5500", "image": "assets/camera.jpg"},
              {"title": "Perfume", "price": "2000", "image": "assets/perfume.jpg"},
            ]),

            const SizedBox(height: 20),

            // Recently Viewed
            _buildSectionTitle("Recently Viewed", isDark),
            const SizedBox(height: 10),
            _buildHorizontalProducts([
              {"title": "Leather Wallet", "price": "900", "image": "assets/wallet.jpg"},
              {"title": "Sunglasses", "price": "1500", "image": "assets/sunglasses.jpg"},
              {"title": "Wireless Keyboard", "price": "2500", "image": "assets/keyboard.jpg"},
              {"title": "Cricket Bat", "price": "3000", "image": "assets/bat.jpg"},
              {"title": "Travel Mug", "price": "700", "image": "assets/mug.jpg"},
            ]),
          ],
        ),
      ),

      // ✅ Bottom Navbar (Custom)
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: 0, // Home ka index
        isDarkMode: isDark,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFF5A5F),
        child: const Icon(Icons.camera_alt, color: Colors.white),
        onPressed: () {},
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildSectionTitle(String text, bool isDarkMode) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : Colors.black,
            )),
        const Text("View more", style: TextStyle(color: Colors.blue)),
      ],
    );
  }

  Widget _buildHorizontalProducts(List<Map<String, String>> products) {
    return SizedBox(
      height: 200,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: products
            .map((p) => GestureDetector(
                  onTap: () {
                    // ✅ product detail screen open
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(
                          product: Product(
                            title: p["title"]!,
                            price: "₹${p["price"]!}",
                            description:
                                "This is a high-quality ${p["title"]} available at an affordable price. Perfect condition and value for money.",
                            image: p["image"]!,
                            brand: "Generic",
                            year: "2023",
                            warranty: true,
                            originalPacking: false,
                          ),
                        ),
                      ),
                    );
                  },
                  child: HomeProductCard(
                    title: p["title"]!,
                    price: p["price"]!,
                    image: p["image"]!,
                  ),
                ))
            .toList(),
      ),
    );
  }
}

class HomeProductCard extends StatelessWidget {
  final String title;
  final String price;
  final String image;

  const HomeProductCard({
    super.key,
    required this.title,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF5E6), // Changed to light cream color
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              image,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 100,
                color: Colors.grey[300],
                child: const Icon(Icons.image_not_supported,
                    size: 40, color: Colors.grey),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text("₹$price",
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFF5A5F))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}