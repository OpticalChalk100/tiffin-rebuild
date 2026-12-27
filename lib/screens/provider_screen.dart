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
  final TiffinService _service = TiffinService();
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
        children: const [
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

class ProviderDashboardTab extends StatelessWidget {
  const ProviderDashboardTab({super.key});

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
                  isActive ? 'Active' : 'Paused',
                  style: TextStyle(color: isActive ? TiffinTheme.brand : TiffinTheme.inkSecondary, fontSize: 11),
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
                icon: const Icon(Icons.lock_open, size: 20, color: TiffinTheme.warn),
                tooltip: 'Override lock',
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProviderLedgerTab extends StatelessWidget {
  const ProviderLedgerTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Provider Khata & Monthly Ledger', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: TiffinTheme.inkPrimary)),
        const SizedBox(height: 16),
        _buildLedgerEntry(context, 15, 'Dec 2026', 'Advance received', 5000),
        _buildLedgerEntry(context, 12, 'Nov 2026', 'Tiffin deliveries', -3200),
        _buildLedgerEntry(context, 8, 'Oct 2026', 'Late payment surcharge', -150),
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
              Text('₹1,650.00', style: const TextStyle(color: TiffinTheme.ok, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLedgerEntry(BuildContext context, int count, String month, String description, int amount) {
    return ListTile(
      title: Text(description),
      subtitle: Text(month),
      trailing: Text('₹$amount.00', style: TextStyle(color: amount >= 0 ? TiffinTheme.ok : TiffinTheme.warn)),
    );
  }
}

class ProviderSettingsTab extends StatelessWidget {
  const ProviderSettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildPriceSetting(context, Shift.morning, 'Morning Tiffin Price', '₹60.00'),
        _buildPriceSetting(context, Shift.noon, 'Noon Tiffin Price', '₹80.00'),
        _buildPriceSetting(context, Shift.night, 'Night Tiffin Price', '₹90.00'),
        const SizedBox(height: 24),
        _buildCutoffSetting(context),
        _buildHolidaySetting(context),
      ],
    );
  }

  Widget _buildPriceSetting(BuildContext context, Shift shift, String label, String current) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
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
        onTap: () {},
      ),
    );
  }
}
