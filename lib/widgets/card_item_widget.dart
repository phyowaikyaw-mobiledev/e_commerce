import 'package:flutter/material.dart';

import '../data/model/product_model.dart';

class CardItemWidget extends StatefulWidget {
  final ProductModel product;
  const CardItemWidget({super.key, required this.product});

  @override
  State<CardItemWidget> createState() => _CardItemWidgetState();
}

class _CardItemWidgetState extends State<CardItemWidget> {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 7,
            child: Stack(
              children: [
                Center(child: Image.asset(widget.product.imageUrl)),
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                      ),
                      child: Icon(Icons.add_shopping_cart, color: Colors.white)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0, top: 6, bottom: 6),
            child: Text(
              widget.product.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0, bottom: 3),
            child: Text(
              "${widget.product.price} MMK",
              style: TextStyle(
                  decoration: widget.product.discount > 0 ? TextDecoration.lineThrough : null,
                  fontSize: 16,
                  fontWeight: FontWeight.w500),
            ),
          ),
          widget.product.discount > 0
              ? Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text(
                    "Discount: ${widget.product.discount} MMK",
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                  ),
                )
              : const SizedBox(width: 0, height: 0),
        ],
      ),
    );
  }
}
