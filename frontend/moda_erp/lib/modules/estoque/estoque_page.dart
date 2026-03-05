import 'package:flutter/material.dart';
import 'package:moda_erp/core/components/components.dart';
import 'package:moda_erp/core/layout/base_page.dart';

class EstoquePage extends StatefulWidget {
  const EstoquePage({super.key});

  @override
  State<EstoquePage> createState() => _EstoquePageState();
}

class _EstoquePageState extends State<EstoquePage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _categoriaSelecionada = 'Todas';

  final List<Map<String, dynamic>> _produtos = [
    {
      'id': '1',
      'nome': 'Camiseta Básica Branca',
      'preco': 49.90,
      'categoria': 'Camisetas',
      'quantidade': 45,
      'tamanho': 'P,M,G,GG',
      'cor': 'Branco'
    },
    {
      'id': '2',
      'nome': 'Camiseta Básica Preta',
      'preco': 49.90,
      'categoria': 'Camisetas',
      'quantidade': 38,
      'tamanho': 'P,M,G,GG',
      'cor': 'Preto'
    },
    {
      'id': '3',
      'nome': 'Calça Jeans Slim',
      'preco': 129.90,
      'categoria': 'Calças',
      'quantidade': 22,
      'tamanho': '38 ao 46',
      'cor': 'Azul'
    },
    {
      'id': '4',
      'nome': 'Calça Moletom',
      'preco': 89.90,
      'categoria': 'Calças',
      'quantidade': 15,
      'tamanho': 'P ao GG',
      'cor': 'Cinza'
    },
    {
      'id': '5',
      'nome': 'Jaqueta de Couro',
      'preco': 299.90,
      'categoria': 'Jaquetas',
      'quantidade': 8,
      'tamanho': 'P ao GG',
      'cor': 'Preto'
    },
    {
      'id': '6',
      'nome': 'Vestido Floral',
      'preco': 89.90,
      'categoria': 'Vestidos',
      'quantidade': 12,
      'tamanho': 'P,M,G',
      'cor': 'Floral'
    },
    {
      'id': '7',
      'nome': 'Tênis Esportivo',
      'preco': 199.90,
      'categoria': 'Calçados',
      'quantidade': 18,
      'tamanho': '35 ao 42',
      'cor': 'Branco/Preto'
    },
    {
      'id': '8',
      'nome': 'Bermuda Casual',
      'preco': 59.90,
      'categoria': 'Bermudas',
      'quantidade': 30,
      'tamanho': '38 ao 46',
      'cor': 'Bege'
    },
    {
      'id': '9',
      'nome': 'Saia Plissada',
      'preco': 79.90,
      'categoria': 'Saias',
      'quantidade': 10,
      'tamanho': 'P,M,G',
      'cor': 'Preto'
    },
    {
      'id': '10',
      'nome': 'Blazer Feminino',
      'preco': 189.90,
      'categoria': 'Blazers',
      'quantidade': 6,
      'tamanho': 'P,M,G',
      'cor': 'Preto'
    },
  ];

  final List<String> _categorias = [
    'Todas',
    'Camisetas',
    'Calças',
    'Jaquetas',
    'Vestidos',
    'Calçados',
    'Bermudas',
    'Saias',
    'Blazers'
  ];

  List<Map<String, dynamic>> get _filteredProdutos {
    var produtos = _produtos;

    if (_categoriaSelecionada != 'Todas') {
      produtos = produtos
          .where((p) => p['categoria'] == _categoriaSelecionada)
          .toList();
    }

    if (_searchQuery.isEmpty) return produtos;
    return produtos.where((produto) {
      final nome = produto['nome'].toString().toLowerCase();
      final categoria = produto['categoria'].toString().toLowerCase();
      final search = _searchQuery.toLowerCase();
      return nome.contains(search) || categoria.contains(search);
    }).toList();
  }

  int get _totalProdutos => _produtos.length;
  int get _totalItens =>
      _produtos.fold(0, (sum, p) => sum + (p['quantidade'] as int));
  int get _estoqueBaixo => _produtos.where((p) => p['quantidade'] < 10).length;

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Estoque',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: MetricCard(
                    title: 'Total Produtos',
                    value: '$_totalProdutos',
                    icon: Icons.inventory_2,
                    color: const Color(0xFF6C63FF),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: MetricCard(
                    title: 'Total Itens',
                    value: '$_totalItens',
                    icon: Icons.layers,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: MetricCard(
                    title: 'Estoque Baixo',
                    value: '$_estoqueBaixo',
                    icon: Icons.warning,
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
                    value: _categoriaSelecionada,
                    decoration: InputDecoration(
                      labelText: 'Categoria',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    items: _categorias
                        .map((cat) => DropdownMenuItem(
                              value: cat,
                              child: Text(cat),
                            ))
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _categoriaSelecionada = value!),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: () => _showAddProductDialog(),
                  icon: const Icon(Icons.add),
                  label: const Text('Novo'),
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
              child: _buildProductList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductList() {
    final produtos = _filteredProdutos;

    if (produtos.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inventory_2_outlined,
                size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              'Nenhum produto encontrado',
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
        itemCount: produtos.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final produto = produtos[index];
          final quantidade = produto['quantidade'] as int;

          return ListTile(
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF6C63FF).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.checkroom, color: Color(0xFF6C63FF)),
            ),
            title: Text(produto['nome'],
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(
                '${produto['categoria']} - ${produto['tamanho']} - ${produto['cor']}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: quantidade < 10
                        ? Colors.red.withValues(alpha: 0.1)
                        : Colors.green.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$quantidade',
                    style: TextStyle(
                      color: quantidade < 10 ? Colors.red : Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: () => _showEditProductDialog(produto),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, size: 20, color: Colors.red),
                  onPressed: () => _showDeleteProductDialog(produto),
                ),
              ],
            ),
            onTap: () => _showProductDetails(produto),
          );
        },
      ),
    );
  }

  void _showProductDetails(Map<String, dynamic> produto) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(produto['nome']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detailRow(Icons.category, produto['categoria']),
            _detailRow(Icons.attach_money,
                'R\$ ${produto['preco'].toStringAsFixed(2)}'),
            _detailRow(Icons.straighten, produto['tamanho']),
            _detailRow(Icons.palette, produto['cor']),
            _detailRow(Icons.inventory, '${produto['quantidade']} unidades'),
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

  void _showAddProductDialog() {
    final nomeController = TextEditingController();
    final precoController = TextEditingController();
    final quantidadeController = TextEditingController();
    final tamanhoController = TextEditingController();
    final corController = TextEditingController();
    String categoriaSel = 'Camisetas';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Novo Produto'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomTextField(
                    label: 'Nome do Produto',
                    prefixIcon: Icons.shopping_bag,
                    controller: nomeController),
                const SizedBox(height: 12),
                CustomTextField(
                    label: 'Preço',
                    prefixIcon: Icons.attach_money,
                    controller: precoController,
                    keyboardType: TextInputType.number),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: categoriaSel,
                  decoration: InputDecoration(
                    labelText: 'Categoria',
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none),
                  ),
                  items: _categorias
                      .where((c) => c != 'Todas')
                      .map((cat) =>
                          DropdownMenuItem(value: cat, child: Text(cat)))
                      .toList(),
                  onChanged: (value) =>
                      setDialogState(() => categoriaSel = value!),
                ),
                const SizedBox(height: 12),
                CustomTextField(
                    label: 'Quantidade',
                    prefixIcon: Icons.inventory,
                    controller: quantidadeController,
                    keyboardType: TextInputType.number),
                const SizedBox(height: 12),
                CustomTextField(
                    label: 'Tamanhos',
                    prefixIcon: Icons.straighten,
                    controller: tamanhoController),
                const SizedBox(height: 12),
                CustomTextField(
                    label: 'Cor',
                    prefixIcon: Icons.palette,
                    controller: corController),
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancelar')),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF)),
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditProductDialog(Map<String, dynamic> produto) {
    final nomeController = TextEditingController(text: produto['nome']);
    final precoController =
        TextEditingController(text: produto['preco'].toString());
    final quantidadeController =
        TextEditingController(text: produto['quantidade'].toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Editar Produto'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                  label: 'Nome',
                  prefixIcon: Icons.shopping_bag,
                  controller: nomeController),
              const SizedBox(height: 12),
              CustomTextField(
                  label: 'Preço',
                  prefixIcon: Icons.attach_money,
                  controller: precoController,
                  keyboardType: TextInputType.number),
              const SizedBox(height: 12),
              CustomTextField(
                  label: 'Quantidade',
                  prefixIcon: Icons.inventory,
                  controller: quantidadeController,
                  keyboardType: TextInputType.number),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar')),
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

  void _showDeleteProductDialog(Map<String, dynamic> produto) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir Produto'),
        content: Text('Tem certeza que deseja excluir ${produto['nome']}?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar')),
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
