import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'zametki_widget.dart' show ZametkiWidget;
import 'package:flutter/material.dart';

class ZametkiModel extends FlutterFlowModel<ZametkiWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for input_thoughts widget.
  FocusNode? inputThoughtsFocusNode1;
  TextEditingController? inputThoughtsTextController1;
  String? Function(BuildContext, String?)?
      inputThoughtsTextController1Validator;
  // State field(s) for input_thoughts widget.
  FocusNode? inputThoughtsFocusNode2;
  TextEditingController? inputThoughtsTextController2;
  String? Function(BuildContext, String?)?
      inputThoughtsTextController2Validator;
  // State field(s) for input_thoughts widget.
  FocusNode? inputThoughtsFocusNode3;
  TextEditingController? inputThoughtsTextController3;
  String? Function(BuildContext, String?)?
      inputThoughtsTextController3Validator;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    inputThoughtsFocusNode1?.dispose();
    inputThoughtsTextController1?.dispose();

    inputThoughtsFocusNode2?.dispose();
    inputThoughtsTextController2?.dispose();

    inputThoughtsFocusNode3?.dispose();
    inputThoughtsTextController3?.dispose();

    menuModel.dispose();
  }
}
