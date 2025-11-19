import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/src/models/country_model.dart';
import 'package:intl_phone_number_input/src/providers/country_provider.dart';
import 'package:intl_phone_number_input/src/utils/selector_config.dart';
import 'package:intl_phone_number_input/src/utils/style.dart';
import 'package:intl_phone_number_input/src/utils/test/test_helper.dart';
import 'package:intl_phone_number_input/src/widgets/countries_search_list_widget.dart';
import 'package:intl_phone_number_input/src/widgets/input_widget.dart';
import 'package:intl_phone_number_input/src/widgets/item.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl_phone_number_input/src/widgets/modal_bottom_sheet_container.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'button_save.dart';
import 'elevated_button_personalized.dart';

/// [ModalSelectorContry]
class ModalSelectorContry extends StatelessWidget {
  final List<Country> countries;
  final Country? country;
  final SelectorConfig selectorConfig;
  final TextStyle? selectorTextStyle;
  final InputDecoration? searchBoxDecoration;
  final bool autoFocusSearchField;
  final String? locale;
  final bool isEnabled;
  final bool isScrollControlled;
  final String? languageCode;

  final ValueChanged<Country?> onCountryChanged;

  const ModalSelectorContry({
    Key? key,
    required this.countries,
    required this.country,
    required this.selectorConfig,
    required this.selectorTextStyle,
    required this.searchBoxDecoration,
    required this.autoFocusSearchField,
    required this.locale,
    required this.onCountryChanged,
    required this.isEnabled,
    required this.isScrollControlled,
    this.languageCode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return selectorConfig.selectorType == PhoneInputSelectorType.DROPDOWN
        ? countries.isNotEmpty && countries.length > 1
            ? DropdownButtonHideUnderline(
                child: DropdownButton<Country>(
                  key: Key(TestHelper.DropdownButtonKeyValue),
                  hint: Item(
                    country: country,
                    showFlag: selectorConfig.showFlags,
                    useEmoji: selectorConfig.useEmoji,
                    leadingPadding: selectorConfig.leadingPadding,
                    trailingSpace: selectorConfig.trailingSpace,
                    textStyle: selectorTextStyle,
                  ),
                  value: country,
                  items: mapCountryToDropdownItem(countries),
                  onChanged: isEnabled ? onCountryChanged : null,
                ),
              )
            : Item(
                country: country,
                showFlag: selectorConfig.showFlags,
                useEmoji: selectorConfig.useEmoji,
                leadingPadding: selectorConfig.leadingPadding,
                trailingSpace: selectorConfig.trailingSpace,
                textStyle: selectorTextStyle,
              )
        : MaterialButton(
            key: Key(TestHelper.DropdownButtonKeyValue),
            padding: EdgeInsets.zero,
            minWidth: 0,
            onPressed: countries.isNotEmpty && countries.length > 1 && isEnabled
                ? () async {
                    Country? selected;
                    if (selectorConfig.selectorType == PhoneInputSelectorType.BOTTOM_SHEET) {
                      selected = await showCountrySelectorBottomSheet(context, countries, languageCode);
                    } else {
                      selected = await showCountrySelectorDialog(context, countries);
                    }

                    if (selected != null) {
                      onCountryChanged(selected);
                    }
                  }
                : null,
            child: Padding(
              padding: const EdgeInsets.only(left: 14.0),
              child: Row(
                children: [
                  Item(
                    country: country,
                    showFlag: selectorConfig.showFlags,
                    useEmoji: selectorConfig.useEmoji,
                    leadingPadding: selectorConfig.leadingPadding,
                    trailingSpace: selectorConfig.trailingSpace,
                    textStyle: selectorTextStyle,
                  ),
                  /* Icon(Icons.arrow_drop_down, size: 24), */
                  SvgPicture.asset(
                    'assets/icons/arrow.svg',
                    width: 22,
                    height: 22,
                  )
                ],
              ),
            ),
          );
  }

  /// Converts the list [countries] to `DropdownMenuItem`
  List<DropdownMenuItem<Country>> mapCountryToDropdownItem(List<Country> countries) {
    return countries.map((country) {
      return DropdownMenuItem<Country>(
        value: country,
        child: Item(
          key: Key(TestHelper.countryItemKeyValue(country.alpha2Code)),
          country: country,
          showFlag: selectorConfig.showFlags,
          useEmoji: selectorConfig.useEmoji,
          textStyle: selectorTextStyle,
          withCountryNames: false,
          trailingSpace: selectorConfig.trailingSpace,
        ),
      );
    }).toList();
  }

  /// shows a Dialog with list [countries] if the [PhoneInputSelectorType.DIALOG] is selected
  Future<Country?> showCountrySelectorDialog(BuildContext inheritedContext, List<Country> countries) {
    return showDialog(
      context: inheritedContext,
      barrierDismissible: true,
      builder: (BuildContext context) => AlertDialog(
        content: Directionality(
          textDirection: Directionality.of(inheritedContext),
          child: Container(
            width: double.maxFinite,
            child: CountrySearchListWidget(
              countries,
              locale,
              searchBoxDecoration: searchBoxDecoration,
              showFlags: selectorConfig.showFlags,
              useEmoji: selectorConfig.useEmoji,
              autoFocus: autoFocusSearchField,
            ),
          ),
        ),
      ),
    );
  }

  /// shows a Dialog with list [countries] if the [PhoneInputSelectorType.BOTTOM_SHEET] is selected
  Future<Country?> showCountrySelectorBottomSheet(BuildContext inheritedContext, List<Country> countries,
      [String? languageCode]) {
    Country? selectedCountry = country;

    if (languageCode != null) {
      traslator.setLanguage(languageCode);
    }

    return showMaterialModalBottomSheet<Country>(
      context: inheritedContext,
      duration: const Duration(milliseconds: 400),
      bounce: true,
      enableDrag: true,
      barrierColor: Colors.black.withOpacity(0.6),
      settings: RouteSettings(name: 'modal_bottom_sheet_country_selector'),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => WModalBottomSheetContainer(
          title: traslator.selectCountry,
          height: 0.7,
          child: Column(
            children: [
              // Contenido scrolleable
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                  child: SingleChildScrollView(
                    controller: ScrollController(),
                    child: CountrySearchListWidget(
                      countries,
                      locale,
                      searchBoxDecoration: searchBoxDecoration,
                      scrollController: ScrollController(),
                      showFlags: selectorConfig.showFlags,
                      useEmoji: selectorConfig.useEmoji,
                      autoFocus: autoFocusSearchField,
                      nationalityCode: selectedCountry?.alpha2Code,
                      onCountrySelected: (Country newSelectedCountry) {
                        setState(() {
                          selectedCountry = newSelectedCountry;
                        });
                      },
                    ),
                  ),
                ),
              ),
              // Botón fijo en la parte inferior
              Container(
                width: double.infinity,
                /* decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF252525) : Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: Offset(0, -2),
                    ),
                  ],
                ), */
                child: OptionButtonSave(
                  state: selectedCountry != null ? ButtonState.enabled : ButtonState.disabled,
                  onPressed: () {
                    Navigator.pop(context, selectedCountry);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Static method to show country selector bottom sheet as a reusable dependency
  /// Returns the selected Country or null if dismissed
  /// Automatically loads all countries internally - no need to pass countries list
  static Future<Country?> showCountrySelector({
    required BuildContext context,
    String? nationalityCode,
    List<String>? countryCodes, // Optional filter for specific countries
    String? locale,
    InputDecoration? searchBoxDecoration,
    bool showFlags = true,
    bool useEmoji = false,
    bool autoFocusSearchField = true,
    String title = 'Select Country',
    double height = 0.7,
  }) async {
    // Load countries internally using CountryProvider
    final List<Country> countries = CountryProvider.getCountriesData(countries: countryCodes);

    // Find initial selected country based on nationalityCode
    Country? selectedCountry = nationalityCode != null
        ? countries.firstWhere((country) => country.alpha2Code?.toLowerCase() == nationalityCode.toLowerCase(),
            orElse: () => countries.first)
        : null;

    final Country? result = await showMaterialModalBottomSheet<Country>(
      context: context,
      duration: const Duration(milliseconds: 400),
      bounce: true,
      enableDrag: true,
      barrierColor: Colors.black.withOpacity(0.6),
      settings: const RouteSettings(name: 'modal_bottom_sheet_country_selector'),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => SafeArea(
          top: false,
          child: WModalBottomSheetContainer(
            title: title,
            height: height,
            child: Padding(
              padding: EdgeInsets.only(bottom: Style.colors(context).spacings.spacing9),
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                      child: SingleChildScrollView(
                        controller: ScrollController(),
                        child: CountrySearchListWidget(
                          nationalityCode: selectedCountry?.alpha2Code,
                          countries,
                          locale,
                          searchBoxDecoration: searchBoxDecoration,
                          scrollController: ScrollController(),
                          showFlags: showFlags,
                          useEmoji: useEmoji,
                          autoFocus: autoFocusSearchField,
                          hasDialCode: false,
                          onCountrySelected: (Country newSelectedCountry) {
                            setState(() {
                              selectedCountry = newSelectedCountry;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    /*  decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF252525) : Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: Offset(0, -2),
                        ),
                      ],
                    ), */
                    child: OptionButtonSave(
                      state: selectedCountry != null ? ButtonState.enabled : ButtonState.disabled,
                      onPressed: () {
                        Navigator.pop(context, selectedCountry);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    return result;
  }
}
