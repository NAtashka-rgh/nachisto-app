import '/components/settings_item/settings_item_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'settings_group_child2_model.dart';
export 'settings_group_child2_model.dart';

class SettingsGroupChild2Widget extends StatefulWidget {
  const SettingsGroupChild2Widget({super.key});

  @override
  State<SettingsGroupChild2Widget> createState() =>
      _SettingsGroupChild2WidgetState();
}

class _SettingsGroupChild2WidgetState extends State<SettingsGroupChild2Widget> {
  late SettingsGroupChild2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettingsGroupChild2Model());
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
            arrowId: 'arr1',
            hasSubtitle: true,
            icon: Icon(
              Icons.palette_rounded,
              color: FlutterFlowTheme.of(context).onPrimaryContainer,
              size: 22.0,
            ),
            label: 'Тема оформления',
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
            arrowId: 'arr2',
            hasSubtitle: true,
            icon: Icon(
              Icons.language_rounded,
              color: FlutterFlowTheme.of(context).onPrimaryContainer,
              size: 22.0,
            ),
            label: 'Язык',
            subId: 'sub_lang',
            subtitle: 'Русский',
          ),
        ),
      ],
    );
  }
}
