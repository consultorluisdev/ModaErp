import 'package:flutter/material.dart';
import '../../modules/shared/widgets/custom_drawer.dart';

class BaseScaffold extends StatelessWidget {
  final String title;
  final Widget body;

  const BaseScaffold({
    super.key,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    if (isDesktop) {
      // Layout Desktop (sidebar fixa)
      return Scaffold(
        body: Row(
          children: [
            const SizedBox(
              width: 250,
              child: CustomDrawer(),
            ),
            Expanded(
              child: _buildContent(context),
            ),
          ],
        ),
      );
    } else {
      // Layout Mobile (drawer hambúrguer)
      return Scaffold(
        appBar: AppBar(
          title: Text(title),
        ),
        drawer: const CustomDrawer(),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: body,
        ),
      );
    }
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: body,
          ),
        ),
      ],
    );
  }
}
