import 'package:flutter/material.dart';
import '../models/transaction.dart';
import 'add_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Transaction> _items = [];
  String _type = 'All';
  String _category = 'All';

  double _total(bool income) => _items
      .where((t) => t.isIncome == income)
      .fold(0, (sum, t) => sum + t.amount);

  String _money(double v) => '${v < 0 ? '-' : ''}₦${v.abs().toStringAsFixed(2)}';

  Future<void> _add() async {
    final t = await Navigator.push<Transaction>(
        context, MaterialPageRoute(builder: (_) => const AddScreen()));
    if (t != null) setState(() => _items.insert(0, t));
  }

  void _delete(Transaction t) {
    final index = _items.indexOf(t);
    setState(() => _items.removeAt(index));
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(SnackBar(
      content: Text('Deleted ${t.title}'),
      persist: false,
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () => setState(
            () => _items.insert(index.clamp(0, _items.length), t)),
      ),
    ));
  }

  Widget _filter(String label, String value, List<String> options,
          ValueChanged<String> onChanged) =>
      Expanded(
        child: DropdownButtonFormField<String>(
          initialValue: value,
          decoration: InputDecoration(labelText: label),
          items: [
            for (final o in options) DropdownMenuItem(value: o, child: Text(o))
          ],
          onChanged: (v) => setState(() => onChanged(v!)),
        ),
      );

  Widget _summary(String label, double value) => ListTile(
      dense: true, title: Text(label), trailing: Text(_money(value)));

  @override
  Widget build(BuildContext context) {
    final shown = _items.where((t) {
      final typeOk = _type == 'All' || (t.isIncome == (_type == 'Income'));
      return typeOk && (_category == 'All' || t.category == _category);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Holiday budget')),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: _add,
          icon: const Icon(Icons.add),
          label: const Text('Add transaction')),
      // One scroll view, so landscape screens do not overflow.
      body: ListView.builder(
        padding: const EdgeInsets.only(bottom: 88),
        itemCount: shown.length + 1,
        itemBuilder: (context, i) {
          if (i == 0) {
            return Padding(
              padding: const EdgeInsets.all(12),
              child: Column(children: [
                Card(
                  child: Column(children: [
                    _summary('Income', _total(true)),
                    _summary('Expenses', _total(false)),
                    _summary('Balance', _total(true) - _total(false)),
                  ]),
                ),
                Row(children: [
                  _filter('Type', _type, ['All', 'Income', 'Expense'],
                      (v) => _type = v),
                  const SizedBox(width: 12),
                  _filter('Category', _category, ['All', ...categories],
                      (v) => _category = v),
                ]),
                if (shown.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(32),
                    child: Text('No transactions to show. Add one, or change the filters.',
                        textAlign: TextAlign.center),
                  ),
              ]),
            );
          }
          final t = shown[i - 1];
          return Dismissible(
            key: ValueKey(t.id),
            background: Container(color: Colors.red.shade700),
            onDismissed: (_) => _delete(t),
            child: ListTile(
              leading: Icon(t.isIncome ? Icons.south_west : Icons.north_east),
              title: Text(t.title),
              subtitle: Text(
                  '${t.category}, ${MaterialLocalizations.of(context).formatMediumDate(t.date)}'),
              trailing: Text('${t.isIncome ? '+' : '-'}${_money(t.amount)}'),
            ),
          );
        },
      ),
    );
  }
}
