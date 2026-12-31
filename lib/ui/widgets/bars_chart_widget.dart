import 'package:jocaaguraarchetype/jocaaguraarchetype.dart';
import 'package:material_ui/material_ui.dart';

import 'painters/bars_painter.dart';

class BarsChartWidget extends StatelessWidget {
  const BarsChartWidget({required this.graph, super.key});
  final ModelGraph graph;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: BarsPainter(
        graph: graph,
        labelStyle: Theme.of(
          context,
        ).textTheme.labelSmall!.copyWith(fontSize: 10),
      ),
      child: const SizedBox.expand(),
    );
  }
}
