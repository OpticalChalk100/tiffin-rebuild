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
        children: [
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

class CustomerHomeTab extends StatefulWidget {
  const CustomerHomeTab({super.key});

  @override
  State<CustomerHomeTab> createState() => _CustomerHomeTabState();
}

class _CustomerHomeTabState extends State<CustomerHomeTab> {
  final TiffinService _service = TiffinService();
  final String _userId = 'customer_1';
  final String _today = DateTime.now().toIso8601String().substring(0, 10);

  void _toggleShift(Shift shift, int price) {
    setState(() {
      _service.toggleShiftOrder(_userId, _today, shift, 1, price);
    });
  }

  bool _isOn(Shift shift) {
    return _service.orders.any(
      (o) => o.userId == _userId && o.date == _today && o.shift == shift && o.status == 'on',
    );
  }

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
                onPressed: () {
                  setState(() {
                    // Offline cash recording: add advance payment
                  });
                },
                child: const Text('Pay/Add'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text("Today's Shifts (IST)", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: TiffinTheme.inkPrimary)),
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
    final isOn = _isOn(shift);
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
              Switch(
                value: isOn,
                activeColor: TiffinTheme.brand,
                onChanged: (v) => _toggleShift(shift, price),
              ),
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
                onPressed: () => _toggleShift(shift, price),
                icon: Icon(isOn ? Icons.pause : Icons.play_arrow, size: 16),
                label: Text(isOn ? 'Pause' : 'Resume'),
                style: TextButton.styleFrom(foregroundColor: TiffinTheme.inkSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CustomerLedgerTab extends StatefulWidget {
  const CustomerLedgerTab({super.key});

  @override
  State<CustomerLedgerTab> createState() => _CustomerLedgerTabState();
}

class _CustomerLedgerTabState extends State<CustomerLedgerTab> {
  final TiffinService _service = TiffinService();

  @override
  Widget build(BuildContext context) {
    final orders = _service.orders;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Monthly Ledger (Khata)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: TiffinTheme.inkPrimary)),
        const SizedBox(height: 16),
        if (orders.isEmpty)
          const Center(
            child: Text('No orders yet. Toggle a shift on the Today tab to start.',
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
              const Text('Current Balance', style: TextStyle(fontWeight: FontWeight.bold, color: TiffinTheme.inkPrimary)),
              Text('₹${_service.customerBalance.toDouble().toStringAsFixed(2)}',
                  style: const TextStyle(color: TiffinTheme.ok, fontWeight: FontWeight.bold)),
            ],
          ),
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
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: TiffinTheme.bgSubtle, borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              CircleAvatar(backgroundColor: TiffinTheme.brand, child: const Text('RS', style: TextStyle(color: Colors.white))),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Rahul Sharma', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const Text('rahul@example.com', style: TextStyle(color: TiffinTheme.inkSecondary, fontSize: 13)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        ListTile(
          leading: const Icon(Icons.phone),
          title: const Text('Call Kitchen Provider'),
          subtitle: const Text('Annapurna Mess (+91 98111 22333)'),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Dialing +91 98111 22333...')),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.feedback),
          title: const Text('Send Meal Feedback'),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Feedback opened')),
            );
          },
        ),
      ],
    );
  }
}
