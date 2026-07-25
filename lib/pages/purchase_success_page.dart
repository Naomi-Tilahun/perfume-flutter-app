import 'package:flutter/material.dart';
import '../core/widgets/custom_button.dart';
import '../models/perfume_model.dart';
import 'home_page.dart';



class PurchaseSuccessPage extends StatelessWidget {
  final PerfumeModel perfume;

  const PurchaseSuccessPage({
    super.key,
    required this.perfume,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle,
                size: 120,
                color: Color.fromRGBO(248, 187, 208, 0.85),
              ),
              const SizedBox(height: 20),
              Text(
                'Purchase Successful',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 20),
              Image.asset(
                perfume.image,
                height: 200,
              ),
              Text(
                perfume.name,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Text(
                '\$${perfume.price}',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),
              CustomButton(
                text: 'Continue Shopping',
                color: const Color(0xFFF48FB1),
                textStyle: Theme.of(context).textTheme.labelLarge,
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HomePage(),
                    ),
                    (route) => false,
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