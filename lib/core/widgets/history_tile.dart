import 'package:flutter/material.dart';
import 'package:perfume_flutter_app/models/purchase_model.dart';
class HistoryTile extends StatelessWidget {
  final PurchaseModel purchase;

  const HistoryTile({
    super.key,
    required this.purchase,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.4),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Image.asset(
            purchase.image,
            width: 70,
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(purchase.name),
              Text('\$${purchase.price}'),
              Text(purchase.date),
            ],
          )
        ],
      ),
    );
  }
}