import 'package:flutter/material.dart';
import 'package:moda_erp/core/layout/base_page.dart';
import 'package:moda_erp/core/theme/app_colors.dart';
import 'package:moda_erp/services/api_services.dart';

class PdvPage extends StatefulWidget {
  const PdvPage({super.key});

  @override
  State<PdvPage> createState() => _PdvPageState();
}

class _PdvPageState extends State<PdvPage> {
  List<Map<String, dynamic>> _produtos = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadProdutos();
  }

  Future<void> _loadProdutos() async {
    try {
      final api = ApiServices();
      final response = await api.get('/api/produtos');
      final produtos = response.data as List;
      setState(() {
        _produtos = produtos
            .map((p) => {
                  'id': p['id'].toString(),
                  'nome': p['nome'],
                  'preco': (p['preco'] as num).toDouble(),
                  'categoria': 'Geral',
                  'imagem': '👕'
                })
            .toList();
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  final List<Map<String, dynamic>> _cart = [];
  String _selectedCategory = 'Todos';
  String _searchQuery = '';
  String _selectedPayment = 'Dinheiro';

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

  final List<Map<String, dynamic>> _paymentMethods = [
    {'nome': 'Dinheiro', 'icone': Icons.money},
    {'nome': 'Cartão', 'icone': Icons.credit_card},
    {'nome': 'Pix', 'icone': Icons.pix},
    {'nome': 'Crediário', 'icone': Icons.account_balance},
  ];

  List<Map<String, dynamic>> get _filteredProdutos {
    var produtos = _produtos;

    if (_selectedCategory != 'Todos') {
      produtos =
          produtos.where((p) => p['categoria'] == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      produtos = produtos
          .where((p) => p['nome']
              .toString()
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()))
          .toList();
    }

    return produtos;
  }

  double get _total => _cart.fold(
      0.0, (sum, item) => sum + (item['preco'] * item['quantidade']));
  int get _itemCount =>
      _cart.fold(0, (sum, item) => sum + (item['quantidade'] as int));

  void _addToCart(Map<String, dynamic> produto) {
    setState(() {
      final existingIndex =
          _cart.indexWhere((item) => item['id'] == produto['id']);
      if (existingIndex >= 0) {
        _cart[existingIndex]['quantidade']++;
      } else {
        _cart.add({...produto, 'quantidade': 1});
      }
    });
  }

  void _removeFromCart(String id) {
    setState(() {
      _cart.removeWhere((item) => item['id'] == id);
    });
  }

  void _updateQuantity(String id, int delta) {
    setState(() {
      final index = _cart.indexWhere((item) => item['id'] == id);
      if (index >= 0) {
        final newQty = _cart[index]['quantidade'] + delta;
        if (newQty <= 0) {
          _cart.removeAt(index);
        } else {
          _cart[index]['quantidade'] = newQty;
        }
      }
    });
  }

  void _clearCart() {
    setState(() {
      _cart.clear();
    });
  }

  List<Map<String, dynamic>> _clientes = [];
  int? _selectedClienteId;

  Future<void> _loadClientes() async {
    try {
      final api = ApiServices();
      final response = await api.get('/api/clientes');
      final clientes = response.data as List;
      setState(() {
        _clientes = clientes
            .map((c) => {
                  'id': c['id'],
                  'nome': c['nome'],
                  'limiteCredito': c['limiteCredito']
                })
            .toList();
      });
    } catch (e) {
      // erro ao carregar clientes
    }
  }

  void _finalizeSale() async {
    if (_cart.isEmpty) return;

    if (_selectedPayment == 'Crediário') {
      await _loadClientes();
      if (!mounted) return;

      final clienteSelecionado = await showDialog<Map<String, dynamic>>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Selecione o Cliente'),
          content: SizedBox(
            width: 300,
            height: 300,
            child: ListView.builder(
              itemCount: _clientes.length,
              itemBuilder: (context, index) {
                final cliente = _clientes[index];
                return ListTile(
                  title: Text(cliente['nome']),
                  subtitle: Text(
                      'Limite: R\$ ${cliente['limiteCredito'].toStringAsFixed(2)}'),
                  onTap: () => Navigator.pop(context, cliente),
                );
              },
            ),
          ),
        ),
      );

      if (clienteSelecionado == null) return;
      _selectedClienteId = clienteSelecionado['id'];
    }

    try {
      final api = ApiServices();

      final vendaData = {
        'clienteId': _selectedClienteId,
        'crediario': _selectedPayment == 'Crediário',
        'itens': _cart
            .map((item) => {
                  'produtoId': int.parse(item['id']),
                  'quantidade': item['quantidade']
                })
            .toList()
      };

      await api.post('/api/vendas', data: vendaData);

      if (!mounted) return;
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimens.borderRadius),
          ),
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: AppColors.success, size: 28),
              SizedBox(width: 8),
              Text('Venda Finalizada!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Total: R\$ ${_total.toStringAsFixed(2)}'),
              const SizedBox(height: 8),
              Text('$_itemCount itens vendidos'),
              const SizedBox(height: 8),
              Text('Forma de pagamento: $_selectedPayment'),
              if (_selectedPayment == 'Crediário') ...[
                const SizedBox(height: 8),
                const Text('Venda registrada no crediário!',
                    style: TextStyle(color: AppColors.success)),
              ],
              const SizedBox(height: 16),
              const Text('Obrigado pela preferência!'),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _cart.clear();
                  _selectedClienteId = null;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
              ),
              child: const Text('Nova Venda'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Erro ao salvar venda: $e'),
            backgroundColor: AppColors.error),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 900;

    if (isMobile) {
      return _buildMobileLayout();
    }

    return BasePage(
      title: 'PDV - Ponto de Venda',
      currentIndex: 1,
      body: Row(
        children: [
          Expanded(
            flex: 3,
            child: _buildProductColumn(),
          ),
          Container(
            width: 350,
            decoration: BoxDecoration(
              color: AppColors.card,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: _buildCartColumn(),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout() {
    return BasePage(
      title: 'PDV',
      currentIndex: 1,
      body: Column(
        children: [
          _buildSearchBar(),
          _buildCategoryFilter(),
          Expanded(
            child: _filteredProdutos.isEmpty
                ? const Center(child: Text('Nenhum produto encontrado'))
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: _filteredProdutos.length,
                    itemBuilder: (context, index) {
                      final produto = _filteredProdutos[index];
                      return _ProductCard(
                        produto: produto,
                        onTap: () => _addToCart(produto),
                      );
                    },
                  ),
          ),
          _buildMobileCartButton(),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: TextField(
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: 'Buscar produtos...',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: AppColors.card,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppDimens.borderRadius),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _categorias.length,
        itemBuilder: (context, index) {
          final cat = _categorias[index];
          final isSelected = _selectedCategory == cat;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(cat),
              selected: isSelected,
              onSelected: (_) => setState(() => _selectedCategory = cat),
              selectedColor: AppColors.primary.withValues(alpha: 0.2),
              checkmarkColor: AppColors.primary,
              labelStyle: TextStyle(
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMobileCartButton() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$_itemCount itens',
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                  Text(
                    'R\$ ${_total.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: _cart.isEmpty ? null : () => _showMobileCartSheet(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              ),
              child: const Text('Ver Carrinho'),
            ),
          ],
        ),
      ),
    );
  }

  void _showMobileCartSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) => Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Carrinho',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '$_itemCount itens',
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _cart.isEmpty
                  ? const Center(child: Text('Carrinho vazio'))
                  : ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.all(8),
                      itemCount: _cart.length,
                      itemBuilder: (context, index) {
                        final item = _cart[index];
                        return _CartItem(
                          item: item,
                          onIncrement: () => _updateQuantity(item['id'], 1),
                          onDecrement: () => _updateQuantity(item['id'], -1),
                          onRemove: () => _removeFromCart(item['id']),
                        );
                      },
                    ),
            ),
            _buildPaymentSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildProductColumn() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            onChanged: (value) => setState(() => _searchQuery = value),
            decoration: InputDecoration(
              hintText: 'Buscar produtos...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: AppColors.card,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimens.borderRadius),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _categorias.map((cat) {
                final isSelected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(cat),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                    selectedColor: AppColors.primary.withValues(alpha: 0.2),
                    checkmarkColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textSecondary,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.75,
            ),
            itemCount: _filteredProdutos.length,
            itemBuilder: (context, index) {
              final produto = _filteredProdutos[index];
              return _ProductCard(
                produto: produto,
                onTap: () => _addToCart(produto),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCartColumn() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primaryGradientStart,
                AppColors.primaryGradientEnd
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Carrinho',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$_itemCount itens',
                  style: const TextStyle(
                    color: AppColors.primaryGradientEnd,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: _cart.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shopping_cart_outlined,
                          size: 64, color: AppColors.textSecondary),
                      SizedBox(height: 16),
                      Text('Carrinho vazio',
                          style: TextStyle(color: AppColors.textSecondary)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: _cart.length,
                  itemBuilder: (context, index) {
                    final item = _cart[index];
                    return _CartItem(
                      item: item,
                      onIncrement: () => _updateQuantity(item['id'], 1),
                      onDecrement: () => _updateQuantity(item['id'], -1),
                      onRemove: () => _removeFromCart(item['id']),
                    );
                  },
                ),
        ),
        _buildPaymentSection(),
      ],
    );
  }

  Widget _buildPaymentSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Subtotal:', style: TextStyle(fontSize: 16)),
              Text('R\$ ${_total.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 16)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Desconto:', style: TextStyle(fontSize: 16)),
              Text('R\$ 0,00',
                  style:
                      const TextStyle(fontSize: 16, color: AppColors.success)),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('TOTAL:',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text(
                'R\$ ${_total.toStringAsFixed(2)}',
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryGradientEnd),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Forma de Pagamento',
            style: TextStyle(
                fontWeight: FontWeight.w500, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 8),
          Row(
            children: _paymentMethods.map((method) {
              final isSelected = _selectedPayment == method['nome'];
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: InkWell(
                    onTap: () =>
                        setState(() => _selectedPayment = method['nome']),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary.withValues(alpha: 0.1)
                            : AppColors.background,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : Colors.transparent,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(method['icone'],
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.textSecondary,
                              size: 20),
                          const SizedBox(height: 4),
                          Text(
                            method['nome'],
                            style: TextStyle(
                                fontSize: 10,
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _clearCart,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Limpar'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: _cart.isEmpty ? null : _finalizeSale,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.success,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('FINALIZAR VENDA'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> produto;
  final VoidCallback onTap;

  const _ProductCard({required this.produto, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(AppDimens.borderRadius),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimens.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(produto['imagem'], style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 4),
              Text(
                produto['nome'],
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                'R\$ ${produto['preco'].toStringAsFixed(2)}',
                style: const TextStyle(
                  color: AppColors.primaryGradientEnd,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primaryGradientEnd.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add,
                        size: 12, color: AppColors.primaryGradientEnd),
                    SizedBox(width: 2),
                    Text('Add',
                        style: TextStyle(
                            fontSize: 10, color: AppColors.primaryGradientEnd)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartItem extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  const _CartItem({
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Text(item['imagem'], style: const TextStyle(fontSize: 24)),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['nome'],
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    'R\$ ${item['preco'].toStringAsFixed(2)}',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove, size: 18),
                  onPressed: onDecrement,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text('${item['quantidade']}',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                IconButton(
                  icon: const Icon(Icons.add, size: 18),
                  onPressed: onIncrement,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline,
                  size: 20, color: AppColors.error),
              onPressed: onRemove,
            ),
          ],
        ),
      ),
    );
  }
}
