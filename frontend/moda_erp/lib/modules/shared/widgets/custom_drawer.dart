import 'package:flutter/material.dart';
import 'package:moda_erp/core/routes/app_routes.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      color: const Color(0xFF6C63FF),
      child: Column(
        children: [
          const SizedBox(height: 40),
          const Icon(Icons.store, color: Colors.white, size: 40),
          const SizedBox(height: 30),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title:
                const Text('Dashboard', style: TextStyle(color: Colors.white)),
            onTap: () =>
                Navigator.pushReplacementNamed(context, AppRoutes.dashboard),
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title:
                const Text('Clientes', style: TextStyle(color: Colors.white)),
            onTap: () =>
                Navigator.pushReplacementNamed(context, AppRoutes.clientes),
          ),
          ListTile(
            leading: const Icon(Icons.inventory),
            title: const Text('Estoque', style: TextStyle(color: Colors.white)),
            onTap: () =>
                Navigator.pushReplacementNamed(context, AppRoutes.estoque),
          ),
          ListTile(
            leading: const Icon(Icons.point_of_sale),
            title: const Text('PDV', style: TextStyle(color: Colors.white)),
            onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.pdv),
          ),
          ListTile(
            leading: const Icon(Icons.credit_score),
            title:
                const Text('Crediário', style: TextStyle(color: Colors.white)),
            onTap: () =>
                Navigator.pushReplacementNamed(context, AppRoutes.crediario),
          ),
          const Spacer(),
          const Divider(color: Colors.white70),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Configurações',
                style: TextStyle(color: Colors.white)),
            onTap: () => Navigator.pushReplacementNamed(
                context, AppRoutes.configuracoes),
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sair', style: TextStyle(color: Colors.white)),
            onTap: () =>
                Navigator.pushReplacementNamed(context, AppRoutes.login),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
