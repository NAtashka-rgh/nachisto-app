import '/components/switch_component/switch_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'settings_group_child_model.dart';
export 'settings_group_child_model.dart';

class SettingsGroupChildWidget extends StatefulWidget {
  const SettingsGroupChildWidget({super.key});

  @override
  State<SettingsGroupChildWidget> createState() =>
      _SettingsGroupChildWidgetState();
}

class _SettingsGroupChildWidgetState extends State<SettingsGroupChildWidget> {
  late SettingsGroupChildModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsGroupChildModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        wrapWithModel(
          model: _model.switchComponentModel1,
          updateCallback: () => safeSetState(() {}),
          child: SwitchComponentWidget(
            label: 'Push-уведомления',
            labelPresent: true,
            variant: 'Android',
            active: true,
          ),
        ),
        Divider(
          height: 16.0,
          thickness: 0.5,
          indent: 0.0,
          endIndent: 0.0,
          color: FlutterFlowTheme.of(context).alternate,
        ),
        wrapWithModel(
          model: _model.switchComponentModel2,
          updateCallback: () => safeSetState(() {}),
          child: SwitchComponentWidget(
            label: 'Напоминания о медитации',
            labelPresent: true,
            variant: 'Android',
            active: false,
          ),
        ),
        Divider(
          height: 16.0,
          thickness: 0.5,
          indent: 0.0,
          endIndent: 0.0,
          color: FlutterFlowTheme.of(context).alternate,
        ),
        wrapWithModel(
          model: _model.switchComponentModel3,
          updateCallback: () => safeSetState(() {}),
          child: SwitchComponentWidget(
            label: 'Ежедневный самоанализ',
            labelPresent: true,
            variant: 'Android',
            active: true,
          ),
        ),
      ],
    );
  }
}
