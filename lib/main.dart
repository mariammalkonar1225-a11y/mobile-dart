import 'package:flutter/material.dart';

void main() {
  runApp(MobileShopApp());
}

class MobileShopApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: BillingPage());
  }
}

class BillingPage extends StatefulWidget {
  @override
  _BillingPageState createState() => _BillingPageState();
}

class _BillingPageState extends State<BillingPage> {
  final nameController = TextEditingController();
  final qtyController = TextEditingController();

  String selectedItem = "iPhone 14";

  Map<String, double> products = {
    "iPhone 14": 70000,
    "Samsung S23": 60000,
    "OnePlus 11": 50000,
    "Redmi Note 12": 20000,
    "Charger": 1000,
    "Earbuds": 3000,
    "Mobile Cover": 500,
  };

  List<Map<String, dynamic>> cart = [];

  double total = 0;

  void addItem() {
    int? qty = int.tryParse(qtyController.text);

    if (qty == null || qty <= 0) return;

    double price = products[selectedItem]!;

    setState(() {
      cart.add({"name": selectedItem, "qty": qty, "price": price});

      total += price * qty;
    });

    qtyController.clear();
  }

  @override
  Widget build(BuildContext context) {
    double discount = total > 50000 ? total * 0.10 : 0;
    double discountedTotal = total - discount;
    double gst = discountedTotal * 0.18;
    double finalAmount = discountedTotal + gst;

    return Scaffold(
      appBar: AppBar(
        title: Text("📱 Mobile Shop Billing"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Customer Name"),
            ),

            SizedBox(height: 10),

            DropdownButton<String>(
              value: selectedItem,
              isExpanded: true,
              items: products.keys.map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text("$item - ₹${products[item]}"),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedItem = value!;
                });
              },
            ),

            SizedBox(height: 10),

            TextField(
              controller: qtyController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Quantity"),
            ),

            SizedBox(height: 10),

            ElevatedButton(onPressed: addItem, child: Text("Add Item")),

            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: cart.length,
                itemBuilder: (context, index) {
                  var item = cart[index];
                  return ListTile(
                    title: Text(item["name"]),
                    subtitle: Text("Qty: ${item["qty"]}  |  ₹${item["price"]}"),
                    trailing: Text("₹${item["qty"] * item["price"]}"),
                  );
                },
              ),
            ),

            Divider(),

            Text("Subtotal: ₹$total"),
            Text("Discount: ₹$discount"),
            Text("After Discount: ₹$discountedTotal"),
            Text("GST (18%): ₹$gst"),
            Text(
              "Final Amount: ₹$finalAmount",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
