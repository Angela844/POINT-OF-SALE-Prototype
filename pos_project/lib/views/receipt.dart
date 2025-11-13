import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import 'package:share_plus/share_plus.dart';

class Receipt extends StatelessWidget {
  const Receipt({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = CartService();
    final items = cart.items;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Receipt"),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            tooltip: 'Print Receipt',
            onPressed: () {
              // TODO: integrate print functionality
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: 'Share Receipt',
            onPressed: () {
              final receiptText = items
                  .map((item) =>
              "${item.product.name} x${item.quantity} = K${item.totalPrice.toStringAsFixed(2)}")
                  .join("\n");
              Share.share(
                  "Mpepo POS Receipt\n$receiptText\nTotal: K${cart.total.toStringAsFixed(2)}");
            },
          ),
        ],
      ),
      body: items.isEmpty
          ? const Center(child: Text("No items in the cart"))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text("Mpepo POS Receipt",
                style:
                TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ListTile(
                    title: Text(item.product.name),
                    subtitle: Text(
                        "${item.quantity} x K${item.product.price.toStringAsFixed(2)}"),
                    trailing:
                    Text("K${item.totalPrice.toStringAsFixed(2)}"),
                  );
                },
              ),
            ),
            const Divider(),
            Align(
              alignment: Alignment.centerRight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("Subtotal: K${cart.subtotal.toStringAsFixed(2)}"),
                  Text("Tax: K${cart.tax.toStringAsFixed(2)}"),
                  Text("Total: K${cart.total.toStringAsFixed(2)}",
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                cart.clearCart();
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text("Finish & Back to Products"),
            ),
          ],
        ),
      ),
    );
  }
}
