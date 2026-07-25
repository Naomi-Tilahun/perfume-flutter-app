import 'package:flutter/material.dart';
import '../models/purchase_model.dart';
import '../services/storage_service.dart';
import '../core/widgets/history_tile.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<PurchaseModel> purchases = [];

  @override
  void initState() {
    super.initState();
    loadPurchases();
  }

  Future<void> loadPurchases() async {
    purchases = await StorageService.getPurchases();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Purchase History'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView.builder(
          itemCount: purchases.length,
          itemBuilder: (context, index) {
            return HistoryTile(
              purchase: purchases[index],
            );
          },
        ),
      ),
    );
  }
}