import 'package:flutter/material.dart';
import 'package:moda_erp/core/layout/base_page.dart';

class ClientesPages extends StatelessWidget {
  const ClientesPages({super.key});

  @override
  Widget build(BuildContext context) {
    return BasePage(
      title: 'Clientes',
      body: ClientesContent(),
    );
  }
}

// conteudo dos clientes
class ClientesContent extends StatelessWidget {
  const ClientesContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: const [
              _MetricCard("Clientes Ativos", '320'),
              SizedBox(width: 20),
              _MetricCard("Novos Clientes", '45'),
              SizedBox(width: 20),
              _MetricCard("Clientes Inativos", '15'),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListView(
                children: const [
                  ListTile(
                    leading: CircleAvatar(child: Icon(Icons.person)),
                    title: Text('João Silva'),
                    subtitle: Text('joao.silva@email.com'),
                    trailing: Icon(Icons.edit),
                  ),
                  ListTile(
                    leading: CircleAvatar(child: Icon(Icons.person)),
                    title: Text('Maria Oliveira'),
                    subtitle: Text('maria.oliveira@email.com'),
                    trailing: Icon(Icons.edit),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// cards metricas
class _MetricCard extends StatelessWidget {
  final String title;
  final String value;

  const _MetricCard(this.title, this.value);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 8),
            Text(value,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
