import "package:chart_example/data/chart_data.dart";
import "package:flutter/material.dart";
import "package:syncfusion_flutter_charts/charts.dart";

class CircleChart extends StatefulWidget {
  const CircleChart({super.key});

  @override
  State<CircleChart> createState() => _CircleChartState();
}

class _CircleChartState extends State<CircleChart> {
  late List<ChartData> data;
  int selectedIndex = -1;

  @override
  void initState() {
    data = [
      ChartData(x: "18-25", y: 10, pointColor: const Color(0xFF9D82EA)),
      ChartData(x: "25-32", y: 4, pointColor: const Color(0xFFF44C6D)),
      ChartData(x: "32-45", y: 2.5, pointColor: const Color(0xFFF8B34D)),
      ChartData(x: "45-56", y: 6, pointColor: const Color(0xFF50C6FF)),
      ChartData(x: "Остальные", y: 2, pointColor: const Color(0xFF00AF66)),
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Circle chart")),
      body: ColoredBox(
        color: Colors.white,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            SizedBox(
              height: 150,
              child: SfCircularChart(
                // margin: EdgeInsets.zero,
                annotations: const <CircularChartAnnotation>[
                  CircularChartAnnotation(
                    widget: Column(mainAxisSize: MainAxisSize.min, children: [Text("1 560"), Text("клиентов")]),
                  ),
                ],
                series: <CircularSeries<ChartData, String>>[
                  DoughnutSeries<ChartData, String>(
                    onPointTap: (ChartPointDetails details) {
                      setState(() {
                        if (selectedIndex == details.pointIndex) {
                          selectedIndex = -1;
                        } else {
                          selectedIndex = details.pointIndex!;
                        }
                      });
                    },
                    dataSource: data,
                    xValueMapper: (ChartData data, _) => data.x,
                    yValueMapper: (ChartData data, _) => data.y,
                    pointColorMapper: (ChartData data, _) => data.pointColor,
                    selectionBehavior: SelectionBehavior(enable: true),
                    innerRadius: "70%",
                    radius: "100%",
                    strokeWidth: 3,
                    strokeColor: Colors.white,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              alignment: WrapAlignment.center,
              children: List.generate(
                data.length,
                (index) => Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        color: selectedIndex == index || selectedIndex == -1
                            ? data[index].pointColor
                            : data[index].pointColor?.withValues(alpha: 0.3),
                      ),
                      width: 16,
                      height: 4,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      data[index].x,
                      style: TextStyle(
                        fontSize: 12,
                        color: selectedIndex == index || selectedIndex == -1 ? const Color(0xff7A8189) : const Color(0xff7A8189).withValues(alpha: 0.3),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "${((data[index].y / data.map((e) => e.y).reduce((a, b) => a + b)) * 100).toStringAsFixed(1)}%",
                      style: TextStyle(
                        fontSize: 12,
                        color: selectedIndex == index || selectedIndex == -1 ? const Color(0xff000000) : const Color(0xff000000).withValues(alpha: 0.3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
}
