import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFFBE9D0),
      appBar: AppBar(
        title: const Text('My Orders',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF244855),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where('userId', isEqualTo: user?.uid)
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(
                    color: Color(0xFF244855)));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('📦', style: TextStyle(fontSize: 80)),
                  const SizedBox(height: 16),
                  const Text('No orders yet!',
                      style: TextStyle(
                          fontSize: 20, color: Color(0xFF244855))),
                  const SizedBox(height: 8),
                  const Text('Place your first order now',
                      style: TextStyle(color: Color(0xFF874F41))),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF244855),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Shop Now'),
                  ),
                ],
              ),
            );
          }

          final orders = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order =
              orders[index].data() as Map<String, dynamic>;
              final items = order['items'] as List<dynamic>;

              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                color: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Order',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color(0xFF244855),
                              )),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF90AEAD)
                                  .withOpacity(0.3),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              order['status'] ?? 'Confirmed',
                              style: const TextStyle(
                                color: Color(0xFF244855),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ...items.map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${item['emoji']} ${item['name']} x${item['quantity']}',
                              style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF244855)),
                            ),
                            Text(
                              '₹${(item['totalPrice'] as num).toStringAsFixed(0)}',
                              style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF244855)),
                            ),
                          ],
                        ),
                      )),
                      const Divider(color: Color(0xFF90AEAD)),
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${order['paymentMethod']} • ₹${(order['totalAmount'] as num).toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE64833),
                            ),
                          ),
                          Text(
                            order['orderDate'] != null
                                ? order['orderDate']
                                .toString()
                                .substring(0, 10)
                                : '',
                            style: const TextStyle(
                                color: Color(0xFF874F41), fontSize: 12),
                          ),
                        ],
                      ),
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