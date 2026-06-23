import '/flutter_flow/flutter_flow_audio_player.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'evening_sheet_model.dart';
export 'evening_sheet_model.dart';

class EveningSheetWidget extends StatefulWidget {
  const EveningSheetWidget({super.key});

  @override
  State<EveningSheetWidget> createState() => _EveningSheetWidgetState();
}

class _EveningSheetWidgetState extends State<EveningSheetWidget> {
  late EveningSheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EveningSheetModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 74.43,
      constraints: BoxConstraints(
        minWidth: double.infinity,
      ),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          FlutterFlowAudioPlayer(
            audio: Audio(
              'assets/audios/VMK_Studio_Muzyka_dlya_meditacii_Muzyka_dlya_relaksacii_Muzyka_dlya_sna_-_Perekhod_v_son_78955284_99kbps.mp3',
              metas: Metas(
                id: 'VMK_Studio_Muzyka_dlya_meditacii_Muzyka_dlya_relaksacii_Muzyka_dlya_sna_-_Perekhod_v_son_78955284_99kbps.mp3-dc545956',
                title: 'Спокойной ночи',
              ),
            ),
            titleTextStyle: FlutterFlowTheme.of(context).titleLarge.override(
                  font: GoogleFonts.manrope(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
            playbackDurationTextStyle: FlutterFlowTheme.of(context)
                .labelMedium
                .override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).labelMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelMedium.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).labelMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                ),
            fillColor: FlutterFlowTheme.of(context).secondaryBackground,
            playbackButtonColor: FlutterFlowTheme.of(context).primary,
            activeTrackColor: FlutterFlowTheme.of(context).primary,
            inactiveTrackColor: FlutterFlowTheme.of(context).secondaryText,
            elevation: 0.0,
            playInBackground: PlayInBackground.disabledRestoreOnForeground,
          ),
        ],
      ),
    );
  }
}
