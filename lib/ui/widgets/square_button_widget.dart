import 'package:material_ui/material_ui.dart';
import 'package:text_responsive/text_responsive.dart';

import '../ui_constants.dart';
import 'icon_widget.dart';

class SquareButtonWidget extends StatelessWidget {
  const SquareButtonWidget({
    required this.title,
    required this.subtitle,
    super.key,
    this.sideLength = 180,
    this.quarterTurns = 0,
    this.ontap,
  });
  final double sideLength;

  final String title;
  final String subtitle;
  final int quarterTurns;
  final GestureTapCallback? ontap;

  @override
  Widget build(BuildContext context) {
    final double iconSideLength = sideLength * (4 / 18);

    return InkWell(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.all(sideLength * 0.08),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onInverseSurface,
          borderRadius: BorderRadius.circular(sideLength * 0.1),
        ),
        width: sideLength,
        height: sideLength,

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(height: 30.0),
                  InlineTextWidget(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  smallSeparatorHeightWidget,
                  InlineTextWidget(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            IconWidget(width: iconSideLength, quarterTurns: quarterTurns),
          ],
        ),
      ),
    );
  }
}
