import 'package:flutter/material.dart';
import '../models/product_model.dart';

class DetailPage extends StatefulWidget {
  final Product product;
  final VoidCallback onAddToCart;

  const DetailPage({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {

  static const _green = Color(0xFF89F089);
  static const _greenLight = Color(0x4DDFFFDE);
  static const _greenBg = Color(0x4DE5FFE4);

  /// JUMLAH QTY
  int _qty = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// HEADER
                _buildHeader(),
                const SizedBox(height: 15),

                /// PRODUCT IMAGE
                _buildProductImage(),
                const SizedBox(height: 15),

                /// CATEGORY
                const Text("Shoes", style: TextStyle(color: Colors.grey, fontSize: 18)),
                const SizedBox(height: 8),

                /// PRODUCT NAME
                Text(widget.product.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),

                /// RATING
                _buildRating(),
                const SizedBox(height: 10),

                /// PRICE
                _buildPrice(),
                const SizedBox(height: 10),

                /// DESCRIPTION
                const Text(
                  "Sepatu olahraga berteknologi tinggi dengan bantalan udara eksklusif yang memberikan kenyamanan luar biasa di setiap langkah. Cocok untuk jogging, gym, maupun aktivitas harian.",
                  style: TextStyle(fontSize: 15, color: Colors.black54, height: 1.5),
                ),
                const SizedBox(height: 10),

                /// SIZE
                const Text("Ukuran", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                _buildSizeSelector(),
                const SizedBox(height: 15),

                /// JUMLAH
                const Text("Jumlah", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                _buildQtySelector(),
                const SizedBox(height: 15),

                /// BUTTON
                _buildAddToCartButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// BACK BUTTON
        _iconBox(
          child: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new, size: 28),
          ),
        ),

        /// TITLE
        const Text("Detail Produk", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

        /// FAVORITE
        _iconBox(child: const Icon(Icons.favorite_border, size: 32)),
      ],
    );
  }

  Widget _iconBox({required Widget child}) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: _greenBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: child,
    );
  }

  Widget _buildProductImage() {
    return Container(
      height: 180,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: _greenLight, borderRadius: BorderRadius.circular(30)),
      child: Image.asset(widget.product.image, fit: BoxFit.contain),
    );
  }

  Widget _buildRating() {
    return Row(
      children: [
        /// STARS
        ...List.generate(5, (_) => const Icon(Icons.star, color: Colors.amber, size: 28)),
        const SizedBox(width: 8),

        /// REVIEW COUNT
        const Text("(100 ulasan)", style: TextStyle(color: Colors.grey, fontSize: 18)),
      ],
    );
  }

  Widget _buildPrice() {
    return Row(
      children: [
        /// HARGA SEKARANG
        Text(widget.product.price, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(width: 12),

        /// HARGA LAMA
        Text(
          widget.product.oldPrice,
          style: const TextStyle(fontSize: 18, color: Colors.grey, decoration: TextDecoration.lineThrough),
        ),
        const SizedBox(width: 12),

        /// DISCOUNT
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: const Color(0xFFFFE2E2), borderRadius: BorderRadius.circular(20)),
          child: const Text("-24%", style: TextStyle(color: Color(0xFFFF6B6B), fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildSizeSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          6,
          (index) => Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black12),
              ),
              child: Center(
                child: Text(
                  "${37 + index}",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQtySelector() {
    return Container(
      height: 55,
      width: 200,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(color: _greenLight, borderRadius: BorderRadius.circular(24)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// MINUS
          GestureDetector(
            onTap: () { if (_qty > 1) setState(() => _qty--); },
            child: _qtyButton(icon: Icons.remove, color: Colors.white),
          ),

          /// QTY
          Text("$_qty", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

          /// PLUS
          GestureDetector(
            onTap: () => setState(() => _qty++),
            child: _qtyButton(icon: Icons.add, color: _green),
          ),
        ],
      ),
    );
  }

  Widget _qtyButton({required IconData icon, required Color color}) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10)],
      ),
      child: Icon(icon, size: 30),
    );
  }

  Widget _buildAddToCartButton() {
    return GestureDetector(
      onTap: () {
        /// TAMBAH KE CART SEJUMLAH QTY
        for (int i = 0; i < _qty; i++) {
          widget.onAddToCart();
        }

        /// KEMBALI KE PRODUCT PAGE
        Navigator.pop(context, true);
      },
      child: Container(
        height: 55,
        width: double.infinity,
        decoration: BoxDecoration(
          color: _green,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart_outlined, size: 32),
            SizedBox(width: 12),
            Text("Tambahkan ke Keranjang", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}