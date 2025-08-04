import 'package:flutter/material.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  final List<Map<String, dynamic>> orders = const [
    {
      "orderId": "ORD1001",
      "status": "Delivered",
      "amount": 1299,
      "date": "03 Aug 2025",
      "deliveryService": "Rapido",
    },
    {
      "orderId": "ORD1002",
      "status": "Pending",
      "amount": 799,
      "date": "02 Aug 2025",
      "deliveryService": "Ola",
    },
    {
      "orderId": "ORD1003",
      "status": "Cancelled",
      "amount": 599,
      "date": "01 Aug 2025",
      "deliveryService": "Swiggy Genie",
    },
    {
      "orderId": "ORD1004",
      "status": "Delivered",
      "amount": 999,
      "date": "31 Jul 2025",
      "deliveryService": "Dunzo",
    },
    {
      "orderId": "ORD1005",
      "status": "Out for Delivery",
      "amount": 1499,
      "date": "30 Jul 2025",
      "deliveryService": "Porter",
    },
  ];

  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'delivered':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      case 'out for delivery':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("All Orders",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: orders.map((order) {
              return SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Card(
                  color: const Color(0xFFF7F7F7),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Order #${order['orderId']}",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 8),
                        Text("Status: ${order['status']}",
                            style: TextStyle(
                                color: getStatusColor(order['status']),
                                fontWeight: FontWeight.w600)),
                        Text("Amount: ₹${order['amount']}",
                            style: const TextStyle(color: Colors.black87)),
                        Text("Date: ${order['date']}",
                            style: const TextStyle(color: Colors.grey)),
                        const SizedBox(height: 4),
                        Text("Delivery: ${order['deliveryService']}",
                            style: const TextStyle(
                                fontStyle: FontStyle.italic,
                                color: Colors.black54)),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                      "Tracking ${order['orderId']} via ${order['deliveryService']}..."),
                                ),
                              );
                            },
                            icon: const Icon(Icons.location_pin),
                            label: const Text("Track Delivery"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueGrey[700],
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
