import "package:chart_example/pages/main_page.dart";
import "package:flutter/material.dart";

void main() => runApp(_ChartApp());

class _ChartApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) => MaterialApp(
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainPage(),
    );
}