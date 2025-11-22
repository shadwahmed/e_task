import 'package:easacc_task/feauters/web/web_view.dart';
import 'package:flutter/material.dart';
import '../../core/resources/app_strings.dart';
import '../../core/resources/color_manager.dart';
import '../setting/manager/setting_view.dart';

class HomeView extends StatefulWidget {
  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _currentIndex = 0;

  final List<Widget> _screens = [WebViewScreen(), SettingsView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: ColorManager.primaryColor.withOpacity(0.1),
        elevation: 0,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: ColorManager.primaryColor,
        unselectedItemColor: ColorManager.primaryColor.withOpacity(0.5),
        items: [
          BottomNavigationBarItem(
            label: AppStrings.web,
            icon: Icon(Icons.web_asset),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: AppStrings.settings,
          ),
        ],
      ),
    );
  }
}
