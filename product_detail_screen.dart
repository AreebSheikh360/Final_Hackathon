import 'package:flutter/material.dart';

// ✅ Product Model (same as ExploreScreen)
class Product {
  final String title;
  final String price;
  final String description;
  final String image;
  final String brand;
  final String year;
  final bool warranty;
  final bool originalPacking;

  Product({
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.brand,
    required this.year,
    required this.warranty,
    required this.originalPacking,
  });
}

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Product details",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Product Image with Hero Animation
            Hero(
              tag: product.title,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  product.image,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 220,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported,
                        size: 50, color: Colors.grey),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ✅ Product Title + Fav Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    product.title,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.favorite_border, color: Colors.red),
                  onPressed: () {},
                )
              ],
            ),

            // ✅ Price
            Text(
              "₹${product.price}",
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            const SizedBox(height: 8),

            // ✅ Description
            Text(
              product.description,
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 12),

            // ✅ Extra Info
            Row(
              children: [
                Text("Make: ${product.brand}"),
                const SizedBox(width: 20),
                Text("Year: ${product.year}"),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Text(product.warranty ? "✔ Within Warranty" : "✘ No Warranty"),
                const SizedBox(width: 20),
                Text(product.originalPacking
                    ? "✔ Original Packing"
                    : "✘ No Packing"),
              ],
            ),
            const SizedBox(height: 16),

            // ✅ Search Details Button
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.search),
              label: const Text("Search Details"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.black12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ✅ Similar Products
            const Text(
              "Similar products",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildSimilarItem("assets/mic.jpg"),
                  _buildSimilarItem("assets/mic.jpg"),
                  _buildSimilarItem("assets/mic.jpg"),
                ],
              ),
            ),
          ],
        ),
      ),

      // ✅ Bottom Buttons
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text("Save item"),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text("Buy Now"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Helper widget for similar items
  Widget _buildSimilarItem(String imagePath) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          imagePath,
          width: 100,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            width: 100,
            color: Colors.grey[300],
            child: const Icon(Icons.image_not_supported,
                size: 40, color: Colors.grey),
          ),
        ),
      ),
    );
  }
}
