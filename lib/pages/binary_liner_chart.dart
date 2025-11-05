import "package:chart_example/data/chart_data.dart";
import "package:chart_example/pages/widgets/tooltip_widget.dart";
import "package:flutter/material.dart";
import "package:syncfusion_flutter_charts/charts.dart";

class BinaryLinerChart extends StatefulWidget {
  const BinaryLinerChart({super.key});

  @override
  State<BinaryLinerChart> createState() => _BinaryLinerChartState();
}

class _BinaryLinerChartState extends State<BinaryLinerChart> {
  late List<ChartData> data;
  late ZoomPanBehavior _zoomPanBehavior;
  double maxY = 130;
  bool _isInitialized = false;

  @override
  void initState() {
    data = [
      ChartData(x: "CHN", y: 10, y1: 95),
      ChartData(x: "GER", y: 20, y1: 90),
      ChartData(x: "RUS", y: 30, y1: 80),
      ChartData(x: "BRZ", y: 40, y1: 70),
      ChartData(x: "IND", y: 50, y1: 60),
      ChartData(x: "USA", y: 60, y1: 50),
      ChartData(x: "UK", y: 70, y1: 40),
      ChartData(x: "FRA", y: 80, y1: 30),
      ChartData(x: "AUS", y: 90, y1: 20),
      ChartData(x: "CAN", y: 130, y1: 10),
      ChartData(x: "ESP", y: 90, y1: 120),
      ChartData(x: "ITA", y: 15, y1: 85),
      ChartData(x: "JPN", y: 16, y1: 74),
      ChartData(x: "KOR", y: 17, y1: 63),
      ChartData(x: "MEX", y: 18, y1: 52),
      ChartData(x: "TUR", y: 19, y1: 41),
      ChartData(x: "SAU", y: 20, y1: 38),
      ChartData(x: "ARG", y: 73, y1: 27),
      ChartData(x: "NLD", y: 84, y1: 16),
      ChartData(x: "CHE", y: 95, y1: 25),
      ChartData(x: "ZAF", y: 16, y1: 84),
      ChartData(x: "SWE", y: 27, y1: 73),
    ];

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
        const itemWidth = 50.0;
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
      appBar: AppBar(title: const Text("Binary Liner Chart")),
      body: SizedBox(
        height: 200,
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
          ),
          tooltipBehavior: TooltipBehavior(enable: true,
          color: Colors.transparent,
          builder: (data, point, series, int pointIndex, int seriesIndex) => const TooltipWidget()
          ),
          series: <CartesianSeries<ChartData, String>>[
            AreaSeries<ChartData, String>(
              dataSource: data,
              markerSettings: const MarkerSettings(isVisible: true, color: Color(0xff2F90FC)),
              borderColor: const Color(0xff2F90FC),
              borderWidth: 1.5,
              xValueMapper: (ChartData data, _) => data.x,
              yValueMapper: (ChartData data, _) => data.y,
              gradient: LinearGradient(
                colors: [const Color(0xff2F90FC).withValues(alpha: 0.2), const Color(0xff2F90FC).withValues(alpha: 0)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            AreaSeries<ChartData, String>(
              dataSource: data,
              markerSettings: const MarkerSettings(isVisible: true, color: Color(0xff00AF66)),
              borderColor: const Color(0xff00AF66),
              borderWidth: 1.5,
              xValueMapper: (ChartData data, _) => data.x,
              yValueMapper: (ChartData data, _) => data.y1,
              gradient: LinearGradient(
                colors: [const Color(0xff00AF66).withValues(alpha: 0.2), const Color(0xff00AF66).withValues(alpha: 0)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ],
        ),
      ),
    );
  }

}
