import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class AnalysisLmeansPage extends StatefulWidget {
  const AnalysisLmeansPage({super.key});

  @override
  State<AnalysisLmeansPage> createState() => _AnalysisState();
}

class _AnalysisState extends State<AnalysisLmeansPage> {
  List<ChartSampleData>? chartData;

  @override
  void dispose() {
    chartData!.clear();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    chartData = <ChartSampleData>[
      ChartSampleData(
        x: 2005,
        y: 1,
      ),
      ChartSampleData(x: 2006, y: 10, yValue: 9, secondSeriesYValue: 30),
      ChartSampleData(x: 2007, y: 20, yValue: 24, secondSeriesYValue: 50),
      ChartSampleData(x: 2008, y: 30, yValue: 35, secondSeriesYValue: 50),
      ChartSampleData(x: 2009, y: 40, yValue: 45, secondSeriesYValue: 47),
      ChartSampleData(x: 2010, y: 50, yValue: 52, secondSeriesYValue: 58),
      ChartSampleData(x: 2011, y: 20, yValue: 12, secondSeriesYValue: 30),
    ];
  }

  /// Returns the list of chart series
  /// which need to render on the scatter chart.
  List<ScatterSeries<ChartSampleData, dynamic>> _getScatterSeries() {
    return <ScatterSeries<ChartSampleData, dynamic>>[
      ScatterSeries<ChartSampleData, dynamic>(
        dataSource: chartData,
        opacity: 0.7,
        color: const Color.fromARGB(255, 181, 21, 0),
        xValueMapper: (ChartSampleData sales, _) => sales.x as dynamic,
        yValueMapper: (ChartSampleData sales, _) => sales.y,
        markerSettings: const MarkerSettings(height: 10, width: 10),
        name: 'Cluster1',
      ),
      ScatterSeries<ChartSampleData, dynamic>(
        opacity: 0.7,
        dataSource: chartData,
        color: const Color.fromARGB(255, 236, 224, 3),
        xValueMapper: (ChartSampleData sales, _) => sales.x as dynamic,
        yValueMapper: (ChartSampleData sales, _) => sales.yValue,
        markerSettings: const MarkerSettings(height: 10, width: 10),
        name: 'Cluster2',
      ),
      ScatterSeries<ChartSampleData, dynamic>(
        dataSource: chartData,
        color: const Color.fromRGBO(0, 168, 181, 1),
        xValueMapper: (ChartSampleData sales, _) => sales.x as dynamic,
        yValueMapper: (ChartSampleData sales, _) => sales.secondSeriesYValue,
        name: 'Cluster3',
        markerSettings: const MarkerSettings(height: 10, width: 10),
      )
    ];
  }

  @override
  Widget build(BuildContext context) {
    return _buildDefaultScatterChart();
  }

  /// Returns the default scatter chart.
  SfCartesianChart _buildDefaultScatterChart() {
    return SfCartesianChart(
      backgroundColor: Colors.white,
      plotAreaBorderWidth: 0,
      title: const ChartTitle(text: 'Chart Scatter'),
      legend: const Legend(isVisible: true),
      primaryXAxis: const NumericAxis(
        axisLine: AxisLine(width: 0),
        minorTickLines: MinorTickLines(size: 0),
      ),
      primaryYAxis: const NumericAxis(
          labelFormat: '{value}%',
          axisLine: AxisLine(width: 0),
          minorTickLines: MinorTickLines(size: 0)),
      tooltipBehavior: TooltipBehavior(enable: true),
      series: _getScatterSeries(),
    );
  }
}

class ChartSampleData {
  // Holds the datapoint values like x, y, etc.,
  ChartSampleData(
      {this.x,
      this.y,
      this.xValue,
      this.yValue,
      this.secondSeriesYValue,
      this.thirdSeriesYValue,
      this.pointColor,
      this.size,
      this.text,
      this.open,
      this.close,
      this.low,
      this.high,
      this.volume});

  /// Holds x value of the datapoint
  final dynamic x;

  /// Holds y value of the datapoint
  final num? y;

  /// Holds x value of the datapoint
  final dynamic xValue;

  /// Holds y value of the datapoint
  final num? yValue;

  /// Holds y value of the datapoint(for 2nd series)
  final num? secondSeriesYValue;

  /// Holds y value of the datapoint(for 3nd series)
  final num? thirdSeriesYValue;

  /// Holds point color of the datapoint
  final Color? pointColor;

  /// Holds size of the datapoint
  final num? size;

  /// Holds datalabel/text value mapper of the datapoint
  final String? text;

  /// Holds open value of the datapoint
  final num? open;

  /// Holds close value of the datapoint
  final num? close;

  /// Holds low value of the datapoint
  final num? low;

  /// Holds high value of the datapoint
  final num? high;

  /// Holds open value of the datapoint
  final num? volume;
}
