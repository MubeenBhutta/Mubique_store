import 'package:flutter/material.dart';
import 'package:mbshop/cartscreen.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Center(child: Text('Checkout')),
        leading: Container(
          child: IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Cartscreen()),
              );
            },
            icon: Icon(Icons.arrow_back),
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.notification_add)),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Summary
            _sectionTitle('Order Summary'),
            _orderItem(
              name: 'Jocker Shoes',
              price: '130\$',
              qty: 1,
              image: 'assets/images/img1.png',
            ),
            Divider(thickness: 1, color: Colors.grey.shade300),

            // Shipping Address
            SizedBox(height: 20),
            _sectionTitle('Shipping Address'),
            _addressCard(),

            // Delivery Method
            SizedBox(height: 20),
            _sectionTitle('Delivery Method'),
            _optionTile('Standard (3-5 Days)', selected: true),
            _optionTile('Express (1-2 Days)'),

            // Payment Method
            SizedBox(height: 20),
            _sectionTitle('Payment Method'),
            _optionTile('Cash on Delivery', selected: true),
            _optionTile('Credit/Debit Card'),
            _optionTile('JazzCash / EasyPaisa'),

            // Voucher Code
            SizedBox(height: 20),
            _sectionTitle('Apply Voucher'),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFFFF8E1), // Cream
                      hintText: 'Enter code',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text('Apply'),
                ),
              ],
            ),

            // Cost Summary
            SizedBox(height: 30),
            _sectionTitle('Total Summary'),
            _costRow('Subtotal', '130\$'),
            _costRow('Delivery', '5\$'),
            _costRow('Discount', '-10\$'),
            Divider(),
            _costRow('Total', '125\$', isBold: true),

            SizedBox(height: 30),
            // Place Order
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Center(
                child: Text(
                  'Place Order',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      title,
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
    ),
  );

  Widget _orderItem({
    required String name,
    required String price,
    required int qty,
    required String image,
  }) => Row(
    children: [
      Container(
        height: 70,
        width: 70,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.grey.shade200,
        ),
        child: Image.asset(image, fit: BoxFit.contain),
      ),
      SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 4),
            Text('Qty: $qty', style: TextStyle(color: Colors.grey.shade700)),
          ],
        ),
      ),
      Text(price, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    ],
  );

  Widget _addressCard() => Container(
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Color.fromARGB(255, 235, 236, 236), // Light Blue
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mubeen Bhutta',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        Text('street #4, Muslim Town, Bahawalpure'),
        Text('Phone: 03307671777'),
      ],
    ),
  );

  Widget _optionTile(String title, {bool selected = false}) => ListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(title),
    trailing: selected
        ? Icon(Icons.check_circle, color: Colors.orange)
        : Icon(Icons.radio_button_unchecked, color: Colors.grey),
    onTap: () {},
  );

  Widget _costRow(String label, String value, {bool isBold = false}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    ),
  );
}
