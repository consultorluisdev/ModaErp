import 'package:flutter/material.dart';
import 'package:moda_erp/core/layout/base_page.dart';
import 'package:moda_erp/core/theme/app_colors.dart';
import 'package:moda_erp/services/api_services.dart';
import 'package:fl_chart/fl_chart.dart';

class RelatoriosPage extends StatefulWidget {
  const RelatoriosPage({super.key});

  @override
  State<RelatoriosPage> createState() => _RelatoriosPageState();
}

class _RelatoriosPageState extends State<RelatoriosPage> {
  List<dynamic> _vendas = [];
  List<dynamic> _produtos = [];
  List<dynamic> _clientes = [];
  bool _loading = true;
  String _periodo = 'semana';

  @override
  void initState() {
    super.initState();
    _loadDados();
  }

  Future<void> _loadDados() async {
    try {
      final api = ApiServices();
      final vendasRes = await api.get('/api/vendas');
      final produtosRes = await api.get('/api/produtos');
      final clientesRes = await api.get('/api/clientes');

      setState(() {
        _vendas = vendasRes.data;
        _produtos = produtosRes.data;
        _clientes = clientesRes.data;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  double get _totalVendas {
    return _vendas.fold(0.0, (sum, v) => sum + (v['total'] as num).toDouble());
  }

  int get _totalItens {
    return _vendas.fold(0, (sum, v) {
      final itens = v['itens'] as List? ?? [];
      return sum + itens.fold(0, (s, i) => s + (i['quantidade'] as int));
    });
  }

  int get _vendasCrediario {
    return _vendas.where((v) => v['crediario'] == true).length;
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const BasePage(
        title: 'Relatórios',
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return BasePage(
      title: 'Relatórios',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPeriodoSelector(),
            const SizedBox(height: 20),
            _buildCards(),
            const SizedBox(height: 20),
            _buildGraficoVendas(),
            const SizedBox(height: 20),
            _buildProdutosMaisVendidos(),
            const SizedBox(height: 20),
            _buildVendasRecentes(),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodoSelector() {
    return Row(
      children: [
        const Text('Período: ', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(width: 10),
        ChoiceChip(
          label: const Text('Semana'),
          selected: _periodo == 'semana',
          onSelected: (_) => setState(() => _periodo = 'semana'),
        ),
        const SizedBox(width: 8),
        ChoiceChip(
          label: const Text('Mês'),
          selected: _periodo == 'mes',
          onSelected: (_) => setState(() => _periodo = 'mes'),
        ),
        const SizedBox(width: 8),
        ChoiceChip(
          label: const Text('Ano'),
          selected: _periodo == 'ano',
          onSelected: (_) => setState(() => _periodo = 'ano'),
        ),
      ],
    );
  }

  Widget _buildCards() {
    return Row(
      children: [
        Expanded(
          child: _MetricCard(
            titulo: 'Total de Vendas',
            valor: 'R\$ ${_totalVendas.toStringAsFixed(2)}',
            icone: Icons.attach_money,
            cor: AppColors.success,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _MetricCard(
            titulo: 'Itens Vendidos',
            valor: '$_totalItens',
            icone: Icons.shopping_bag,
            cor: AppColors.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _MetricCard(
            titulo: 'Vendas no Crediário',
            valor: '$_vendasCrediario',
            icone: Icons.account_balance,
            cor: Colors.orange,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _MetricCard(
            titulo: 'Clientes',
            valor: '${_clientes.length}',
            icone: Icons.people,
            cor: Colors.purple,
          ),
        ),
      ],
    );
  }

  Widget _buildGraficoVendas() {
    final crediario = _vendas.where((v) => v['crediario'] == true).length;
    final avista = _vendas.length - crediario;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Vendas por Forma de Pagamento',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 40,
                  sections: [
                    PieChartSectionData(
                      value: avista.toDouble(),
                      title: 'À Vista\n$avista',
                      color: AppColors.success,
                      radius: 60,
                      titleStyle:
                          const TextStyle(fontSize: 12, color: Colors.white),
                    ),
                    if (crediario > 0)
                      PieChartSectionData(
                        value: crediario.toDouble(),
                        title: 'Crediário\n$crediario',
                        color: Colors.orange,
                        radius: 60,
                        titleStyle:
                            const TextStyle(fontSize: 12, color: Colors.white),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProdutosMaisVendidos() {
    final Map<int, int> contagem = {};
    for (var venda in _vendas) {
      final itens = venda['itens'] as List? ?? [];
      for (var item in itens) {
        final pid = item['produtoId'] as int;
        contagem[pid] = (contagem[pid] ?? 0) + (item['quantidade'] as int);
      }
    }

    final maisVendidos = contagem.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final top5 = maisVendidos.take(5).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Produtos Mais Vendidos',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            if (top5.isEmpty)
              const Text('Nenhuma venda registrada ainda.')
            else
              ...top5.map((e) {
                final produto = _produtos.firstWhere(
                  (p) => p['id'] == e.key,
                  orElse: () => {'nome': 'Produto #$e'},
                );
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 8),
                      Expanded(child: Text(produto['nome'] ?? 'Desconhecido')),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withAlpha(25),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text('${e.value} unidades',
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  Widget _buildVendasRecentes() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Vendas Recentes',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            if (_vendas.isEmpty)
              const Text('Nenhuma venda registrada ainda.')
            else
              DataTable(
                columns: const [
                  DataColumn(label: Text('ID')),
                  DataColumn(label: Text('Data')),
                  DataColumn(label: Text('Total')),
                  DataColumn(label: Text('Tipo')),
                ],
                rows: _vendas
                    .take(10)
                    .map((v) => DataRow(cells: [
                          DataCell(Text('#${v['id']}')),
                          DataCell(Text(
                              v['data']?.toString().substring(0, 10) ?? '-')),
                          DataCell(Text(
                              'R\$ ${(v['total'] as num).toStringAsFixed(2)}')),
                          DataCell(Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: v['crediario'] == true
                                  ? Colors.orange.withAlpha(50)
                                  : AppColors.success.withAlpha(50),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              v['crediario'] == true ? 'Crediário' : 'À Vista',
                              style: TextStyle(
                                color: v['crediario'] == true
                                    ? Colors.orange
                                    : AppColors.success,
                                fontSize: 12,
                              ),
                            ),
                          )),
                        ]))
                    .toList(),
              ),
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String titulo;
  final String valor;
  final IconData icone;
  final Color cor;

  const _MetricCard({
    required this.titulo,
    required this.valor,
    required this.icone,
    required this.cor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icone, color: cor, size: 24),
                const SizedBox(width: 8),
                Expanded(
                    child: Text(titulo, style: const TextStyle(fontSize: 14))),
              ],
            ),
            const SizedBox(height: 12),
            Text(valor,
                style: TextStyle(
                    fontSize: 24, fontWeight: FontWeight.bold, color: cor)),
          ],
        ),
      ),
    );
  }
}
