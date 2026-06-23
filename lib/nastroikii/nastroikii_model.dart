import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'nastroikii_widget.dart' show NastroikiiWidget;
import 'package:flutter/material.dart';

class NastroikiiModel extends FlutterFlowModel<NastroikiiWidget> {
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
