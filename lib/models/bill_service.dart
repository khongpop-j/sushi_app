import '../models/bill.dart';

class BillService {
  static final List<Bill> _bills = [];

  Future<void> saveBill(Bill bill) async {
    _bills.add(bill);
  }

  Future<List<Bill>> getBills() async {
    return List.from(_bills);
  }
}
