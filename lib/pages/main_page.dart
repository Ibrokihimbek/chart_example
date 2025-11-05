import "package:chart_example/pages/binary_liner_chart.dart";
import "package:chart_example/pages/circle_chart.dart";
import "package:chart_example/pages/column_chart.dart";
import "package:chart_example/pages/liner_chart.dart";
import "package:flutter/material.dart";

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: const [
            BinaryLinerChart(),
            SecondLinerChart(),
            ColumnChart(),
            CircleChart(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.ssid_chart_rounded), label: "1"),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: "2"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "3"),
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart), label: "4"),
        ],
      ),
    );
}
