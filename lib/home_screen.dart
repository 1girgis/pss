import 'package:flutter/material.dart';
import 'package:pps_motor_new/generated/l10n.dart';
import 'package:pps_motor_new/motor_screen.dart';
import 'package:pps_motor_new/support_screen.dart';
import 'package:pps_motor_new/account_screen.dart';
import 'package:pps_motor_new/admin_panel.dart';

class HomeScreen extends StatefulWidget {
  final Map<String, dynamic> user;
  final Function(Locale) setLocale;
  const HomeScreen({super.key, required this.user, required this.setLocale});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      _buildDashboard(context),
      MotorScreen(user: widget.user),
      SupportScreen(user: widget.user), // تمرير user لـ SupportScreen
      AccountScreen(user: widget.user),
      if (widget.user['role'] == 'admin') const AdminPanel(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.home),
        backgroundColor: Colors.green[700],
        actions: [
          DropdownButton<Locale>(
            value: Localizations.localeOf(context),
            items: const [
              DropdownMenuItem(value: Locale('ar'), child: Text('العربية')),
              DropdownMenuItem(value: Locale('en'), child: Text('English')),
            ],
            onChanged: (locale) => widget.setLocale(locale!),
          ),
        ],
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: AppLocalizations.of(context)!.home,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.track_changes),
            label: AppLocalizations.of(context)!.motorTracking,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.support),
            label: AppLocalizations.of(context)!.support,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.account_circle),
            label: AppLocalizations.of(context)!.account,
          ),
          if (widget.user['role'] == 'admin')
            BottomNavigationBarItem(
              icon: const Icon(Icons.admin_panel_settings),
              label: AppLocalizations.of(context)!.adminPanel,
            ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget _buildDashboard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // قسم "عن الشركة"
            Text(
              AppLocalizations.of(context)!.aboutCompany,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context)!.companyDescription,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            // قسم المقالات يمكن إضافته لاحقًا
          ],
        ),
      ),
    );
  }
}
