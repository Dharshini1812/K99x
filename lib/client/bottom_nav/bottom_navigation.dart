import 'package:flutter/material.dart';
import 'package:k99x/client/all_leads/presentation/pages/all_leads_page.dart';
import 'package:k99x/client/bottom_nav/custom_nav.dart';
import 'package:k99x/client/upload_leads/presentation/pages/upload_leads.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    Container(),
    const AllLeadsScreen(),
    const UploadLeads(),
    const Center(child: Text("Reports Page")),
    const Center(child: Text("Profile Page")),
  ];

  final List<BottomNavItemModel> navItems = const [
    BottomNavItemModel(icon: Icons.home_outlined, label: "Home"),
    BottomNavItemModel(icon: Icons.list_alt_outlined, label: "Leads"),
    BottomNavItemModel(icon: Icons.cloud_upload, label: "Upload"),
    BottomNavItemModel(icon: Icons.description_outlined, label: "Reports"),
    BottomNavItemModel(icon: Icons.account_circle_outlined, label: "Profile"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: selectedIndex,
        items: navItems,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}

class BottomNavItemModel {
  final IconData icon;
  final String label;

  const BottomNavItemModel({
    required this.icon,
    required this.label,
  });
}
