import 'package:flutter/material.dart';
import '../theme/tiffin_theme.dart';
import '../services/tiffin_service.dart';
import '../domain/pricing_policy.dart';

class CustomerScreen extends StatefulWidget {
  const CustomerScreen({super.key});

  @override
  State<CustomerScreen> createState() => _CustomerScreenState();
}

class _CustomerScreenState extends State<CustomerScreen> {
  final TiffinService _service = TiffinService();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TiffinBook — Customer', style: TextStyle(color: TiffinTheme.inkPrimary)),
        backgroundColor: TiffinTheme.bgSurface,
        elevation: 0,
        iconTheme: const IconThemeData(color: TiffinTheme.inkPrimary),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          CustomerHomeTab(),
          CustomerLedgerTab(),
          CustomerProfileTab(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: TiffinTheme.brand,
        unselectedItemColor: TiffinTheme.inkMuted,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.today), label: 'Today'),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: 'Khata'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class CustomerHomeTab extends StatelessWidget {
  const CustomerHomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: TiffinTheme.brandSoft,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: TiffinTheme.brand.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Current Khata Balance', style: TextStyle(color: TiffinTheme.inkSecondary, fontSize: 13)),
                  SizedBox(height: 4),
                  Text('₹350.00 (Advance)', style: TextStyle(color: TiffinTheme.brand, fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(minimumSize: const Size(100, 38)),
                onPressed: () {},
                child: const Text('Pay/Add'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text('Today\'s Shifts (IST)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: TiffinTheme.inkPrimary)),
        const SizedBox(height: 12),
        _buildShiftCard(context, Shift.morning, 'Morning Tiffin', '07:00 AM - 09:00 AM', 'Cutoff: 12:00 AM (Midnight)', 'Aloo Paratha & Curd', 60),
        const SizedBox(height: 12),
        _buildShiftCard(context, Shift.noon, 'Noon Tiffin (Lunch)', '12:30 PM - 02:00 PM', 'Cutoff: 09:30 AM', 'Dal Makhani, Jeera Rice, 4 Roti', 80),
        const SizedBox(height: 12),
        _buildShiftCard(context, Shift.night, 'Night Tiffin (Dinner)', '08:00 PM - 09:30 PM', 'Cutoff: 04:00 PM', 'Paneer Bhurji, Dal, 4 Phulka', 90),
      ],
    );
  }

  Widget _buildShiftCard(BuildContext context, Shift shift, String title, String timeSlot, String cutoffText, String menu, int price) {
    return Container(
      padding: const EdgeInsets.all(16),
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
              Switch(value: true, activeColor: TiffinTheme.brand, onChanged: (v) {}),
            ],
          ),
          const SizedBox(height: 4),
          Text(timeSlot, style: const TextStyle(color: TiffinTheme.inkSecondary, fontSize: 13)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: TiffinTheme.bgSubtle,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.restaurant_menu, size: 18, color: TiffinTheme.inkSecondary),
                const SizedBox(width: 8),
                Expanded(child: Text(menu, style: const TextStyle(color: TiffinTheme.inkPrimary, fontSize: 13))),
                Text('₹$price', style: const TextStyle(fontWeight: FontWeight.bold, color: TiffinTheme.brand)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(cutoffText, style: const TextStyle(color: TiffinTheme.warn, fontSize: 12, fontWeight: FontWeight.w500)),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.pause, size: 16),
                label: const Text('Pause from here'),
                style: TextButton.styleFrom(foregroundColor: TiffinTheme.inkSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CustomerLedgerTab extends StatelessWidget {
  const CustomerLedgerTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text('Monthly Ledger (Khata)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: TiffinTheme.inkPrimary)),
        SizedBox(height: 16),
        ListTile(
          title: Text('December 2026 Summary'),
          subtitle: Text('Total Tiffins: 45 | Total Billed: ₹3,600'),
          trailing: Text('₹0.00 Due', style: TextStyle(color: TiffinTheme.ok, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}

class CustomerProfileTab extends StatelessWidget {
  const CustomerProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const UserAccountsDrawerHeader(
          accountName: Text('Rahul Sharma'),
          accountEmail: Text('rahul@example.com'),
          currentAccountPicture: CircleAvatar(backgroundColor: TiffinTheme.brand, child: Text('RS', style: TextStyle(color: Colors.white))),
          decoration: BoxDecoration(color: TiffinTheme.bgSubtle),
        ),
        ListTile(
          leading: const Icon(Icons.phone),
          title: const Text('Call Kitchen Provider'),
          subtitle: const Text('Annapurna Mess (+91 98111 22333)'),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.feedback),
          title: const Text('Send Meal Feedback'),
          onTap: () {},
        ),
      ],
    );
  }
}
