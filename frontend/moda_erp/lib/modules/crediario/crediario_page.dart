import 'package:flutter/material.dart';
import 'package:moda_erp/core/components/components.dart';
import 'package:moda_erp/core/layout/base_page.dart';

class CrediarioPage extends StatefulWidget {
  const CrediarioPage({super.key});

  @override
  State<CrediarioPage> createState() => _CrediarioPageState();
}

class _CrediarioPageState extends State<CrediarioPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _filtroStatus = 'Todos';

  final List<Map<String, dynamic>> _parcelas = [
    {
      'id': '1',
      'cliente': 'Maria Oliveira',
      'valor': 150.00,
      'parcela': '3/5',
      'vencimento': '20/02/2026',
      'status': 'Pendente',
      'telefone': '(11) 99999-2222'
    },
    {
      'id': '2',
      'cliente': 'Ana Costa',
      'valor': 89.90,
      'parcela': '1/3',
      'vencimento': '25/02/2026',
      'status': 'Pendente',
      'telefone': '(11) 99999-4444'
    },
    {
      'id': '3',
      'cliente': 'João Silva',
      'valor': 200.00,
      'parcela': '5/6',
      'vencimento': '15/02/2026',
      'status': 'Atrasado',
      'telefone': '(11) 99999-1111'
    },
    {
      'id': '4',
      'cliente': 'Carla Souza',
      'valor': 75.00,
      'parcela': '2/4',
      'vencimento': '18/02/2026',
      'status': 'Pago',
      'telefone': '(11) 99999-6666'
    },
    {
      'id': '5',
      'cliente': 'Bruno Lima',
      'valor': 120.00,
      'parcela': '1/4',
      'vencimento': '28/02/2026',
      'status': 'Pendente',
      'telefone': '(11) 99999-5555'
    },
    {
      'id': '6',
      'cliente': 'Juliana Ferreira',
      'valor': 250.00,
      'parcela': '4/5',
      'vencimento': '10/02/2026',
      'status': 'Atrasado',
      'telefone': '(11) 99999-8888'
    },
  ];

  List<Map<String, dynamic>> get _filteredParcelas {
    var parcelas = _parcelas;

    if (_filtroStatus != 'Todos') {
      parcelas = parcelas.where((p) => p['status'] == _filtroStatus).toList();
    }

    if (_searchQuery.isEmpty) return parcelas;
    return parcelas.where((parcela) {
      final cliente = parcela['cliente'].toString().toLowerCase();
      final search = _searchQuery.toLowerCase();
      return cliente.contains(search);
    }).toList();
  }

  double get _totalReceber => _parcelas
      .where((p) => p['status'] != 'Pago')
      .fold(0.0, (sum, p) => sum + (p['valor'] as double));

  int get _pendentes =>
      _parcelas.where((p) => p['status'] == 'Pendente').length;
  int get _atrasados =>
      _parcelas.where((p) => p['status'] == 'Atrasado').length;
  int get _pagos => _parcelas.where((p) => p['status'] == 'Pago').length;

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Crediário',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: MetricCard(
                    title: 'Total a Receber',
                    value: 'R\$ ${_totalReceber.toStringAsFixed(2)}',
                    icon: Icons.attach_money,
                    color: const Color(0xFF6C63FF),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: MetricCard(
                    title: 'Pendentes',
                    value: '$_pendentes',
                    icon: Icons.pending,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: MetricCard(
                    title: 'Atrasados',
                    value: '$_atrasados',
                    icon: Icons.warning,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: CustomTextField(
                    label: 'Buscar cliente...',
                    prefixIcon: Icons.search,
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _filtroStatus,
                    decoration: InputDecoration(
                      labelText: 'Status',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    items: ['Todos', 'Pendente', 'Atrasado', 'Pago']
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _filtroStatus = value!),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () => _showNovaParcelaDialog(),
                  icon: const Icon(Icons.add),
                  label: const Text('Nova'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 16),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildParcelaList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParcelaList() {
    final parcelas = _filteredParcelas;

    if (parcelas.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.credit_card_off, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              'Nenhuma parcela encontrada',
              style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
            ),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: parcelas.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final parcela = parcelas[index];
          final status = parcela['status'] as String;

          return ListTile(
            leading: CircleAvatar(
              backgroundColor: _getStatusColor(status).withValues(alpha: 0.2),
              child: Icon(Icons.person, color: _getStatusColor(status)),
            ),
            title: Text(parcela['cliente'],
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle:
                Text('${parcela['parcela']} - Venc: ${parcela['vencimento']}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'R\$ ${parcela['valor'].toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: _getStatusColor(status).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          color: _getStatusColor(status),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                if (status != 'Pago')
                  IconButton(
                    icon: const Icon(Icons.check_circle, color: Colors.green),
                    onPressed: () => _showReceberDialog(parcela),
                    tooltip: 'Marcar como pago',
                  ),
                IconButton(
                  icon: const Icon(Icons.phone, color: Color(0xFF6C63FF)),
                  onPressed: () => _showWhatsappDialog(parcela),
                  tooltip: 'Enviar WhatsApp',
                ),
              ],
            ),
            onTap: () => _showParcelaDetails(parcela),
          );
        },
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Pago':
        return Colors.green;
      case 'Atrasado':
        return Colors.red;
      case 'Pendente':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  void _showParcelaDetails(Map<String, dynamic> parcela) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(parcela['cliente']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detailRow(Icons.credit_card, 'Parcela ${parcela['parcela']}'),
            _detailRow(Icons.attach_money,
                'R\$ ${parcela['valor'].toStringAsFixed(2)}'),
            _detailRow(
                Icons.calendar_today, 'Vencimento: ${parcela['vencimento']}'),
            _detailRow(Icons.info, 'Status: ${parcela['status']}'),
            _detailRow(Icons.phone, parcela['telefone']),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fechar'),
          ),
          if (parcela['status'] != 'Pago')
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showReceberDialog(parcela);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: const Text('Receber'),
            ),
        ],
      ),
    );
  }

  Widget _detailRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF6C63FF)),
          const SizedBox(width: 8),
          Text(text),
        ],
      ),
    );
  }

  void _showReceberDialog(Map<String, dynamic> parcela) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar Pagamento'),
        content: Text(
          'Marcar parcela de R\$ ${parcela['valor'].toStringAsFixed(2)} de ${parcela['cliente']} como paga?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  void _showWhatsappDialog(Map<String, dynamic> parcela) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Enviar Lembrete'),
        content: Text(
          'Enviar lembrete de pagamento para ${parcela['cliente']}?\n\nTelefone: ${parcela['telefone']}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: const Text('Enviar WhatsApp'),
          ),
        ],
      ),
    );
  }

  void _showNovaParcelaDialog() {
    final nomeController = TextEditingController();
    final valorController = TextEditingController();
    final parcelasController = TextEditingController(text: '1/3');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nova Parcela'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                label: 'Nome do Cliente',
                prefixIcon: Icons.person,
                controller: nomeController,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Valor Total',
                prefixIcon: Icons.attach_money,
                controller: valorController,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Parcelas (ex: 1/3)',
                prefixIcon: Icons.format_list_numbered,
                controller: parcelasController,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C63FF)),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
