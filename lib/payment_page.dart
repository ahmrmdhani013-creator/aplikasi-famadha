import 'package:flutter/material.dart';
import 'qr_payment_page.dart';
import 'order_data.dart';

class PaymentPage extends StatefulWidget {
  final Map<String, dynamic> product;
  final int qty;

  const PaymentPage({
    super.key,
    required this.product,
    required this.qty,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String selectedMethod = "COD";
  String selectedBank = "";
  String searchBank = "";

  final List<String> banks = [
    "BCA",
    "BRI",
    "BNI",
    "Mandiri",
    "CIMB Niaga",
    "BTN",
    "Danamon",
    "Permata",
  ];

  @override
  Widget build(BuildContext context) {
    final int totalPrice =
        (widget.product["price"] as int) * widget.qty;

    final List<String> filteredBanks = banks
        .where((bank) =>
            bank.toLowerCase().contains(searchBank.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2ECC40),
        title: const Text("Pembayaran"),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            _paymentTile(
              title: "Bayar di Tempat (COD)",
              icon: Icons.local_shipping,
              value: "COD",
            ),
            _paymentTile(
              title: "Bayar Online (QR / Bank)",
              icon: Icons.qr_code,
              value: "BANK",
            ),

            if (selectedMethod == "BANK") ...[
              Padding(
                padding: const EdgeInsets.all(15),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Cari bank...",
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() => searchBank = value);
                  },
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: filteredBanks.length,
                  itemBuilder: (context, index) {
                    final bank = filteredBanks[index];
                    final isSelected = selectedBank == bank;

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 5),
                      child: ListTile(
                        tileColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(
                            color: isSelected
                                ? Colors.green
                                : Colors.grey.shade300,
                          ),
                        ),
                        title: Text(bank),
                        trailing: isSelected
                            ? const Icon(Icons.check_circle,
                                color: Colors.green)
                            : null,
                        onTap: () {
                          setState(() => selectedBank = bank);
                        },
                      ),
                    );
                  },
                ),
              ),
            ] else
              const Spacer(),

            _bottom(totalPrice),
          ],
        ),
      ),
    );
  }

  Widget _bottom(int totalPrice) {
    return Container(
      padding: const EdgeInsets.all(15),
      color: Colors.white,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Total Bayar"),
              Text(
                "Rp ${_format(totalPrice)}",
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.green),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _placeOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text("TEMPATKAN PESANAN"),
            ),
          )
        ],
      ),
    );
  }

  void _placeOrder() {
    // 🔥 SIMPAN PESANAN
    OrderData.orders.add({
      "name": widget.product["name"],
      "price": widget.product["price"],
      "image": widget.product["image"],
      "qty": widget.qty,
    });

    if (selectedMethod == "BANK") {
      if (selectedBank.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Pilih bank terlebih dahulu")),
        );
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => QrPaymentPage(
            product: widget.product,
            qty: widget.qty,
            totalPrice:
                (widget.product["price"] as int) * widget.qty,
            bankName: selectedBank,
          ),
        ),
      );
    } else {
      _success();
    }
  }

  void _success() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Berhasil"),
        content: const Text("Pesanan berhasil dibuat"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  Widget _paymentTile({
    required String title,
    required IconData icon,
    required String value,
  }) {
    final isSelected = selectedMethod == value;

    return Padding(
      padding: const EdgeInsets.all(10),
      child: ListTile(
        tileColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected ? Colors.green : Colors.grey.shade300,
          ),
        ),
        title: Text(title),
        trailing: Icon(icon,
            color: isSelected ? Colors.green : Colors.grey),
        onTap: () {
          setState(() {
            selectedMethod = value;
            selectedBank = "";
          });
        },
      ),
    );
  }

  String _format(int value) {
    return value
        .toString()
        .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'),
            (match) => '.');
  }
}
