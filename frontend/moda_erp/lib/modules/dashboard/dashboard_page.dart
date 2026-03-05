import 'package:flutter/material.dart';
import 'package:moda_erp/core/layout/base_page.dart';
import 'package:moda_erp/core/theme/app_colors.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 900;

    return BasePage(
      title: 'Olá, Ana!',
      currentIndex: 0,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMetricCards(isMobile),
            const SizedBox(height: 24),
            if (isMobile) ...[
              _buildRecentSalesTable(),
              const SizedBox(height: 24),
              _buildTopProductsCard(),
            ] else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: _buildRecentSalesTable(),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: _buildTopProductsCard(),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCards(bool isMobile) {
    if (isMobile) {
      return Column(
        children: [
          _MetricCard(
            title: 'Pedidos do Dia',
            value: '24',
            icon: Icons.shopping_bag_outlined,
            color: AppColors.primary,
          ),
          const SizedBox(height: 12),
          _MetricCard(
            title: 'Faturamento',
            value: 'R\$ 1.250,00',
            icon: Icons.attach_money,
            color: AppColors.success,
          ),
          const SizedBox(height: 12),
          _MetricCard(
            title: 'Estoque',
            value: '320',
            icon: Icons.inventory_2_outlined,
            color: AppColors.warning,
          ),
          const SizedBox(height: 12),
          _MetricCard(
            title: 'Clientes Ativos',
            value: '150',
            icon: Icons.people_outline,
            color: AppColors.secondary,
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: _MetricCard(
            title: 'Pedidos do Dia',
            value: '24',
            icon: Icons.shopping_bag_outlined,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _MetricCard(
            title: 'Faturamento',
            value: 'R\$ 1.250,00',
            icon: Icons.attach_money,
            color: AppColors.success,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _MetricCard(
            title: 'Estoque',
            value: '320',
            icon: Icons.inventory_2_outlined,
            color: AppColors.warning,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _MetricCard(
            title: 'Clientes Ativos',
            value: '150',
            icon: Icons.people_outline,
            color: AppColors.secondary,
          ),
        ),
      ],
    );
  }

  Widget _buildRecentSalesTable() {
    final sales = [
      {
        'id': '#001',
        'cliente': 'Maria Silva',
        'produto': 'Camiseta Básica',
        'valor': 'R\$ 49,90',
        'status': 'Concluída'
      },
      {
        'id': '#002',
        'cliente': 'João Santos',
        'produto': 'Calça Jeans',
        'valor': 'R\$ 129,90',
        'status': 'Concluída'
      },
      {
        'id': '#003',
        'cliente': 'Ana Oliveira',
        'produto': 'Vestido Floral',
        'valor': 'R\$ 89,90',
        'status': 'Pendente'
      },
      {
        'id': '#004',
        'cliente': 'Carlos Lima',
        'produto': 'Tênis Esportivo',
        'valor': 'R\$ 199,90',
        'status': 'Concluída'
      },
      {
        'id': '#005',
        'cliente': 'Paula Souza',
        'produto': 'Blusa de Moletom',
        'valor': 'R\$ 79,90',
        'status': 'Concluída'
      },
    ];

    return Container(
      padding: const EdgeInsets.all(AppDimens.paddingMedium),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppDimens.borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Vendas Recentes',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(
                AppColors.background,
              ),
              columns: const [
                DataColumn(
                    label: Text('ID',
                        style: TextStyle(fontWeight: FontWeight.bold))),
                DataColumn(
                    label: Text('Cliente',
                        style: TextStyle(fontWeight: FontWeight.bold))),
                DataColumn(
                    label: Text('Produto',
                        style: TextStyle(fontWeight: FontWeight.bold))),
                DataColumn(
                    label: Text('Valor',
                        style: TextStyle(fontWeight: FontWeight.bold))),
                DataColumn(
                    label: Text('Status',
                        style: TextStyle(fontWeight: FontWeight.bold))),
              ],
              rows: sales.map((sale) {
                final isConcluida = sale['status'] == 'Concluída';
                return DataRow(
                  cells: [
                    DataCell(Text(sale['id']!)),
                    DataCell(Text(sale['cliente']!)),
                    DataCell(Text(sale['produto']!)),
                    DataCell(Text(sale['valor']!)),
                    DataCell(
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isConcluida
                              ? AppColors.success.withValues(alpha: 0.1)
                              : AppColors.warning.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          sale['status']!,
                          style: TextStyle(
                            color: isConcluida
                                ? AppColors.success
                                : AppColors.warning,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopProductsCard() {
    final products = [
      {
        'nome': 'Camiseta Básica',
        'imagem': '👕',
        'vendas': '45',
        'preco': 'R\$ 49,90'
      },
      {
        'nome': 'Calça Jeans',
        'imagem': '👖',
        'vendas': '32',
        'preco': 'R\$ 129,90'
      },
      {
        'nome': 'Tênis Esportivo',
        'imagem': '👟',
        'vendas': '28',
        'preco': 'R\$ 199,90'
      },
      {
        'nome': 'Vestido Floral',
        'imagem': '👗',
        'vendas': '25',
        'preco': 'R\$ 89,90'
      },
    ];

    return Container(
      padding: const EdgeInsets.all(AppDimens.paddingMedium),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppDimens.borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Top Produtos',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          ...products.map((product) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          product['imagem']!,
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product['nome']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            '${product['vendas']} vendas',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      product['preco']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimens.paddingMedium),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppDimens.borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppDimens.borderRadius),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
