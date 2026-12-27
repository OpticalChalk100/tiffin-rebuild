import 'package:flutter/material.dart';
import '../domain/pricing_policy.dart';
import '../theme/tiffin_theme.dart';
import '../services/tiffin_service.dart';

class ProviderScreen extends StatefulWidget {
  const ProviderScreen({super.key});

  @override
  State<ProviderScreen> createState() => _ProviderScreenState();
}

class _ProviderScreenState extends State<ProviderScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TiffinBook — Kitchen', style: TextStyle(color: TiffinTheme.inkPrimary)),
        backgroundColor: TiffinTheme.bgSurface,
        elevation: 0,
        iconTheme: const IconThemeData(color: TiffinTheme.inkPrimary),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          ProviderDashboardTab(),
          ProviderLedgerTab(),
          ProviderSettingsTab(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: TiffinTheme.brand,
        unselectedItemColor: TiffinTheme.inkMuted,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt), label: 'Ledger'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

class ProviderDashboardTab extends StatefulWidget {
  const ProviderDashboardTab({super.key});

  @override
  State<ProviderDashboardTab> createState() => _ProviderDashboardTabState();
}

class _ProviderDashboardTabState extends State<ProviderDashboardTab> {
  final TiffinService _service = TiffinService();
  final String _today = DateTime.now().toIso8601String().substring(0, 10);

  void _toggleShift(String userId, Shift shift, int quantity, int price) {
    setState(() {
      _service.toggleShiftOrder(userId, _today, shift, quantity, price);
    });
  }

  bool _isOn(Shift shift) {
    return _service.orders.any(
      (o) => o.shift == shift && o.status == 'on',
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildProviderHeader(context),
        const SizedBox(height: 24),
        const Text('3 Daily Shifts', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: TiffinTheme.inkPrimary)),
        const SizedBox(height: 12),
        _buildShiftControl(context, Shift.morning, 'Morning', 'Lock: 00:00 AM', 'Price: ₹60 per tiffin', true),
        _buildShiftControl(context, Shift.noon, 'Noon', 'Lock: 09:30 AM', 'Price: ₹80 per tiffin', true),
        _buildShiftControl(context, Shift.night, 'Night', 'Lock: 04:00 PM', 'Price: ₹90 per tiffin', true),
      ],
    );
  }

  Widget _buildProviderHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: TiffinTheme.brandSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: TiffinTheme.brand.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: TiffinTheme.brand,
            child: Text('KM', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Kitchen Manager', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text('₹15,000', style: TextStyle(color: TiffinTheme.brand, fontSize: 18)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            color: TiffinTheme.inkMuted,
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildShiftControl(BuildContext context, Shift shift, String title, String lockTime, String price, bool isActive) {
    final isOn = _isOn(shift);
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: TiffinTheme.bgSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: TiffinTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: TiffinTheme.inkPrimary)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isActive ? TiffinTheme.brandSoft : TiffinTheme.bgSubtle,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  isOn ? 'Active' : 'Paused',
                  style: TextStyle(color: isOn ? TiffinTheme.brand : TiffinTheme.inkSecondary, fontSize: 11),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(lockTime, style: const TextStyle(color: TiffinTheme.inkSecondary, fontSize: 13)),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(price, style: const TextStyle(fontSize: 14, color: TiffinTheme.inkMuted)),
              ),
              IconButton(
                icon: Icon(isOn ? Icons.lock : Icons.lock_open, size: 20, color: TiffinTheme.warn),
                tooltip: isOn ? 'Pause shift' : 'Resume shift',
                onPressed: () => _toggleShift('kitchen_1', shift, 1, 60),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProviderLedgerTab extends StatefulWidget {
  const ProviderLedgerTab({super.key});

  @override
  State<ProviderLedgerTab> createState() => _ProviderLedgerTabState();
}

class _ProviderLedgerTabState extends State<ProviderLedgerTab> {
  final TiffinService _service = TiffinService();

  @override
  Widget build(BuildContext context) {
    final orders = _service.orders;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Provider Khata & Monthly Ledger', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: TiffinTheme.inkPrimary)),
        const SizedBox(height: 16),
        if (orders.isEmpty)
          const Center(
            child: Text('No orders yet. Manage shifts on the Dashboard tab.',
                style: TextStyle(color: TiffinTheme.inkSecondary)),
          )
        else
          ...orders.map((o) => ListTile(
                title: Text('${o.shift} shift — ${o.quantity} tiffin(s)'),
                subtitle: Text('${o.date} · ${o.status == 'on' ? 'Active' : 'Paused'}'),
                trailing: Text('₹${o.priceSnapshot * o.quantity}.00',
                    style: TextStyle(color: o.status == 'on' ? TiffinTheme.ok : TiffinTheme.warn, fontWeight: FontWeight.bold)),
              )),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: TiffinTheme.brandSoft,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: TiffinTheme.brand),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Current Monthly Balance', style: TextStyle(fontWeight: FontWeight.bold, color: TiffinTheme.inkPrimary)),
              Text('₹${_service.customerBalance.toDouble().toStringAsFixed(2)}',
                  style: const TextStyle(color: TiffinTheme.ok, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ],
    );
  }
}

class ProviderSettingsTab extends StatefulWidget {
  const ProviderSettingsTab({super.key});

  @override
  State<ProviderSettingsTab> createState() => _ProviderSettingsTabState();
}

class _ProviderSettingsTabState extends State<ProviderSettingsTab> {
  final TextEditingController _morningPrice = TextEditingController(text: '60.00');
  final TextEditingController _noonPrice = TextEditingController(text: '80.00');
  final TextEditingController _nightPrice = TextEditingController(text: '90.00');
  final TextEditingController _cutoff = TextEditingController(text: '00:00');

  @override
  void dispose() {
    _morningPrice.dispose();
    _noonPrice.dispose();
    _nightPrice.dispose();
    _cutoff.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildPriceSetting(context, Shift.morning, 'Morning Tiffin Price', _morningPrice),
        _buildPriceSetting(context, Shift.noon, 'Noon Tiffin Price', _noonPrice),
        _buildPriceSetting(context, Shift.night, 'Night Tiffin Price', _nightPrice),
        const SizedBox(height: 24),
        _buildCutoffSetting(context),
        _buildHolidaySetting(context),
      ],
    );
  }

  Widget _buildPriceSetting(BuildContext context, Shift shift, String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: '₹0.00',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCutoffSetting(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(child: const Text('Morning cutoff (HH:mm)')),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _cutoff,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: '00:00',
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(6))),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHolidaySetting(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: const Text('Add Holiday'),
        trailing: const Icon(Icons.add_circle_outline),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Holiday added')),
          );
        },
      ),
    );
  }
}
