import "package:chart_example/data/chart_data.dart";
import "package:chart_example/functions/short_number.dart";
import "package:flutter/material.dart";
import "package:syncfusion_flutter_charts/charts.dart";

class ColumnChart extends StatefulWidget {
  const ColumnChart({super.key});

  @override
  State<ColumnChart> createState() => _ColumnChartState();
}

class _ColumnChartState extends State<ColumnChart> {
  late List<ChartData> data;
  late TooltipBehavior _tooltip;
  late ZoomPanBehavior _zoomPanBehavior;
  double maxY = 10;
  bool _isInitialized = false;

  @override
  void initState() {
    data = [
      ChartData(x: "CHN", y: 0.5),
      ChartData(x: "GER", y: 1),
      ChartData(x: "RUS", y: 2),
      ChartData(x: "BRZ", y: 3),
      ChartData(x: "IND", y: 4),
      ChartData(x: "USA", y: 5),
      ChartData(x: "UK", y: 6),
      ChartData(x: "FRA", y: 7),
      ChartData(x: "AUS", y: 8),
      ChartData(x: "CAN", y: 9),
      ChartData(x: "ESP", y: 10),
      ChartData(x: "ITA", y: 1.5),
      ChartData(x: "JPN", y: 2.6),
      ChartData(x: "KOR", y: 3.7),
      ChartData(x: "MEX", y: 4.8),
      ChartData(x: "TUR", y: 5.9),
      ChartData(x: "SAU", y: 6.2),
      ChartData(x: "ARG", y: 7.3),
      ChartData(x: "NLD", y: 8.4),
      ChartData(x: "CHE", y: 9.5),
      ChartData(x: "ZAF", y: 1.6),
      ChartData(x: "SWE", y: 2.7),
    ];

    _tooltip = TooltipBehavior(enable: true);

    _zoomPanBehavior = ZoomPanBehavior(
      enablePanning: true,
      zoomMode: ZoomMode.x,
    );

    super.initState();
  }

  void _setInitialZoom(BuildContext context) {
    if (!_isInitialized) {
      _isInitialized = true;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        final screenWidth = MediaQuery.of(context).size.width;
        const itemWidth = 110.0;
        final totalDataWidth = data.length * itemWidth;
        final initialZoomFactor = screenWidth / totalDataWidth;
        if (initialZoomFactor < 1) {
          _zoomPanBehavior.zoomByFactor(initialZoomFactor);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    _setInitialZoom(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Column Chart")),
      body: SizedBox(
        height: 230,
        child: SfCartesianChart(
          zoomPanBehavior: _zoomPanBehavior,
          plotAreaBorderWidth: 0,
          primaryXAxis: const CategoryAxis(
            majorGridLines: MajorGridLines(width: 0),
            axisLine: AxisLine(width: 0),
            majorTickLines: MajorTickLines(size: 0),
          ),
          primaryYAxis: NumericAxis(
            minimum: 0,
            maximum: maxY,
            interval: maxY / 5,
            axisLine: const AxisLine(width: 0),
            majorTickLines: const MajorTickLines(size: 8, color: Colors.transparent),
            plotOffsetEnd: 30,
          ),
          tooltipBehavior: _tooltip,
          series: <CartesianSeries<ChartData, String>>[
            ColumnSeries<ChartData, String>(
              dataSource: data,
              selectionBehavior: SelectionBehavior(enable: true),
              xValueMapper: (ChartData data, _) => data.x,
              yValueMapper: (ChartData data, _) => data.y,
              color: const Color(0xff00AF66),
              dataLabelSettings: DataLabelSettings(
                isVisible: true,
                builder: (data, point, series, pointIndex, seriesIndex) => Text(
                  // ignore: avoid_dynamic_calls
                  shortenNumber<String>(data.y, roundDecimals: true),
                  style: const TextStyle(fontSize: 12, color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
