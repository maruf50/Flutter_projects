import 'package:demo1/screens/chat_screen.dart';
import 'package:flutter/material.dart';
import '../widgets/search_bar.dart';
import '../widgets/profile_drawer.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/dashboard/pie_chart_widget.dart';
import '../widgets/dashboard/line_chart_widget.dart';
import 'quiz_screen.dart';
import '../screens/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  //variables
  int _selectedIndex = 0;
  String buttonText = "click me";
  //funcs
  void _changeText() {
    setState(() {
      buttonText += " click my";
    });
  }

  void _openEndDrawer() {
    _scaffoldKey.currentState?.openEndDrawer();
  }

  void _onNavItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  //part for dashboard
  Widget _buildDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text('Quiz Performance', style: TextStyle(fontSize: 18)),
          SizedBox(height: 200, child: PieChartWidget()),
          const SizedBox(height: 24),
          const Text('Performance Over Time', style: TextStyle(fontSize: 18)),
          SizedBox(height: 200, child: LineChartWidget()),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("User: Maruf"),
              ElevatedButton(onPressed: _changeText, child: Text(buttonText)),
            ],
          ),
        ],
      ),
    );
  }

  //main screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: const ProfileDrawer(),
      appBar: AppBar(
        //backgroundColor: Colors.white,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        title: const SearchBarWidget(),
        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: Colors.black),
            onPressed: _openEndDrawer,
          ),
        ],
      ),
      body: _selectedIndex == 0
          ? _buildDashboard()
          : _selectedIndex == 1
          ? const QuizScreen()
          : _selectedIndex == 2
          ? const Basic()
          : _selectedIndex == 3
          ? const SettingsScreen()
          : _buildDashboard(),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onNavItemTapped,
      ),
    );
  }
}
