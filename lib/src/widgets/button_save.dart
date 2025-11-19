import 'package:flutter/material.dart';
import '../utils/style.dart';
import 'elevated_button_personalized.dart';

class OptionButtonSave extends StatelessWidget {
  const OptionButtonSave({super.key, this.state = ButtonState.enabled, required this.onPressed});

  final ButtonState state;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: Style.colors(context).spacings.spacing9,
      children: [
        Divider(
          height: 1.0,
          color: Style.colors(context).figma.sectionsDivider,
        ),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: Style.colors(context).spacings.spacing9,
          ),
          width: double.infinity,
          child: ElevatedButtonPersonalized(
            state: state,
            onPressed: onPressed,
          ),
        )
      ],
    );
  }
}
