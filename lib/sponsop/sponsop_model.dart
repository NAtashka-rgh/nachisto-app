import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'sponsop_widget.dart' show SponsopWidget;
import 'package:flutter/material.dart';

class SponsopModel extends FlutterFlowModel<SponsopWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for input_name widget.
  FocusNode? inputNameFocusNode;
  TextEditingController? inputNameTextController;
  String? Function(BuildContext, String?)? inputNameTextControllerValidator;
  // State field(s) for input_cleanTime widget.
  FocusNode? inputCleanTimeFocusNode;
  TextEditingController? inputCleanTimeTextController;
  String? Function(BuildContext, String?)?
      inputCleanTimeTextControllerValidator;
  // State field(s) for input_age widget.
  FocusNode? inputAgeFocusNode;
  TextEditingController? inputAgeTextController;
  String? Function(BuildContext, String?)? inputAgeTextControllerValidator;
  // State field(s) for input_steps widget.
  FocusNode? inputStepsFocusNode;
  TextEditingController? inputStepsTextController;
  String? Function(BuildContext, String?)? inputStepsTextControllerValidator;
  // State field(s) for input_about widget.
  FocusNode? inputAboutFocusNode;
  TextEditingController? inputAboutTextController;
  String? Function(BuildContext, String?)? inputAboutTextControllerValidator;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    inputNameFocusNode?.dispose();
    inputNameTextController?.dispose();

    inputCleanTimeFocusNode?.dispose();
    inputCleanTimeTextController?.dispose();

    inputAgeFocusNode?.dispose();
    inputAgeTextController?.dispose();

    inputStepsFocusNode?.dispose();
    inputStepsTextController?.dispose();

    inputAboutFocusNode?.dispose();
    inputAboutTextController?.dispose();

    menuModel.dispose();
  }
}
