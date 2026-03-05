import 'package:flutter/material.dart';
import 'package:moda_erp/core/layout/base_page.dart';
import 'package:moda_erp/core/theme/app_colors.dart';
import 'package:moda_erp/modules/auth/auth_service.dart';

class ConfiguracoesPage extends StatefulWidget {
  const ConfiguracoesPage({super.key});

  @override
  State<ConfiguracoesPage> createState() => _ConfiguracoesPageState();
}

class _ConfiguracoesPageState extends State<ConfiguracoesPage> {
  final _formKey = GlobalKey<FormState>();
  final _authService = AuthService();
  final _nomeLojaController = TextEditingController(text: 'ModaErp');
  final _cnpjController = TextEditingController(text: '12.345.678/0001-90');
  final _telefoneController = TextEditingController(text: '(11) 99999-9999');
  final _enderecoController =
      TextEditingController(text: 'Rua das Roupas, 123');
  bool _notificacoes = true;
  bool _temaEscuro = false;

  @override
  void dispose() {
    _nomeLojaController.dispose();
    _cnpjController.dispose();
    _telefoneController.dispose();
    _enderecoController.dispose();
    super.dispose();
  }

  void _salvarConfiguracoes() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Configurações salvas com sucesso!'),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Configurações',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDadosLoja(),
            const SizedBox(height: 24),
            _buildPreferencias(),
            const SizedBox(height: 24),
            _buildSobre(),
            const SizedBox(height: 24),
            _buildBotoes(),
          ],
        ),
      ),
    );
  }

  Widget _buildDadosLoja() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.store, color: AppColors.primary),
                  SizedBox(width: 8),
                  Text('Dados da Loja',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nomeLojaController,
                decoration: const InputDecoration(
                  labelText: 'Nome da Loja',
                  prefixIcon: Icon(Icons.business),
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? 'Nome obrigatório' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cnpjController,
                decoration: const InputDecoration(
                  labelText: 'CNPJ',
                  prefixIcon: Icon(Icons.badge),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _telefoneController,
                decoration: const InputDecoration(
                  labelText: 'Telefone',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _enderecoController,
                decoration: const InputDecoration(
                  labelText: 'Endereço',
                  prefixIcon: Icon(Icons.location_on),
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPreferencias() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.settings, color: AppColors.primary),
                SizedBox(width: 8),
                Text('Preferências',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Notificações'),
              subtitle: const Text('Receber alertas de vendas e estoque'),
              value: _notificacoes,
              onChanged: (v) => setState(() => _notificacoes = v),
              activeColor: AppColors.primary,
            ),
            const Divider(),
            SwitchListTile(
              title: const Text('Tema Escuro'),
              subtitle: const Text('Modo escuro para o sistema'),
              value: _temaEscuro,
              onChanged: (v) => setState(() => _temaEscuro = v),
              activeColor: AppColors.primary,
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.attach_money, color: AppColors.success),
              title: const Text('Limite Padrão de Crédito'),
              subtitle: const Text('R\$ 1.000,00'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Em breve!')),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.percent, color: Colors.orange),
              title: const Text('Taxa de Juros do Crediário'),
              subtitle: const Text('5% ao mês'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Em breve!')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSobre() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.info, color: AppColors.primary),
                SizedBox(width: 8),
                Text('Sobre',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 16),
            const ListTile(
              leading: Icon(Icons.apps),
              title: Text('ModaErp'),
              subtitle: Text('Versão 1.0.0'),
            ),
            const Divider(),
            const ListTile(
              leading: Icon(Icons.code),
              title: Text('Desenvolvido com'),
              subtitle: Text('.NET 8 + Flutter'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.backup),
              title: const Text('Backup do Banco de Dados'),
              trailing: const Icon(Icons.download),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Backup realizado com sucesso!'),
                    backgroundColor: AppColors.success,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBotoes() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Sair'),
                  content: const Text('Deseja realmente sair do sistema?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Cancelar'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                        _authService.logout();
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.error),
                      child: const Text('Sair'),
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Sair'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.all(16),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: ElevatedButton.icon(
            onPressed: _salvarConfiguracoes,
            icon: const Icon(Icons.save),
            label: const Text('Salvar Configurações'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.all(16),
            ),
          ),
        ),
      ],
    );
  }
}
