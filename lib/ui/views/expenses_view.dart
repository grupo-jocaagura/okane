import 'package:jocaaguraarchetype/jocaaguraarchetype.dart';
import 'package:material_ui/material_ui.dart';

import '../../blocs/bloc_user_ledger.dart';
import '../ui_constants.dart';
import '../widgets/forms/form_ledger_widget.dart';
import '../widgets/inner_content_widget.dart';
import '../widgets/okane_page_builder.dart';

class ExpensesView extends StatelessWidget {
  const ExpensesView({super.key});
  static const String name = 'expenses';
  static const PageModel pageModel = PageModel(
    name: name,
    segments: <String>[name],
  );

  @override
  Widget build(BuildContext context) {
    final BlocUserLedger bloc = context.appManager
        .requireModuleByKey<BlocUserLedger>(BlocUserLedger.name);

    return OkanePageBuilder(
      page: InnerContentWidget(
        title: kExpenses,
        quarterTurns: 3,
        subtitle: '${kMonths[DateTime.now().month]} ${bloc.expensesBalance}',
        children: const <Widget>[
          SizedBox(height: 100.0),
          FormLedgerWidget(isIncome: false),
        ],
      ),
    );
  }
}
