// lib/screens/trips/create_new_trip_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/trip_model.dart';
import '../../providers/trip_provider.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class CreateNewTripScreen extends StatefulWidget {
  const CreateNewTripScreen({super.key});
  @override
  State<CreateNewTripScreen> createState() => _CreateNewTripScreenState();
}

class _CreateNewTripScreenState extends State<CreateNewTripScreen> {
  final _cityCtrl = TextEditingController();
  final _feeCtrl  = TextEditingController();
  DateTime?    _date;
  String _timeFrom = '', _timeTo = '';
  int _numTravelers = 1;
  List<String> _attractions = [];
  List<String> _languages   = ['Korean', 'English'];

  @override
  void dispose() { _cityCtrl.dispose(); _feeCtrl.dispose(); super.dispose(); }

  Future<void> _handleCreate() async {
    if (_cityCtrl.text.trim().isEmpty || _date == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Điền thành phố và ngày đi!'), backgroundColor: Colors.red));
      return;
    }
    final auth = context.read<AuthProvider>();
    if (auth.user == null) return;

    final trip = TripModel(
      id: '', travelerId: auth.user!.id, city: _cityCtrl.text.trim(),
      date: _date!, timeFrom: _timeFrom, timeTo: _timeTo,
      numTravelers: _numTravelers, fee: double.tryParse(_feeCtrl.text) ?? 0,
      languages: _languages, attractions: _attractions,
      status: TripModel.statusPending, createdAt: DateTime.now(),
    );

    final success = await context.read<TripProvider>().createTrip(trip);
    if (!mounted) return;
    if (success) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tạo trip thành công! 🎉'), backgroundColor: AppColors.primary));
    }
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(context: context, initialDate: DateTime.now(),
      firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
    if (d != null) setState(() => _date = d);
  }

  Future<void> _pickTime({required bool isFrom}) async {
    final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (t != null && mounted) setState(() => isFrom ? _timeFrom = t.format(context) : _timeTo = t.format(context));
  }

  Future<void> _addAttraction() async {
    final ctrl   = TextEditingController();
    final result = await showDialog<String>(context: context, builder: (_) => AlertDialog(
      title: const Text('Add Attraction'),
      content: TextField(controller: ctrl, decoration: const InputDecoration(hintText: 'e.g. Dragon Bridge')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        TextButton(onPressed: () => Navigator.pop(context, ctrl.text), child: const Text('Add', style: TextStyle(color: AppColors.primary))),
      ],
    ));
    if (result != null && result.trim().isNotEmpty) setState(() => _attractions.add(result.trim()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: Column(children: [
        Padding(padding: const EdgeInsets.fromLTRB(16,16,16,0), child: Row(children: [
          GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.close, size: 22)),
          const Expanded(child: Center(child: Text('Create New Trip', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)))),
          const SizedBox(width: 22),
        ])),
        const Divider(height: 24),
        Expanded(child: SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _label('Where you want to explore'),
          TextField(controller: _cityCtrl, decoration: const InputDecoration(hintText: 'Danang, Vietnam', prefixIcon: Icon(Icons.location_on_outlined, size: 18))),
          const SizedBox(height: 16),
          _label('Date'),
          GestureDetector(onTap: _pickDate, child: Container(height: 44, padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(border: Border.all(color: AppColors.divider), borderRadius: BorderRadius.circular(8)),
            child: Row(children: [
              const Icon(Icons.calendar_today_outlined, size: 16, color: AppColors.textGrey), const SizedBox(width: 8),
              Text(_date == null ? 'mm/dd/yy' : '${_date!.month}/${_date!.day}/${_date!.year}',
                style: TextStyle(color: _date == null ? AppColors.textLight : AppColors.textDark)),
            ]))),
          const SizedBox(height: 16),
          _label('Time'),
          Row(children: [
            Expanded(child: GestureDetector(onTap: () => _pickTime(isFrom: true), child: _timeField(_timeFrom.isEmpty ? 'From' : _timeFrom))),
            const SizedBox(width: 12),
            Expanded(child: GestureDetector(onTap: () => _pickTime(isFrom: false), child: _timeField(_timeTo.isEmpty ? 'To' : _timeTo))),
          ]),
          const SizedBox(height: 16),
          _label('Number of travelers'),
          const SizedBox(height: 8),
          Row(children: [
            _counterBtn(Icons.keyboard_arrow_down, () { if (_numTravelers > 1) setState(() => _numTravelers--); }),
            const SizedBox(width: 20),
            Text('$_numTravelers', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(width: 20),
            _counterBtn(Icons.keyboard_arrow_up, () => setState(() => _numTravelers++)),
          ]),
          const SizedBox(height: 16),
          _label('Fee (\$/hour)'),
          TextField(controller: _feeCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: '10', prefixIcon: Icon(Icons.attach_money, size: 18))),
          const SizedBox(height: 16),
          _label('Attractions'),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            GestureDetector(onTap: _addAttraction, child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(border: Border.all(color: AppColors.divider), borderRadius: BorderRadius.circular(8)),
              child: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.add, color: AppColors.primary, size: 16), SizedBox(width: 4), Text('Add New', style: TextStyle(color: AppColors.primary, fontSize: 13))]))),
            ..._attractions.map((a) => Chip(label: Text(a, style: const TextStyle(fontSize: 12)),
              deleteIcon: const Icon(Icons.close, size: 14), onDeleted: () => setState(() => _attractions.remove(a)),
              backgroundColor: AppColors.tealLight)),
          ]),
          const SizedBox(height: 32),
          Consumer<TripProvider>(builder: (_, prov, __) => prov.isLoading
            ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
            : PrimaryButton(text: 'DONE', onTap: _handleCreate)),
          const SizedBox(height: 20),
        ]))),
      ])),
    );
  }

  Widget _label(String t) => Padding(padding: const EdgeInsets.only(bottom: 6), child: Text(t, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)));
  Widget _timeField(String hint) => Container(height: 44, padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(border: Border.all(color: AppColors.divider), borderRadius: BorderRadius.circular(8)),
    child: Row(children: [const Icon(Icons.access_time, size: 15, color: AppColors.textGrey), const SizedBox(width: 8),
      Text(hint, style: const TextStyle(color: AppColors.textGrey, fontSize: 13))]));
  Widget _counterBtn(IconData icon, VoidCallback onTap) => GestureDetector(onTap: onTap,
    child: Container(width: 30, height: 30, decoration: BoxDecoration(border: Border.all(color: AppColors.divider), borderRadius: BorderRadius.circular(4)),
      child: Icon(icon, size: 20)));
}
