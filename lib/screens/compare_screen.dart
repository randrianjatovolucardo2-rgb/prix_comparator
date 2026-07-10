import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/supermarket.dart';
import '../models/price.dart';
import '../services/database_service.dart';

class CompareScreen extends StatefulWidget {
  final Product product;

  const CompareScreen({super.key, required this.product});

  @override
  State<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends State<CompareScreen> {
  final DatabaseService dbService = DatabaseService();
  List<Map<String, dynamic>> prices = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadPrices();
  }

  void _loadPrices() {
    final result = dbService.getPricesForProduct(widget.product.id);
    setState(() {
      prices = result;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.name),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.green,
            child: Row(
              children: [
                const Icon(Icons.inventory_2, size: 48, color: Colors.white),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.product.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      widget.product.brand,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                    Text(
                      'Code: ${widget.product.barcode}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Comparaison des prix',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: loading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: prices.length,
                    itemBuilder: (context, index) {
                      final supermarket =
                          prices[index]['supermarket'] as Supermarket;
                      final price = prices[index]['price'] as Price;
                      final isCheapest = index == 0;

                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        color: isCheapest ? Colors.green.shade50 : null,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: isCheapest
                                ? Colors.green
                                : Colors.grey.shade300,
                            child: Text(
                              '${index + 1}',
                              style: TextStyle(
                                color: isCheapest ? Colors.white : Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(
                            supermarket.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(supermarket.location),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${price.price.toStringAsFixed(0)} Ar',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color:
                                      isCheapest ? Colors.green : Colors.black,
                                ),
                              ),
                              if (isCheapest)
                                const Text(
                                  'Moins cher !',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.green,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
