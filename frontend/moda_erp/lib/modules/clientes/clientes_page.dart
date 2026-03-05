import 'package:flutter/material.dart';
import 'package:moda_erp/core/components/components.dart';
import 'package:moda_erp/core/layout/base_page.dart';

class ClientesPage extends StatefulWidget {
  const ClientesPage({super.key});

  @override
  State<ClientesPage> createState() => _ClientesPageState();
}

class _ClientesPageState extends State<ClientesPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Map<String, dynamic>> _clientes = [
    {
      'id': '1',
      'nome': 'João Silva',
      'email': 'joao.silva@email.com',
      'telefone': '(11) 99999-1111',
      'status': 'Ativo',
      'compras': 15
    },
    {
      'id': '2',
      'nome': 'Maria Oliveira',
      'email': 'maria.oliveira@email.com',
      'telefone': '(11) 99999-2222',
      'status': 'Ativo',
      'compras': 23
    },
    {
      'id': '3',
      'nome': 'Pedro Santos',
      'email': 'pedro.santos@email.com',
      'telefone': '(11) 99999-3333',
      'status': 'Inativo',
      'compras': 5
    },
    {
      'id': '4',
      'nome': 'Ana Costa',
      'email': 'ana.costa@email.com',
      'telefone': '(11) 99999-4444',
      'status': 'Ativo',
      'compras': 31
    },
    {
      'id': '5',
      'nome': 'Bruno Lima',
      'email': 'bruno.lima@email.com',
      'telefone': '(11) 99999-5555',
      'status': 'Ativo',
      'compras': 8
    },
    {
      'id': '6',
      'nome': 'Carla Souza',
      'email': 'carla.souza@email.com',
      'telefone': '(11) 99999-6666',
      'status': 'Ativo',
      'compras': 12
    },
    {
      'id': '7',
      'nome': 'Roberto Alves',
      'email': 'roberto.alves@email.com',
      'telefone': '(11) 99999-7777',
      'status': 'Inativo',
      'compras': 2
    },
    {
      'id': '8',
      'nome': 'Juliana Ferreira',
      'email': 'juliana.ferreira@email.com',
      'telefone': '(11) 99999-8888',
      'status': 'Ativo',
      'compras': 18
    },
  ];

  List<Map<String, dynamic>> get _filteredClientes {
    if (_searchQuery.isEmpty) return _clientes;
    return _clientes.where((cliente) {
      final nome = cliente['nome'].toString().toLowerCase();
      final email = cliente['email'].toString().toLowerCase();
      final search = _searchQuery.toLowerCase();
      return nome.contains(search) || email.contains(search);
    }).toList();
  }

  int get _clientesAtivos =>
      _clientes.where((c) => c['status'] == 'Ativo').length;
  int get _clientesInativos =>
      _clientes.where((c) => c['status'] == 'Inativo').length;

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Clientes',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: MetricCard(
                    title: 'Clientes Ativos',
                    value: '$_clientesAtivos',
                    icon: Icons.people,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: MetricCard(
                    title: 'Novos Este Mês',
                    value: '8',
                    icon: Icons.person_add,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: MetricCard(
                    title: 'Clientes Inativos',
                    value: '$_clientesInativos',
                    icon: Icons.person_remove,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomTextField(
              label: 'Buscar cliente...',
              prefixIcon: Icons.search,
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildClientList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClientList() {
    final clientes = _filteredClientes;

    if (clientes.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              'Nenhum cliente encontrado',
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
        itemCount: clientes.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final cliente = clientes[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF6C63FF),
              child: Text(
                _getInitials(cliente['nome']),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(cliente['nome'],
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(cliente['email']),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: cliente['status'] == 'Ativo'
                        ? Colors.green.withValues(alpha: 0.1)
                        : Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    cliente['status'],
                    style: TextStyle(
                      color: cliente['status'] == 'Ativo'
                          ? Colors.green
                          : Colors.red,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: () => _showEditDialog(cliente),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, size: 20, color: Colors.red),
                  onPressed: () => _showDeleteDialog(cliente),
                ),
              ],
            ),
            onTap: () => _showClientDetails(cliente),
          );
        },
      ),
    );
  }

  String _getInitials(String name) {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, 2).toUpperCase();
  }

  void _showClientDetails(Map<String, dynamic> cliente) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(cliente['nome']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detailRow(Icons.email, cliente['email']),
            _detailRow(Icons.phone, cliente['telefone']),
            _detailRow(Icons.shopping_bag, '${cliente['compras']} compras'),
            _detailRow(Icons.circle, cliente['status']),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fechar'),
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

  void _showEditDialog(Map<String, dynamic> cliente) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Editar Cliente'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(label: 'Nome', prefixIcon: Icons.person),
            const SizedBox(height: 12),
            CustomTextField(label: 'Email', prefixIcon: Icons.email),
            const SizedBox(height: 12),
            CustomTextField(label: 'Telefone', prefixIcon: Icons.phone),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(Map<String, dynamic> cliente) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir Cliente'),
        content: Text('Tem certeza que deseja excluir ${cliente['nome']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Excluir'),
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
