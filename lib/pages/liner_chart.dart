import "package:chart_example/data/chart_data.dart";
import "package:chart_example/functions/short_number.dart";
import "package:flutter/material.dart";
import "package:syncfusion_flutter_charts/charts.dart";

class SecondLinerChart extends StatefulWidget {
  const SecondLinerChart({super.key});

  @override
  State<SecondLinerChart> createState() => _SecondLinerChartState();
}

class _SecondLinerChartState extends State<SecondLinerChart> {
  late List<ChartData> data;
  late ZoomPanBehavior _zoomPanBehavior;
  double maxY = 52591000000;
  bool _isInitialized = false;

  @override
  void initState() {
    data = [
      ChartData(x: "19.09", y: 5259100000),
      ChartData(x: "20.09", y: 5100000000),
      ChartData(x: "21.09", y: 49500000000),
      ChartData(x: "22.09", y: 48000000000),
      ChartData(x: "23.09", y: 46500000000),
      ChartData(x: "24.09", y: 45000000000),
      ChartData(x: "25.09", y: 43500000000),
      ChartData(x: "26.09", y: 42000000000),
      ChartData(x: "27.09", y: 40500000000),
      ChartData(x: "28.09", y: 39000000000),
      ChartData(x: "29.09", y: 37500000000),
      ChartData(x: "30.09", y: 36000000000),
      ChartData(x: "01.10", y: 34500000000),
      ChartData(x: "02.10", y: 33000000000),
      ChartData(x: "03.10", y: 31500000000),
      ChartData(x: "04.10", y: 30000000000),
      ChartData(x: "05.10", y: 28500000000),
      ChartData(x: "06.10", y: 27000000000),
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
        const itemWidth = 70.0;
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
      appBar: AppBar(title: const Text("Liner Chart")),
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
            axisLabelFormatter: (AxisLabelRenderDetails details) => ChartAxisLabel(
              '${shortenNumber<String>(int.tryParse(details.text) ?? 0)} ',
              details.textStyle,
            ),
          ),
          tooltipBehavior: TooltipBehavior(enable: true),
          series: <CartesianSeries<ChartData, String>>[
            AreaSeries<ChartData, String>(
              dataSource: data,
              markerSettings: const MarkerSettings(isVisible: true, color: Color(0xff00AF66)),
              selectionBehavior: SelectionBehavior(enable: true),
              borderColor: const Color(0xff00AF66),
              xValueMapper: (ChartData data, _) => data.x,
              yValueMapper: (ChartData data, _) => data.y,
              gradient: LinearGradient(
                colors: [
                  const Color(0xff00AF66).withValues(alpha: 0.2),
                  const Color(0xff00AF66).withValues(alpha: 0),
                ],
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
