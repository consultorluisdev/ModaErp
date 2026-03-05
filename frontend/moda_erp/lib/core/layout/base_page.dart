import 'package:flutter/material.dart';
import 'package:moda_erp/core/theme/app_colors.dart';
import 'package:moda_erp/core/routes/app_routes.dart';

class BasePage extends StatefulWidget {
  final String title;
  final Widget body;
  final int currentIndex;

  const BasePage({
    super.key,
    required this.title,
    required this.body,
    this.currentIndex = 0,
  });

  @override
  State<BasePage> createState() => _BasePageState();
}

class _BasePageState extends State<BasePage> {
  bool _isDark = false;

  void _toggleTheme() {
    setState(() {
      _isDark = !_isDark;
    });
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => const LogoutDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 900;

    return Theme(
      data: _isDark ? _darkTheme : _lightTheme,
      child: Scaffold(
        backgroundColor: AppColors.background,
        drawer: isMobile ? const SideBar() : null,
        body: Row(
          children: [
            if (!isMobile)
              SizedBox(
                width: AppDimens.sidebarWidth,
                child: SideBar(onLogout: _showLogoutDialog),
              ),
            Expanded(
              child: Column(
                children: [
                  TopBar(
                    title: widget.title,
                    isDark: _isDark,
                    onToggleTheme: _toggleTheme,
                    onLogout: _showLogoutDialog,
                  ),
                  Expanded(child: widget.body),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: isMobile
            ? BottomNavigationBar(
                currentIndex: widget.currentIndex,
                type: BottomNavigationBarType.fixed,
                selectedItemColor: AppColors.primary,
                unselectedItemColor: AppColors.textSecondary,
                onTap: (index) => _onMobileNavTap(context, index),
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.dashboard_rounded),
                    label: 'Dashboard',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.point_of_sale_rounded),
                    label: 'PDV',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.people_rounded),
                    label: 'Clientes',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.settings_rounded),
                    label: 'Mais',
                  ),
                ],
              )
            : null,
      ),
    );
  }

  void _onMobileNavTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
        break;
      case 1:
        Navigator.pushReplacementNamed(context, AppRoutes.pdv);
        break;
      case 2:
        Navigator.pushReplacementNamed(context, AppRoutes.clientes);
        break;
      case 3:
        Scaffold.of(context).openDrawer();
        break;
    }
  }

  ThemeData get _lightTheme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryGradientEnd,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: AppColors.background,
      );

  ThemeData get _darkTheme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryGradientEnd,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
      );
}

class SideBar extends StatelessWidget {
  final VoidCallback? onLogout;

  const SideBar({super.key, this.onLogout});

  @override
  Widget build(BuildContext context) {
    final currentRoute = ModalRoute.of(context)?.settings.name;

    return Container(
      width: AppDimens.sidebarWidth,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primaryGradientStart,
            AppColors.primaryGradientEnd,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.store, color: Colors.white, size: 40),
          ),
          const SizedBox(height: 12),
          const Text(
            'MODA ERP',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Gestão de Loja',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 30),
          _MenuItem(
            icon: Icons.dashboard_rounded,
            label: 'Dashboard',
            isActive: currentRoute == AppRoutes.dashboard,
            onTap: () => _navigate(context, AppRoutes.dashboard),
          ),
          _MenuItem(
            icon: Icons.people_rounded,
            label: 'Clientes',
            isActive: currentRoute == AppRoutes.clientes,
            onTap: () => _navigate(context, AppRoutes.clientes),
          ),
          _MenuItem(
            icon: Icons.inventory_2_rounded,
            label: 'Estoque',
            isActive: currentRoute == AppRoutes.estoque,
            onTap: () => _navigate(context, AppRoutes.estoque),
          ),
          _MenuItem(
            icon: Icons.point_of_sale_rounded,
            label: 'PDV',
            isActive: currentRoute == AppRoutes.pdv,
            onTap: () => _navigate(context, AppRoutes.pdv),
          ),
          _MenuItem(
            icon: Icons.credit_card_rounded,
            label: 'Crediário',
            isActive: currentRoute == AppRoutes.crediario,
            onTap: () => _navigate(context, AppRoutes.crediario),
          ),
          _MenuItem(
            icon: Icons.assessment_rounded,
            label: 'Relatórios',
            isActive: currentRoute == AppRoutes.relatorios,
            onTap: () => _navigate(context, AppRoutes.relatorios),
          ),
          const Spacer(),
          const Divider(color: Colors.white24),
          _MenuItem(
            icon: Icons.settings_rounded,
            label: 'Configurações',
            isActive: currentRoute == AppRoutes.configuracoes,
            onTap: () => _navigate(context, AppRoutes.configuracoes),
          ),
          _MenuItem(
            icon: Icons.logout_rounded,
            label: 'Sair',
            onTap: onLogout ?? () => _navigate(context, AppRoutes.login),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  void _navigate(BuildContext context, String route) {
    Navigator.pushReplacementNamed(context, route);
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isActive;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimens.paddingMedium,
        vertical: AppDimens.paddingSmall / 2,
      ),
      decoration: BoxDecoration(
        color:
            isActive ? Colors.white.withValues(alpha: 0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(AppDimens.borderRadius),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.white, size: 22),
        title: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.borderRadius),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimens.paddingMedium,
          vertical: 0,
        ),
      ),
    );
  }
}

class TopBar extends StatelessWidget {
  final String title;
  final bool isDark;
  final VoidCallback onToggleTheme;
  final VoidCallback onLogout;

  const TopBar({
    super.key,
    required this.title,
    required this.isDark,
    required this.onToggleTheme,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 900;

    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.paddingLarge),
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
      child: Row(
        children: [
          if (isMobile)
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: AppColors.textPrimary),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const Spacer(),
          if (!isMobile) ...[
            IconButton(
              icon: const Icon(Icons.notifications_outlined,
                  color: AppColors.textSecondary),
              onPressed: () {},
              tooltip: 'Notificações',
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                color: AppColors.textSecondary,
              ),
              onPressed: onToggleTheme,
              tooltip: isDark ? 'Modo Claro' : 'Modo Escuro',
            ),
            const SizedBox(width: 12),
            const CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.primary,
              child: Text(
                'A',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.borderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimens.paddingLarge),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.warning.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.logout,
                color: AppColors.warning,
                size: 32,
              ),
            ),
            const SizedBox(height: AppDimens.paddingLarge),
            const Text(
              'Deseja realmente sair?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Você será desconectado do sistema.',
              style: TextStyle(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppDimens.paddingLarge),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Não'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pushReplacementNamed(context, AppRoutes.login);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Sim, sair'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
