import "dart:ui";

class ChartData {
  ChartData({required this.x, required this.y, this.y1, this.pointColor});

  final String x;
  final double y;
  final double? y1;
  final Color? pointColor;
}
