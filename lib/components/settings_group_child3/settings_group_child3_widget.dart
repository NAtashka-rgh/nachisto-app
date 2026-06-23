import '/components/settings_item/settings_item_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'settings_group_child3_model.dart';
export 'settings_group_child3_model.dart';

class SettingsGroupChild3Widget extends StatefulWidget {
  const SettingsGroupChild3Widget({super.key});

  @override
  State<SettingsGroupChild3Widget> createState() =>
      _SettingsGroupChild3WidgetState();
}

class _SettingsGroupChild3WidgetState extends State<SettingsGroupChild3Widget> {
  late SettingsGroupChild3Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsGroupChild3Model());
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
          model: _model.settingsItemModel1,
          updateCallback: () => safeSetState(() {}),
          child: SettingsItemWidget(
            arrowId: 'arr3',
            hasSubtitle: false,
            icon: Icon(
              Icons.lock_rounded,
              color: FlutterFlowTheme.of(context).onPrimaryContainer,
              size: 22.0,
            ),
            label: 'Вход по биометрии',
            subId: 'sub_theme',
            subtitle: 'Сине-фиолетовый градиент',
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
          model: _model.settingsItemModel2,
          updateCallback: () => safeSetState(() {}),
          child: SettingsItemWidget(
            arrowId: 'arr4',
            hasSubtitle: false,
            icon: Icon(
              Icons.phone_iphone_rounded,
              color: FlutterFlowTheme.of(context).onPrimaryContainer,
              size: 22.0,
            ),
            label: 'Изменить номер телефона',
            subId: 'sub_theme',
            subtitle: 'Сине-фиолетовый градиент',
          ),
        ),
      ],
    );
  }
}
