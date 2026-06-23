import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'practices_page_widget.dart' show PracticesPageWidget;
import 'package:flutter/material.dart';

class PracticesPageModel extends FlutterFlowModel<PracticesPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    menuModel.dispose();
  }
}
