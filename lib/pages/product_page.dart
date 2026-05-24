import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../widgets/components.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {

  /// CART COUNT
  int _cartCount = 0;

  static const _categories = [
    ("assets/icons/tshirt.png", "T-Shirt"),
    ("assets/icons/shoes.png", "Shoes"),
    ("assets/icons/watch.png", "Watch"),
    ("assets/icons/dress.png", "Dress"),
    ("assets/icons/skirt.png", "Skirt"),
    ("assets/icons/bag.png", "Bag"),
  ];

  /// TAMBAH CART
  void _addToCart() {
    setState(() => _cartCount++);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              _buildHeader(),
              const SizedBox(height: 20),

              /// SEARCH
              _buildSearchBar(),
              const SizedBox(height: 20),

              /// CATEGORY
              _buildCategoryList(),
              const SizedBox(height: 30),

              /// PRODUCT HEADER
              _buildProductHeader(),
              const SizedBox(height: 20),

              /// LIST PRODUCT
              _buildProductList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// TITLE
        const Text("Products", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),

        /// CART ICON WITH BADGE
        Stack(
          clipBehavior: Clip.none,
          children: [
            Image.asset("assets/icons/cart.png", width: 35, height: 35),

            /// BADGE
            if (_cartCount > 0)
              Positioned(
                top: -6,
                right: -6,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      "$_cartCount",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 55,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0x4DDFFFDE),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFDFFFDE)),
      ),
      child: Row(
        children: [
          /// TEXT FIELD
          const Expanded(
            child: TextField(
              decoration: InputDecoration(hintText: "Search Women fashion...", border: InputBorder.none),
            ),
          ),

          /// SEARCH ICON
          Icon(Icons.search, color: Colors.grey[500], size: 35),
        ],
      ),
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,

        /// CATEGORY ITEMS
        children: _categories
            .map((c) => categoryItem(c.$1, c.$2))
            .toList(),
      ),
    );
  }

  Widget _buildProductHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// PRODUCT COUNT
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("10 Products", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Text("Based on your Filter", style: TextStyle(color: Colors.grey, fontSize: 15)),
          ],
        ),

        /// FILTER BUTTON
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
          ),
          child: Image.asset("assets/icons/filter.png", width: 30, height: 30),
        ),
      ],
    );
  }

  Widget _buildProductList() {

    return Expanded(
      child: GridView.builder(

        itemCount: products.length,

        physics:
            const BouncingScrollPhysics(),

        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(

          crossAxisCount: 2,

          crossAxisSpacing: 16,
          mainAxisSpacing: 16,

          childAspectRatio: 0.65,
        ),

        itemBuilder: (context, index) {

          return productCard(
            context,
            products[index],
            _addToCart,
          );
        },
      ),
    );
  }
}