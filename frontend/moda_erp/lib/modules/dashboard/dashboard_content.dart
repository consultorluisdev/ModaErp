import 'package:flutter/material.dart';
import '../../core/constants.dart';

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return Center(
        child: Container(
          width: constraints.maxWidth > 1200 ? 1200 : constraints.maxWidth,
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Olá Ana!",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: const [
                        Icon(Icons.notifications_none),
                        SizedBox(width: 16),
                        CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.grey,
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 30),
                // cards métrocas
                GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: constraints.maxWidth > 900 ? 4 : 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: 2.2,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    _MetricCard(title: 'Pedidos do Dia', value: "32"),
                    _MetricCard(title: "Faturamento", value: "R\$ 12.800"),
                    _MetricCard(title: "Estoque", value: "128 Peças"),
                    _MetricCard(title: "Clientes Ativos", value: "520"),
                  ],
                ),
                const SizedBox(height: 40),

                // Vendas + Top Produtos
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // vendas recentes
                    Expanded(
                      flex: 2,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                            color: AppColors.card, borderRadius: BorderRadius.circular(16)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Vendas Recentes",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: 20),
                            _SaleItem(),
                            _SaleItem(),
                            _SaleItem(),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(width: 24),

                    /// Top Produtos
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Top Produtos",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: 20),
                            _ProductItem(),
                            SizedBox(height: 16),
                            _ProductItem(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;

  const _MetricCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: const TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          )
        ],
      ),
    );
  }
}

class _SaleItem extends StatelessWidget {
  const _SaleItem();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text("Pedido #1023"),
          Text("R\$ 300,00"),
        ],
      ),
    );
  }
}

class _ProductItem extends StatelessWidget {
  const _ProductItem();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text("Produto Exemplo"),
        ),
        const Text("R\$ 129,90"),
      ],
    );
  }
}
