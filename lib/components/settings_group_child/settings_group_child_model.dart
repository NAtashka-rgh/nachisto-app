import '/components/switch_component/switch_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'settings_group_child_widget.dart' show SettingsGroupChildWidget;
import 'package:flutter/material.dart';

class SettingsGroupChildModel
    extends FlutterFlowModel<SettingsGroupChildWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for SwitchComponent.
  late SwitchComponentModel switchComponentModel1;
  // Model for SwitchComponent.
  late SwitchComponentModel switchComponentModel2;
  // Model for SwitchComponent.
  late SwitchComponentModel switchComponentModel3;

  @override
  void initState(BuildContext context) {
    switchComponentModel1 = createModel(context, () => SwitchComponentModel());
    switchComponentModel2 = createModel(context, () => SwitchComponentModel());
    switchComponentModel3 = createModel(context, () => SwitchComponentModel());
  }

  @override
  void dispose() {
    switchComponentModel1.dispose();
    switchComponentModel2.dispose();
    switchComponentModel3.dispose();
  }
}
