import 'package:flutter/material.dart';
import 'payment_section.dart';

class CartPanel extends StatefulWidget {
  const CartPanel({super.key});

@override
  State<CartPanel> createState() => _CartPanelState();
}
class _CartPanelState extends State<CartPanel> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Column(
        children: [
          const Text(
            'Carrinho',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const ListTile(
            title: Text('Camisa Polo'),
            subtitle: Text('R\$ 79,90'),
            trailing: Text('x1'),
          ),
          const Spacer(),
          const Divider(),
          const Text('Total: R\$ 79,90',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          const PaymentSection(),
        ],
      ),
    );
  }
}