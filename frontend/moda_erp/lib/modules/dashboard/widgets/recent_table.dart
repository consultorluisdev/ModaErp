import 'package:flutter/material.dart';
import '../../../core/constants.dart';

class RecentTable extends StatelessWidget {
  const RecentTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DataTable(
        columns: const [
          DataColumn(label: Text('ID')),
          DataColumn(label: Text('Cliente')),
          DataColumn(label: Text('Valor')),
          DataColumn(label: Text('Data')),
        ],
        rows: const [
          DataRow(cells: [
            DataCell(Text('1')),
            DataCell(Text('João')),
            DataCell(Text('R\$ 120')),
            DataCell(Text('27/01'))
          ]),
          DataRow(cells: [
            DataCell(Text('2')),
            DataCell(Text('Maria')),
            DataCell(Text('R\$ 250')),
            DataCell(Text('27/01'))
          ]),
        ],
      ),
    );
  }
}
