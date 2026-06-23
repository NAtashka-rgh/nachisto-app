import '/components/settings_item/settings_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'settings_group_child3_widget.dart' show SettingsGroupChild3Widget;
import 'package:flutter/material.dart';

class SettingsGroupChild3Model
    extends FlutterFlowModel<SettingsGroupChild3Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel1;
  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel2;

  @override
  void initState(BuildContext context) {
    settingsItemModel1 = createModel(context, () => SettingsItemModel());
    settingsItemModel2 = createModel(context, () => SettingsItemModel());
  }

  @override
  void dispose() {
    settingsItemModel1.dispose();
    settingsItemModel2.dispose();
  }
}
