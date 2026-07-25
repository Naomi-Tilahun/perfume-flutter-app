import 'package:flutter/material.dart';
import '../../models/perfume_model.dart';

class PerfumeCard extends StatelessWidget {
  final PerfumeModel perfume;
  final VoidCallback onTap;

  const PerfumeCard({
    super.key,
    required this.perfume,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        margin: const EdgeInsets.only(right: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(255, 255, 255, 0.7),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          children: [
            Expanded(
              child: Image.asset(perfume.image),
            ),
            const SizedBox(height: 10),
            Text(
              perfume.name,
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontSize: 18),
            ),
            Text(
              '\$${perfume.price}',
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}