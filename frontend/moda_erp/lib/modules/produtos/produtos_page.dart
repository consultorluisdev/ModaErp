import 'package:flutter/material.dart';
import 'package:moda_erp/core/components/components.dart';
import 'package:moda_erp/core/layout/base_page.dart';

class ProdutosPage extends StatefulWidget {
  const ProdutosPage({super.key});

  @override
  State<ProdutosPage> createState() => _ProdutosPageState();
}

class _ProdutosPageState extends State<ProdutosPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'Todos';

  final List<Map<String, dynamic>> _produtos = [
    {
      'id': '1',
      'nome': 'Camiseta Básica',
      'preco': 49.90,
      'estoque': 50,
      'categoria': 'Camisetas',
      'imagem': '👕'
    },
    {
      'id': '2',
      'nome': 'Calça Jeans',
      'preco': 129.90,
      'estoque': 25,
      'categoria': 'Calças',
      'imagem': '👖'
    },
    {
      'id': '3',
      'nome': 'Jaqueta de Couro',
      'preco': 299.90,
      'estoque': 10,
      'categoria': 'Jaquetas',
      'imagem': '🧥'
    },
    {
      'id': '4',
      'nome': 'Vestido Floral',
      'preco': 89.90,
      'estoque': 30,
      'categoria': 'Vestidos',
      'imagem': '👗'
    },
    {
      'id': '5',
      'nome': 'Tênis Esportivo',
      'preco': 199.90,
      'estoque': 40,
      'categoria': 'Calçados',
      'imagem': '👟'
    },
    {
      'id': '6',
      'nome': 'Bermuda Casual',
      'preco': 59.90,
      'estoque': 35,
      'categoria': 'Calças',
      'imagem': '🩳'
    },
    {
      'id': '7',
      'nome': 'Blusa de Moletom',
      'preco': 79.90,
      'estoque': 20,
      'categoria': 'Blusas',
      'imagem': '🧶'
    },
    {
      'id': '8',
      'nome': 'Saia Plissada',
      'preco': 69.90,
      'estoque': 15,
      'categoria': 'Saias',
      'imagem': '👘'
    },
    {
      'id': '9',
      'nome': 'Sandália Feminina',
      'preco': 89.90,
      'estoque': 28,
      'categoria': 'Calçados',
      'imagem': '👡'
    },
    {
      'id': '10',
      'nome': 'Camisa Social',
      'preco': 99.90,
      'estoque': 22,
      'categoria': 'Camisas',
      'imagem': '👔'
    },
    {
      'id': '11',
      'nome': 'Shorts Jeans',
      'preco': 69.90,
      'estoque': 45,
      'categoria': 'Calças',
      'imagem': '🩳'
    },
    {
      'id': '12',
      'nome': 'Cardigan',
      'preco': 119.90,
      'estoque': 18,
      'categoria': 'Blusas',
      'imagem': '🧥'
    },
  ];

  final List<String> _categorias = [
    'Todos',
    'Camisetas',
    'Calças',
    'Jaquetas',
    'Vestidos',
    'Calçados',
    'Blusas',
    'Saias',
    'Camisas'
  ];

  List<Map<String, dynamic>> get _filteredProdutos {
    var produtos = _produtos;

    if (_selectedCategory != 'Todos') {
      produtos =
          produtos.where((p) => p['categoria'] == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      produtos = produtos.where((produto) {
        final nome = produto['nome'].toString().toLowerCase();
        return nome.contains(_searchQuery.toLowerCase());
      }).toList();
    }

    return produtos;
  }

  int get _totalEstoque =>
      _produtos.fold(0, (sum, p) => sum + (p['estoque'] as int));
  double get _valorEstoque => _produtos.fold(
      0.0, (sum, p) => sum + ((p['preco'] as double) * (p['estoque'] as int)));

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Produtos',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: MetricCard(
                    title: 'Total Produtos',
                    value: '${_produtos.length}',
                    icon: Icons.inventory_2,
                    color: const Color(0xFF6C63FF),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: MetricCard(
                    title: 'Em Estoque',
                    value: '$_totalEstoque',
                    icon: Icons.check_circle,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: MetricCard(
                    title: 'Valor Estoque',
                    value: 'R\$${_valorEstoque.toStringAsFixed(0)}',
                    icon: Icons.attach_money,
                    color: Colors.orange,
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
                    label: 'Buscar produto...',
                    prefixIcon: Icons.search,
                    controller: _searchController,
                    onChanged: (value) => setState(() => _searchQuery = value),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedCategory,
                    decoration: InputDecoration(
                      labelText: 'Categoria',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: _categorias
                        .map((cat) => DropdownMenuItem(
                              value: cat,
                              child: Text(cat),
                            ))
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _selectedCategory = value!),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildProductGrid(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid() {
    final produtos = _filteredProdutos;

    if (produtos.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              'Nenhum produto encontrado',
              style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: produtos.length,
      itemBuilder: (context, index) {
        final produto = produtos[index];
        return _ProductCard(
          produto: produto,
          onTap: () => _showProductDetails(produto),
        );
      },
    );
  }

  void _showProductDetails(Map<String, dynamic> produto) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Text(produto['imagem'], style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 12),
            Expanded(child: Text(produto['nome'])),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detailRow(Icons.category, produto['categoria']),
            _detailRow(Icons.attach_money,
                'R\$ ${produto['preco'].toStringAsFixed(2)}'),
            _detailRow(Icons.inventory, '${produto['estoque']} unidades'),
            _detailRow(Icons.calculate,
                'Valor total: R\$ ${(produto['preco'] * produto['estoque']).toStringAsFixed(2)}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fechar'),
          ),
          ElevatedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Adicionar ao Carrinho'),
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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> produto;
  final VoidCallback onTap;

  const _ProductCard({required this.produto, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final hasLowStock = produto['estoque'] < 15;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: Center(
                  child: Text(
                    produto['imagem'],
                    style: const TextStyle(fontSize: 48),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      produto['nome'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'R\$ ${produto['preco'].toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Color(0xFF6C63FF),
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: hasLowStock
                                ? Colors.red.withValues(alpha: 0.1)
                                : Colors.green.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${produto['estoque']}',
                            style: TextStyle(
                              color: hasLowStock ? Colors.red : Colors.green,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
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
}
