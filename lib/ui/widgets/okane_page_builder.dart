import 'package:jocaaguraarchetype/jocaaguraarchetype.dart';
import 'package:material_ui/material_ui.dart';

import 'wavy_header_widget.dart';

class OkanePageBuilder extends StatelessWidget {
  const OkanePageBuilder({
    required this.page,
    this.showWavyHeader = true,
    super.key,
  });
  final Widget page;
  final bool showWavyHeader;

  @override
  Widget build(BuildContext context) {
    final AbstractAppManager appManager = context.appManager;
    return StreamBuilder<String>(
      stream: appManager.loading.loadingMsgStream,
      builder: (_, __) {
        final bool isLoading = appManager.loading.loadingMsg.isNotEmpty;
        return SafeArea(
          child: Scaffold(
            appBar: AppBar(backgroundColor: Colors.transparent),
            body: Stack(
              children: <Widget>[
                if (showWavyHeader) const WavyHeaderWidget(),
                if (isLoading)
                  LoadingPage(msg: appManager.loading.loadingMsg)
                else
                  ProjectorWidget(child: page),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: MySnackBarWidget.fromStringStream(
                    responsive: appManager.responsive,
                    toastStream: appManager.notifications.textStream,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
