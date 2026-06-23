import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'shetchik_widget.dart' show ShetchikWidget;
import 'package:flutter/material.dart';

class ShetchikModel extends FlutterFlowModel<ShetchikWidget> {
  ///  State fields for stateful widgets in this page.

  DateTime? datePicked;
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
