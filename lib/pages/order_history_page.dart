import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/bill_provider.dart';
import '../models/bill.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 171, 22, 22),
      appBar: AppBar(
        leading: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'lib/images_NoBG/logo_noname.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        title: const Text(
          'SHINKANZEN HISTORY',
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 38, 37, 37),
      ),
      body: Consumer<BillProvider>(
        builder: (context, billProvider, child) {
          final List<Bill> bills = billProvider.bills;

          if (bills.isEmpty) {
            return const Center(
              child: Text(
                'No order history found.',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return ListView.builder(
            itemCount: bills.length,
            itemBuilder: (context, index) {
              final bill = bills[index];
              double totalAmount = 0;
              int totalItems = 0;

              for (var item in bill.items) {
                totalAmount += item.price * item.quantity;
                totalItems += item.quantity;
              }
              final double totalVat = totalAmount * (7 / 107);
              final double totalAll = totalAmount + totalVat;

              return Card(
                margin: const EdgeInsets.all(10.0),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bill Number: ${bill.billNumber}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const Divider(),
                      ...bill.items.map((item) {
                        return Text(
                          '${item.name} x${item.quantity} = ${(item.price * item.quantity).toStringAsFixed(2)} บาท',
                        );
                      }),
                      const SizedBox(height: 8),
                      Text(
                        'Quantity       : $totalItems',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Price            : ${totalAmount.toStringAsFixed(2)} บาท',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'VAT (7%)      : ${totalVat.toStringAsFixed(2)} บาท',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const Text('------------------------------------'),
                      Text(
                        'Total           : ${totalAll.toStringAsFixed(2)} บาท',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
