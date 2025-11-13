import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import '../models/cart_item.dart';

class OfflineQueue extends StatefulWidget {
  const OfflineQueue({super.key});

  @override
  State<OfflineQueue> createState() => _OfflineQueueState();
}

class _OfflineQueueState extends State<OfflineQueue> {
  final cart = CartService();

  @override
  void initState() {
    super.initState();
    cart.loadPendingTransactions().then((_) => setState(() {}));
  }

  void retryTransaction(int index) async {
    final transaction = cart.pendingTransactions[index];

    final success = await cart.sendTransaction(transaction);
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Transaction ${index + 1} synced successfully")),
      );
      setState(() {
        cart.pendingTransactions.removeAt(index);
      });
      cart.savePendingTransactions();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Transaction ${index + 1} failed to sync")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pendingTransactions = cart.pendingTransactions;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Offline Transactions Queue"),
      ),
      body: pendingTransactions.isEmpty
          ? const Center(child: Text("No pending transactions"))
          : ListView.builder(
        itemCount: pendingTransactions.length,
        itemBuilder: (context, index) {
          final transaction = pendingTransactions[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(
                  "Transaction ${index + 1} - ${transaction.length} items"),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: transaction
                    .map((item) => Text(
                    "${item.quantity} x ${item.product.name} = K${item.totalPrice.toStringAsFixed(2)}"))
                    .toList(),
              ),
              trailing: ElevatedButton(
                onPressed: () => retryTransaction(index),
                child: const Text("Retry"),
              ),
            ),
          );
        },
      ),
    );
  }
}
