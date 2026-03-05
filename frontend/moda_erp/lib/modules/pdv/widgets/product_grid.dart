import 'package:flutter/material.dart';

class ProductGrid extends StatelessWidget {
  ProductGrid({super.key});

  final products = List.generate(
    8,
    (index) => {
      'name': 'Produto &{index + 1}',
      'price': 'R\$ 79,90',
      'image': 'https://via.placeholder.com/150',
    },
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Produtos',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Expanded(
            child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 16,
                  mainAxisExtent: 16,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final p = products[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.network(p['image']!, fit: BoxFit.cover),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            children: [
                              Text(p['name']!, style: const TextStyle(color: Colors.blue)),
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                }))
      ],
    );
  }
}
