import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/cart_item_model.dart';
import 'orders_screen.dart';

class PaymentScreen extends StatefulWidget {
  final List<CartItemModel> cartItems;
  final double totalAmount;

  const PaymentScreen({
    super.key,
    required this.cartItems,
    required this.totalAmount,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedPayment = 'UPI';
  bool _isLoading = false;

  final List<Map<String, dynamic>> _paymentMethods = [
    {'name': 'UPI', 'emoji': '📱', 'desc': 'Pay via UPI'},
    {'name': 'Credit Card', 'emoji': '💳', 'desc': 'Visa / Mastercard'},
    {'name': 'Cash on Delivery', 'emoji': '💵', 'desc': 'Pay when delivered'},
    {'name': 'Net Banking', 'emoji': '🏦', 'desc': 'All major banks'},
  ];

  Future<void> _placeOrder() async {
    setState(() => _isLoading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;

      await FirebaseFirestore.instance.collection('orders').add({
        'userId': user?.uid,
        'userEmail': user?.email,
        'items': widget.cartItems
            .map((item) => {
          'name': item.product.name,
          'emoji': item.product.emoji,
          'price': item.product.price,
          'quantity': item.quantity,
          'totalPrice': item.totalPrice,
        })
            .toList(),
        'totalAmount': widget.totalAmount,
        'paymentMethod': _selectedPayment,
        'status': 'Confirmed',
        'orderDate': DateTime.now().toIso8601String(),
        'timestamp': FieldValue.serverTimestamp(),
      });

      widget.cartItems.clear();

      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🎉', style: TextStyle(fontSize: 60)),
                const SizedBox(height: 16),
                const Text(
                  'Order Placed!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF244855),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Your order of ₹${widget.totalAmount.toStringAsFixed(0)} via $_selectedPayment is confirmed!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF874F41)),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const OrdersScreen()),
                          (route) => route.isFirst,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF244855),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('View Orders'),
                ),
              ],
            ),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Error: $e'),
            backgroundColor: const Color(0xFFE64833)),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBE9D0),
      appBar: AppBar(
        title: const Text('Payment',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF244855),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Summary
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF90AEAD)),
              ),
              child: Column(
                children: [
                  const Text('Order Summary',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF244855),
                      )),
                  const SizedBox(height: 12),
                  ...widget.cartItems.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${item.product.emoji} ${item.product.name} x${item.quantity}',
                          style: const TextStyle(
                              color: Color(0xFF244855)),
                        ),
                        Text(
                          '₹${item.totalPrice.toStringAsFixed(0)}',
                          style: const TextStyle(
                              color: Color(0xFF244855)),
                        ),
                      ],
                    ),
                  )),
                  const Divider(color: Color(0xFF90AEAD)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Color(0xFF244855),
                          )),
                      Text(
                        '₹${widget.totalAmount.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Color(0xFFE64833),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text('Select Payment Method',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF244855),
                )),
            const SizedBox(height: 12),

            ..._paymentMethods.map((method) => GestureDetector(
              onTap: () =>
                  setState(() => _selectedPayment = method['name']),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _selectedPayment == method['name']
                      ? const Color(0xFF244855).withOpacity(0.1)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _selectedPayment == method['name']
                        ? const Color(0xFF244855)
                        : const Color(0xFF90AEAD),
                    width:
                    _selectedPayment == method['name'] ? 2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Text(method['emoji'],
                        style: const TextStyle(fontSize: 30)),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(method['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Color(0xFF244855),
                            )),
                        Text(method['desc'],
                            style: const TextStyle(
                              color: Color(0xFF874F41),
                              fontSize: 13,
                            )),
                      ],
                    ),
                    const Spacer(),
                    if (_selectedPayment == method['name'])
                      const Icon(Icons.check_circle,
                          color: Color(0xFF244855)),
                  ],
                ),
              ),
            )),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _placeOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF244855),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                  'Pay ₹${widget.totalAmount.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}