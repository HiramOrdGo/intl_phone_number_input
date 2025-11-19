import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/src/utils/style.dart';

/// Widget personalizado de radio button con control total sobre el diseño
class CustomRadioButton<T> extends StatelessWidget {
  /// Valor que representa este radio button
  final T value;

  /// Valor actualmente seleccionado del grupo
  final T? groupValue;

  /// Callback cuando se selecciona este radio button
  final ValueChanged<T?>? onChanged;

  /// Color del borde y punto cuando está seleccionado
  final Color? activeColor;

  /// Color del borde cuando NO está seleccionado
  final Color? inactiveColor;

  /// Grosor del borde del círculo
  final double borderWidth;

  /// Tamaño total del radio button
  final double size;

  /// Tamaño del punto interno cuando está seleccionado
  final double? innerDotSize;

  /// Si debe mostrar efecto de ondas al tocar
  final bool enableSplash;

  /// Radio del efecto splash
  final double? splashRadius;

  const CustomRadioButton({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.activeColor,
    this.inactiveColor,
    this.borderWidth = 1.0,
    this.size = 24.0,
    this.innerDotSize,
    this.enableSplash = true,
    this.splashRadius,
  });

  bool get _isSelected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final effectiveActiveColor = activeColor ?? Style.colors(context).bgPrimary;
    final effectiveInactiveColor = inactiveColor ?? Style.colors(context).grey400;
    final effectiveInnerDotSize = innerDotSize ?? (size * 0.5);
    final effectiveSplashRadius = splashRadius ?? (size * 0.8);

    Widget radioButton = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: _isSelected ? effectiveActiveColor : effectiveInactiveColor,
          width: borderWidth,
        ),
        color: Colors.transparent,
      ),
      child: _isSelected
          ? Center(
              child: Container(
                width: effectiveInnerDotSize,
                height: effectiveInnerDotSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: effectiveActiveColor,
                ),
              ),
            )
          : null,
    );

    if (!enableSplash) {
      return GestureDetector(
        onTap: onChanged != null ? () => onChanged!(value) : null,
        child: radioButton,
      );
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(size / 2),
        splashColor: effectiveActiveColor.withOpacity(0.1),
        highlightColor: effectiveActiveColor.withOpacity(0.05),
        radius: effectiveSplashRadius,
        onTap: onChanged != null ? () => onChanged!(value) : null,
        child: radioButton,
      ),
    );
  }
}

/// Widget que combina un radio button personalizado con texto y layout
class CustomRadioListTile<T> extends StatelessWidget {
  /// Valor que representa este radio button
  final T value;

  /// Valor actualmente seleccionado del grupo
  final T? groupValue;

  /// Callback cuando se selecciona este radio button
  final ValueChanged<T?>? onChanged;

  /// Estilo del texto (opcional)
  final TextStyle? titleStyle;

  /// Color del borde y punto cuando está seleccionado
  final Color? activeColor;

  /// Color del borde cuando NO está seleccionado
  final Color? inactiveColor;

  /// Grosor del borde del círculo
  final double borderWidth;

  /// Tamaño total del radio button
  final double radioSize;

  /// Tamaño del punto interno cuando está seleccionado
  final double? innerDotSize;

  /// Padding interno del tile
  final EdgeInsetsGeometry? contentPadding;

  /// Si el radio button va al inicio o al final
  final bool radioFirst;

  const CustomRadioListTile({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.titleStyle,
    this.activeColor,
    this.inactiveColor,
    this.borderWidth = 1.0,
    this.radioSize = 24.0,
    this.innerDotSize,
    this.contentPadding,
    this.radioFirst = false,
  });

  @override
  Widget build(BuildContext context) {
    final defaultTitleStyle = Theme.of(context).textTheme.bodyLarge;
    final effectiveTitleStyle = titleStyle ?? defaultTitleStyle;
    final effectivePadding = contentPadding ?? const EdgeInsets.symmetric(vertical: 12.0);

    final radioButton = CustomRadioButton<T>(
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      activeColor: activeColor,
      inactiveColor: inactiveColor,
      borderWidth: borderWidth,
      size: radioSize,
      innerDotSize: innerDotSize,
    );

    return InkWell(
      onTap: onChanged != null ? () => onChanged!(value) : null,
      child: Container(
        padding: effectivePadding,
        child: Row(
          children: radioFirst ? [radioButton, const SizedBox(width: 12)] : [const SizedBox(width: 12), radioButton],
        ),
      ),
    );
  }
}
