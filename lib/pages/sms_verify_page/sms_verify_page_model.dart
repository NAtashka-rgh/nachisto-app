import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'sms_verify_page_widget.dart' show SmsVerifyPageWidget;
import 'package:flutter/material.dart';

class SmsVerifyPageModel extends FlutterFlowModel<SmsVerifyPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();
  }
}
