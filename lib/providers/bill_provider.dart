import 'package:flutter/material.dart';
import '../models/bill.dart';
import '../models/bill_service.dart';

class BillProvider extends ChangeNotifier {
  List<Bill> _bills = [];
  final BillService _billService = BillService();

  List<Bill> get bills => _bills;

  Future<void> addBill(Bill newBill) async {
    await _billService.saveBill(newBill);
    _bills.add(newBill);
    notifyListeners();
  }

  Future<void> fetchBills() async {
    _bills = await _billService.getBills();
    notifyListeners();
  }
}
