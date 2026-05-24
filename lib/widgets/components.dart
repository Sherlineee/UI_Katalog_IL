import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../pages/detail_page.dart';

/// CATEGORY ITEM
Widget categoryItem(
  String image,
  String title,
) {

  return Padding(
    padding: const EdgeInsets.only(right: 14),

    child: SizedBox(
      width: 66,
      height: 93,

      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.start,

        crossAxisAlignment:
            CrossAxisAlignment.center,

        children: [

          /// ICON BOX
          Container(
            width: 66,
            height: 66,

            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: const Color(0x99DFFFDE),

              borderRadius:
                  BorderRadius.circular(20),
            ),

            child: Image.asset(
              image,

              fit: BoxFit.contain,

              color: const Color(0xFF7FFB7C),
            ),
          ),

          const SizedBox(height: 9),

          /// TITLE
          Text(
            title,

            textAlign: TextAlign.center,

            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    ),
  );
}

/// PRODUCT CARD
Widget productCard(
  BuildContext context,
  Product product,
  VoidCallback onAddToCart,
) {

  return GestureDetector(

    onTap: () {

      Navigator.push(
        context,

        MaterialPageRoute(
          builder: (_) => DetailPage(
            product: product,
            onAddToCart: onAddToCart,
          ),
        ),
      );
    },

    child: Container(
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(0.05),

            blurRadius: 10,

            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          /// IMAGE + DISCOUNT
          Stack(
            children: [

              Container(
                height: 130,
                width: double.infinity,

                padding:
                    const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color:
                      const Color(0x4DDFFFDE),

                  borderRadius:
                      BorderRadius.circular(20),
                ),

                child: Image.asset(
                  product.image,

                  fit: BoxFit.contain,
                ),
              ),

              Positioned(
                top: 10,
                right: 10,

                child: Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(
                    color:
                        const Color(0xFFFFE2E2),

                    borderRadius:
                        BorderRadius.circular(20),
                  ),

                  child: const Text(
                    "-24%",

                    style: TextStyle(
                      color:
                          Color(0xFFFF6B6B),

                      fontWeight:
                          FontWeight.bold,

                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          /// PRODUCT NAME
          Text(
            product.name,

            maxLines: 2,

            overflow:
                TextOverflow.ellipsis,

            style: const TextStyle(
              fontSize: 18,
              fontWeight:
                  FontWeight.w700,
            ),
          ),

          const Spacer(),

          /// PRICE
          Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              /// NEW PRICE
              Text(
                product.price,

                overflow:
                    TextOverflow.ellipsis,

                style: const TextStyle(
                  fontSize: 16,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 4),

              /// OLD PRICE
              Text(
                product.oldPrice,

                overflow:
                    TextOverflow.ellipsis,

                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,

                  decoration:
                      TextDecoration
                          .lineThrough,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}