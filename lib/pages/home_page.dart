import 'package:flutter/material.dart';

import '../core/widgets/catagory_chip.dart';
import '../core/widgets/perfume_card.dart';

import '../data/perfume_data.dart';

import '../models/perfume_model.dart';

import 'history_page.dart';
import 'perfume_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  String selectedCategory = 'Women';

  final List<String> categories = [
    'Women',
    'Men',
    'Luxury',
    'Summer',
    'Winter',
  ];

  @override
  Widget build(BuildContext context) {

    final List<PerfumeModel> filteredPerfumes = perfumes
        .where(
          (perfume) =>
              perfume.category == selectedCategory,
        )
        .toList();

    return Scaffold(

      backgroundColor: const Color(0xFFFCE4EC),

      appBar: AppBar(

        backgroundColor: Colors.transparent,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(
            Icons.menu,
            color: Color(0xFF3A2E39),
          ),
          onPressed: () {},
        ),

        title: Text(
          'Luxury Perfumes',
          style: Theme.of(context)
              .textTheme
              .headlineLarge
              ?.copyWith(fontSize: 28),
        ),

        actions: [

          IconButton(
            icon: const Icon(
              Icons.history,
              color: Color(0xFF3A2E39),
            ),

            onPressed: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const HistoryPage(),
                ),
              );

            },
          ),

        ],
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 10),

            Text(
              "Find Your Signature Scent",
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontSize: 20),
            ),

            const SizedBox(height: 8),

            Text(
              "Luxury fragrances crafted for every mood.",
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontSize: 16),
            ),

            const SizedBox(height: 25),

            Container(

              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),

              decoration: BoxDecoration(
                color: const Color.fromRGBO(255, 255, 255, 0.5),
                borderRadius: BorderRadius.circular(20),
              ),

              child: const TextField(

                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Search perfumes...',
                  prefixIcon: Icon(Icons.search),
                ),

              ),
            ),

            const SizedBox(height: 30),

            SizedBox(

              height: 50,

              child: ListView.builder(

                scrollDirection: Axis.horizontal,

                itemCount: categories.length,

                itemBuilder: (context, index) {

                  final category = categories[index];

                  return CategoryChip(

                    title: category,

                    isSelected:
                        selectedCategory == category,

                    onTap: () {

                      setState(() {
                        selectedCategory = category;
                      });

                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Popular Perfumes",
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Expanded(

              child: SizedBox(

                height: 320,

                child: ListView.builder(

                  scrollDirection: Axis.horizontal,

                  itemCount: filteredPerfumes.length,

                  itemBuilder: (context, index) {

                    final perfume =
                        filteredPerfumes[index];

                    return PerfumeCard(

                      perfume: perfume,

                      onTap: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(
                            builder: (_) =>
                                PerfumeDetailPage(
                              perfume: perfume,
                            ),
                          ),

                        );

                      },
                    );
                  },
                ),
              ),
            ),

          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(

        backgroundColor: Colors.white,

        selectedItemColor:
            const Color(0xFFF48FB1),

        unselectedItemColor: Colors.grey,

        currentIndex: 0,

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),

        ],
      ),
    );
  }
}