import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/widgets/custom_button.dart';
import '../models/perfume_model.dart';
import '../models/purchase_model.dart';
import '../services/storage_service.dart';
import 'purchase_success_page.dart';
import 'package:flutter_animate/flutter_animate.dart';

class PerfumeDetailPage extends StatelessWidget {
  final PerfumeModel perfume;

  const PerfumeDetailPage({
    super.key,
    required this.perfume,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                child: Image.asset(
                  perfume.image,
                )
                    .animate(
                      onPlay: (controller) =>
                          controller.repeat(reverse: true),
                    )
                    .moveY(
                      begin: -5,
                      end: 5,
                      duration: 2.seconds,
                    )
                    .fade(
                      duration: 800.ms,
                    )
                    .scale(
                      begin: const Offset(0.9, 0.9),
                    ),
              ),
              Text(
                perfume.name,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              Text(
                perfume.description,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: const Color.fromARGB(255, 83, 0, 46),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '\$${perfume.price}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 20),
              CustomButton(
                text: 'Add To Cart',
                color: const Color(0xFFF48FB1),
                textStyle: Theme.of(context).textTheme.labelLarge,
                onTap: () async {
                  final navigator = Navigator.of(context);
                  await StorageService.savePurchase(
                    PurchaseModel(
                      name: perfume.name,
                      price: perfume.price,
                      image: perfume.image,
                      date: DateTime.now().toString(),
                    ),
                  );

                  navigator.push(
                    MaterialPageRoute(
                      builder: (_) => PurchaseSuccessPage(
                        perfume: perfume,
                      ),
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}