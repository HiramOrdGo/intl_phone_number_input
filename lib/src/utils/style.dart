import 'package:flutter/material.dart';

class Style {
  static StyleColors colors(BuildContext context) {
    return StyleColors(context);
  }

  static final ButtonStyle BUTTON_NOT_RADIUS = ElevatedButton.styleFrom(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(4),
    ),
  );

  static bool isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }
}

class StyleColors {
  final BuildContext context;

  StyleColors(this.context);

  ThemeSpacing get spacings => ThemeSpacing();
  ThemePrimitives get primitives => ThemePrimitives();
  StyleFigma get figma => StyleFigma(context);

  // Colores principales basados en el theme
  Color get bgPrimary =>
      Style.isDark(context) ? const Color.fromARGB(255, 229, 0, 114) : const Color.fromARGB(255, 229, 0, 114);
  Color get bgSecondary => Style.isDark(context) ? const Color(0xFFAB9BE0) : const Color(0xFF6850A4);
  Color get white => Style.isDark(context) ? const Color(0xFFDDDDDD) : const Color(0xFFFFFFFF);
  Color get black => Style.isDark(context) ? const Color(0xFF000000) : const Color(0xFF000000);
  Color get textMain => Style.isDark(context) ? const Color(0xFFDDDDDD) : const Color(0xFF1A1A1A);
  Color get background => Style.isDark(context) ? const Color(0xFF000000) : const Color(0xFFFFFFFF);
  Color get inputsGeneralIconRight => Style.isDark(context) ? const Color(0xFFE4E4E6) : const Color(0xFF3B3A40);
  // Colores grises
  Color get grey40 => Style.isDark(context) ? const Color(0xFF0A0A0A) : const Color(0xFFF5F5F5);
  Color get grey100 => Style.isDark(context) ? const Color(0xFF161616) : const Color(0xFFE4E4E4);
  Color get grey200 => Style.isDark(context) ? const Color(0xFF2C2C2C) : const Color(0xFFCCCCCC);
  Color get grey400 => Style.isDark(context) ? const Color(0xFF5A5A5A) : const Color(0xFF9B9B9B);
  Color get grey600 => Style.isDark(context) ? const Color(0xFF868686) : const Color(0xFF626262);
  Color get grey800 => Style.isDark(context) ? const Color(0xFFB4B4B4) : const Color(0xFF323232);

  // Colores semánticos
  Color get bgSuccess => Style.isDark(context) ? const Color(0xFF64DC7E) : const Color(0xFF1C8207);
  Color get bgError => Style.isDark(context) ? const Color(0xFFD72F51) : const Color(0xFFDC3545);
  Color get bgAlert => Style.isDark(context) ? const Color(0xFFF9A230) : const Color(0xFFFFC107);
  Color get bgInfo => Style.isDark(context) ? const Color(0xFF069CDD) : const Color(0xFF0DCAF0);
}

class ThemeSpacing {
  final double spacing0 = 0;
  final double spacing3 = 3;
  final double spacing4 = 4;
  final double spacing6 = 6;
  final double spacing9 = 14;
  final double spacing10 = 16;
}

class ThemePrimitives {
  final double fontSizeXs = 12;
  final double fontSizeSm = 14;
  final double fontSizeMd = 14;
  final double fontSizeLg = 16;
  final double fontSizeXl = 18;
}

class ThemeBorders {
  final double borderXs = 2;
  final double borderSm = 4;
  final double borderMd = 6;
  final double borderLg = 8;
  final double borderXl = 12;
}

class StyleFigma {
  final BuildContext context;

  StyleFigma(this.context);

  // Acceso a los colores base
  StyleColors get _colors => Style.colors(context);

  // Colores del botón primario
  Color get buttonPrimarioActiveBg => _colors.bgPrimary;
  Color get buttonPrimarioActiveLabel => _colors.white;
  Color get buttonPrimarioDisableBg => _colors.grey200;
  Color get buttonPrimarioDisableLabel => _colors.grey400;

  // Colores de texto y títulos
  Color get titlesTitle700 => _colors.textMain;
  Color get textSecondary => _colors.grey600;
  Color get textTertiary => _colors.grey400;

  // Colores de input
  Color get inputsGeneralActiveBorder => _colors.bgPrimary;
  Color get inputsGeneralDefaultBorder => _colors.grey400;
  Color get inputsGeneralErrorBorder => _colors.bgError;

  // Otros colores de UI
  Color get sectionsDivider => _colors.grey200;
  Color get surfaceElevated => Style.isDark(context) ? _colors.grey100 : _colors.white;
  Color get surfaceDefault => _colors.background;
}

class SimpleTranslator {
  static SimpleTranslator? _instance;
  static SimpleTranslator get instance => _instance ??= SimpleTranslator._();

  SimpleTranslator._();

  Map<String, Map<String, String>> _translations = {
    'es': {
      'apply': 'Aplicar',
      'cancel': 'Cancelar',
      'save': 'Guardar',
      'accept': 'Aceptar',
      'search': 'Buscar',
      'close': 'Cerrar',
      'selectCountry': 'Seleccionar país',
      'telephoneCodes': 'Claves telefonicas',
    },
    'en': {
      'apply': 'Apply',
      'cancel': 'Cancel',
      'save': 'Save',
      'accept': 'Accept',
      'search': 'Search',
      'close': 'Close',
      'selectCountry': 'Select Country',
      'telephoneCodes': 'Telephone Codes',
    }
  };

  String _currentLanguage = 'es';

  // Método para actualizar las traducciones desde la app principal
  void updateTranslations(Map<String, Map<String, String>> translations) {
    _translations = translations;
  }

  // Método para cambiar idioma
  void setLanguage(String languageCode) {
    _currentLanguage = languageCode;
  }

  // Método helper para obtener traducción
  String _translate(String key) {
    return _translations[_currentLanguage]?[key] ?? _translations['es']?[key] ?? key;
  }

  // Getters de traducciones
  String get apply => _translate('apply');
  String get cancel => _translate('cancel');
  String get save => _translate('save');
  String get accept => _translate('accept');
  String get search => _translate('search');
  String get close => _translate('close');
  String get selectCountry => _translate('selectCountry');
  String get telephoneCodes => _translate('telephoneCodes');
}

final traslator = SimpleTranslator.instance;
