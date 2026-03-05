import 'package:flutter/material.dart';
import 'package:moda_erp/modules/auth/login_page.dart';
import 'package:moda_erp/modules/auth/register_page.dart';
import 'package:moda_erp/modules/pdv/pdv_page.dart';
import 'package:moda_erp/modules/crediario/crediario_page.dart';
import 'package:moda_erp/modules/clientes/clientes_page.dart';
import 'package:moda_erp/modules/estoque/estoque_page.dart';
import 'package:moda_erp/modules/produtos/produtos_page.dart';
import 'package:moda_erp/modules/relatorios/relatorios_page.dart';
import 'package:moda_erp/modules/configuracoes/configuracoes_page.dart';
import 'package:moda_erp/core/routes/app_routes.dart';
import 'package:moda_erp/modules/dashboard/dashboard_page.dart';
import 'package:moda_erp/core/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Moda ERP',
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login: (context) => const LoginPage(),
        AppRoutes.register: (context) => const RegisterPage(),
        AppRoutes.dashboard: (context) => const DashboardPage(),
        AppRoutes.pdv: (context) => const PdvPage(),
        AppRoutes.crediario: (context) => const CrediarioPage(),
        AppRoutes.clientes: (context) => const ClientesPage(),
        AppRoutes.estoque: (context) => const EstoquePage(),
        AppRoutes.produtos: (context) => const ProdutosPage(),
        AppRoutes.relatorios: (context) => const RelatoriosPage(),
        AppRoutes.configuracoes: (context) => const ConfiguracoesPage(),
      },
      onGenerateRoute: (settings) {
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) {
            final routeName = settings.name;
            Widget page = const LoginPage();

            if (routeName == AppRoutes.login)
              page = const LoginPage();
            else if (routeName == AppRoutes.register)
              page = const RegisterPage();
            else if (routeName == AppRoutes.dashboard)
              page = const DashboardPage();
            else if (routeName == AppRoutes.pdv)
              page = const PdvPage();
            else if (routeName == AppRoutes.crediario)
              page = const CrediarioPage();
            else if (routeName == AppRoutes.clientes)
              page = const ClientesPage();
            else if (routeName == AppRoutes.estoque)
              page = const EstoquePage();
            else if (routeName == AppRoutes.produtos)
              page = const ProdutosPage();
            else if (routeName == AppRoutes.relatorios)
              page = const RelatoriosPage();
            else if (routeName == AppRoutes.configuracoes)
              page = const ConfiguracoesPage();

            return page;
          },
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.05, 0),
                  end: Offset.zero,
                ).animate(CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOut,
                )),
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        );
      },
    );
  }
}
