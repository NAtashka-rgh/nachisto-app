import '/components/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'contakt_widget.dart' show ContaktWidget;
import 'package:flutter/material.dart';

class ContaktModel extends FlutterFlowModel<ContaktWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PhoneInput widget.
  FocusNode? phoneInputFocusNode;
  TextEditingController? phoneInputTextController;
  String? Function(BuildContext, String?)? phoneInputTextControllerValidator;
  // State field(s) for NameInput widget.
  FocusNode? nameInputFocusNode;
  TextEditingController? nameInputTextController;
  String? Function(BuildContext, String?)? nameInputTextControllerValidator;
  // State field(s) for CityInput widget.
  FocusNode? cityInputFocusNode;
  TextEditingController? cityInputTextController;
  String? Function(BuildContext, String?)? cityInputTextControllerValidator;
  // State field(s) for TimeToCallInput widget.
  FocusNode? timeToCallInputFocusNode;
  TextEditingController? timeToCallInputTextController;
  String? Function(BuildContext, String?)?
      timeToCallInputTextControllerValidator;
  // State field(s) for AboutMeInput widget.
  FocusNode? aboutMeInputFocusNode;
  TextEditingController? aboutMeInputTextController;
  String? Function(BuildContext, String?)? aboutMeInputTextControllerValidator;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    phoneInputFocusNode?.dispose();
    phoneInputTextController?.dispose();

    nameInputFocusNode?.dispose();
    nameInputTextController?.dispose();

    cityInputFocusNode?.dispose();
    cityInputTextController?.dispose();

    timeToCallInputFocusNode?.dispose();
    timeToCallInputTextController?.dispose();

    aboutMeInputFocusNode?.dispose();
    aboutMeInputTextController?.dispose();

    menuModel.dispose();
  }
}
