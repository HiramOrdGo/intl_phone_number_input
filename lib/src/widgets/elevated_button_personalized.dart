import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/src/widgets/text.dart';
import '../utils/style.dart';
import 'loading_dots_animation.dart';

enum ButtonState {
  enabled,
  disabled,
  loading,
}

class ElevatedButtonPersonalized extends StatelessWidget {
  const ElevatedButtonPersonalized({
    super.key,
    required this.onPressed,
    this.state = ButtonState.enabled,
    this.title,
    this.isOutlined = false,
  });

  final VoidCallback? onPressed;
  final ButtonState state;
  final String? title;
  final bool isOutlined;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: _getButtonStyle(context),
      child: _buildButtonChild(context),
      onPressed: _getOnPressed(),
    );
  }

  ButtonStyle _getButtonStyle(BuildContext context) {
    if (isOutlined) {
      final borderColor = state == ButtonState.disabled
          ? Style.colors(context).figma.buttonPrimarioDisableBg
          : Style.colors(context).figma.buttonPrimarioDisableBg;

      return Style.BUTTON_NOT_RADIUS.copyWith(
        backgroundColor: WidgetStateProperty.all(Colors.transparent),
        minimumSize: WidgetStateProperty.all(const Size.fromHeight(58)),
        side: WidgetStateProperty.all(
          BorderSide(
            color: borderColor,
            width: 2,
          ),
        ),
      );
    }

    switch (state) {
      case ButtonState.disabled:
        return Style.BUTTON_NOT_RADIUS.copyWith(
          backgroundColor: WidgetStateProperty.all(
            Style.colors(context).figma.buttonPrimarioDisableBg,
          ),
          minimumSize: WidgetStateProperty.all(const Size.fromHeight(58)),
        );
      case ButtonState.loading:
      case ButtonState.enabled:
        return Style.BUTTON_NOT_RADIUS.copyWith(
          backgroundColor: WidgetStateProperty.all(
            Style.colors(context).figma.buttonPrimarioActiveBg,
          ),
          minimumSize: WidgetStateProperty.all(const Size.fromHeight(58)),
        );
    }
  }

  Widget _buildButtonChild(BuildContext context) {
    final Color textColor;

    if (isOutlined) {
      textColor = state == ButtonState.disabled
          ? Style.colors(context).figma.buttonPrimarioDisableBg
          : Style.colors(context).figma.buttonPrimarioDisableBg;
    } else {
      textColor = state == ButtonState.disabled
          ? Style.colors(context).figma.buttonPrimarioDisableLabel
          : Style.colors(context).figma.buttonPrimarioActiveLabel;
    }

    switch (state) {
      case ButtonState.loading:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            LoadingDotsAnimation(
              color: textColor,
              dotSize: 10.0,
              spacing: 10.0,
            ),
          ],
        );
      case ButtonState.disabled:
        return WText(
          title ?? traslator.save,
          style: TextStyle(
            fontSize: Style.colors(context).primitives.fontSizeLg,
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        );
      case ButtonState.enabled:
        return WText(
          title ?? traslator.save,
          style: TextStyle(
            fontSize: Style.colors(context).primitives.fontSizeLg,
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        );
    }
  }

  VoidCallback? _getOnPressed() {
    switch (state) {
      case ButtonState.disabled:
      case ButtonState.loading:
        return null;
      case ButtonState.enabled:
        return onPressed;
    }
  }
}
