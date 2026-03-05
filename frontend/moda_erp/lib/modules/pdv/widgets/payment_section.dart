import 'package:flutter/material.dart';

class PaymentSection extends StatelessWidget{
  const PaymentSection({super.key});

  @override
  Widget build(BuildContext context){
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: PaymentButton(label: 'dinheiro')),
            SizedBox(width: 8),
            Expanded(child: PaymentButton(label: 'PIX')),
          ],
        ),
        const SizedBox(height: 8),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {}, 
            child: const Text('Finalizar Venda'),
            ),
        ),
      ],
    );
  }
}

class PaymentButton extends StatelessWidget{
  final String label;
  const PaymentButton({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {},
      child: Text(label),
    );
  }
}