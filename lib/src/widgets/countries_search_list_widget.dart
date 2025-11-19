import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/src/models/country_model.dart';
import 'package:intl_phone_number_input/src/utils/style.dart';
import 'package:intl_phone_number_input/src/utils/test/test_helper.dart';
import 'package:intl_phone_number_input/src/utils/util.dart';
import 'package:intl_phone_number_input/src/widgets/custom_radio_button.dart';

/// Creates a list of Countries with a search textfield.
class CountrySearchListWidget extends StatefulWidget {
  final List<Country> countries;
  final InputDecoration? searchBoxDecoration;
  final String? locale;
  final ScrollController? scrollController;
  final bool autoFocus;
  final bool? showFlags;
  final bool? useEmoji;
  final bool hasDialCode;
  final String? nationalityCode;
  final Function(Country)? onCountrySelected;
  final String? languageCode;

  CountrySearchListWidget(
    this.countries,
    this.locale, {
    this.searchBoxDecoration,
    this.scrollController,
    this.showFlags,
    this.useEmoji,
    this.autoFocus = false,
    this.hasDialCode = true,
    this.nationalityCode,
    this.onCountrySelected,
    this.languageCode,
  });

  @override
  _CountrySearchListWidgetState createState() => _CountrySearchListWidgetState();
}

class _CountrySearchListWidgetState extends State<CountrySearchListWidget> {
  late TextEditingController _searchController = TextEditingController();
  late List<Country> filteredCountries;

  String get _query => _searchController.text.trim();

  void _clearQuery() {
    _searchController.clear();
    setState(() {
      filteredCountries = _getFilteredAndSortedCountries('');
    });
  }

  @override
  void initState() {
    final String value = _searchController.text.trim();
    filteredCountries = _getFilteredAndSortedCountries(value);
    super.initState();
  }

  List<Country> _getFilteredAndSortedCountries(String searchValue) {
    List<Country> filtered = Utils.filterCountries(
      countries: widget.countries,
      locale: widget.locale,
      value: searchValue,
    );

    // Países prioritarios en orden: MX, US, CO
    final priorityCodes = ['mx', 'us', 'co'];
    final List<Country> orderedCountries = [];

    // 1. Si hay un nationalityCode, ese va primero (prioridad máxima)
    Country? selectedCountry;
    if (widget.nationalityCode != null && widget.nationalityCode!.isNotEmpty) {
      final nationalityLower = widget.nationalityCode!.toLowerCase();
      final selectedIndex = filtered.indexWhere(
        (country) => country.alpha2Code?.toLowerCase() == nationalityLower,
      );

      if (selectedIndex != -1) {
        selectedCountry = filtered.removeAt(selectedIndex);
        orderedCountries.add(selectedCountry);
      }
    }

    // 2. Agregar los países prioritarios (MX, US, CO) que no sean el país seleccionado
    for (var code in priorityCodes) {
      // Si el país prioritario ya fue agregado como selectedCountry, saltarlo
      if (selectedCountry?.alpha2Code?.toLowerCase() == code) {
        continue;
      }

      final countryIndex = filtered.indexWhere(
        (country) => country.alpha2Code?.toLowerCase() == code,
      );

      if (countryIndex != -1) {
        final country = filtered.removeAt(countryIndex);
        orderedCountries.add(country);
      }
    }

    // 3. Insertar los países ordenados al inicio
    filtered.insertAll(0, orderedCountries);

    return filtered;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Returns [InputDecoration] of the search box
  InputDecoration getSearchBoxDecoration() {
    return widget.searchBoxDecoration ?? InputDecoration(labelText: 'Search by country name or dial code');
  }

  @override
  Widget build(BuildContext context) {
    if (widget.languageCode != null) {
      traslator.setLanguage(widget.languageCode!);
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          child: Stack(
            alignment: Alignment.centerRight,
            children: [
              TextField(
                controller: _searchController,
                onChanged: (value) {
                  final String value = _searchController.text.trim();
                  return setState(
                    /* () => filteredCountries = Utils.filterCountries(
                      countries: widget.countries,
                      locale: widget.locale,
                      value: value,
                    ), */

                    () => filteredCountries = _getFilteredAndSortedCountries(value),
                  );
                },
                decoration: InputDecoration(
                  hintText: traslator.search,
                  hintStyle: TextStyle(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFFC1C1C7) // inputsGeneralActivePlaceholder dark (gray200)
                        : const Color(0xFF3B3A40), // inputsGeneralActivePlaceholder light (gray700)
                    fontSize: 14, // fontSizeMd
                    fontWeight: FontWeight.normal,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4), // borderMd
                    borderSide: BorderSide(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFF3161F2) // blue500 dark
                          : const Color(0xFF3161F2), // blue500 light
                      width: 2.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4), // borderMd
                    borderSide: BorderSide(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFF3161F2) // blue500 dark
                          : const Color(0xFF3161F2), // blue500 light
                      width: 2.0,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                ),
              ),
              if (_query.isNotEmpty)
                Positioned(
                  right: 14, // spacing9
                  child: GestureDetector(
                    onTap: _clearQuery,
                    child: Container(
                      padding: EdgeInsets.all(1), // spacing1
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xFFC1C1C7) // inputsGeneralDefaultIconRight dark (gray200)
                            : const Color(0xFF3B3A40), // inputsGeneralDefaultIconRight light (gray700)
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.close_rounded,
                        size: 24.0,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xFF252525) // bgModal dark
                            : Colors.white, // bgModal light
                      ),
                    ),
                  ),
                ),
            ],
          ), /* TextFormField(
            key: Key(TestHelper.CountrySearchInputKeyValue),
            decoration: getSearchBoxDecoration(),
            controller: _searchController,
            autofocus: widget.autoFocus,
            onChanged: (value) {
              final String value = _searchController.text.trim();
              return setState(
                () => filteredCountries = Utils.filterCountries(
                  countries: widget.countries,
                  locale: widget.locale,
                  value: value,
                ),
              );
            },
          ), */
        ),
        Flexible(
            child: ListView.separated(
          controller: widget.scrollController,
          shrinkWrap: true,
          padding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
          itemCount: filteredCountries.length,
          separatorBuilder: (BuildContext context, int index) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 0),
              child: Divider(
                height: 25,
                thickness: 1,
                color: Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xFF3B3A40) // gray700 dark
                    : const Color(0xFFC1C1C7), // gray200 light
              ),
            );
          },
          itemBuilder: (BuildContext context, int index) {
            Country country = filteredCountries[index];

            return DirectionalCountryListTile(
              country: country,
              locale: widget.locale,
              showFlags: widget.showFlags!,
              useEmoji: widget.useEmoji!,
              hasDialCode: widget.hasDialCode,
              selectedCountry: widget.nationalityCode,
              onCountrySelected: widget.onCountrySelected,
            );
          },
        )),
      ],
    );
  }

  @override
  void setState(fn) {
    if (mounted) {
      super.setState(fn);
    }
  }
}

class DirectionalCountryListTile extends StatelessWidget {
  final Country country;
  final String? locale;
  final bool showFlags;
  final bool useEmoji;
  final bool hasDialCode;
  final String? selectedCountry;
  final Function(Country)? onCountrySelected;

  DirectionalCountryListTile({
    Key? key,
    required this.country,
    required this.locale,
    required this.showFlags,
    required this.useEmoji,
    required this.hasDialCode,
    this.selectedCountry,
    this.onCountrySelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: Key(TestHelper.countryItemKeyValue(country.alpha2Code)),
      leading: (showFlags ? _Flag(country: country, useEmoji: useEmoji) : null),
      title: Row(
        children: [
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: Utils.getCountryName(country, locale),
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white // text primary dark
                            : const Color(0xFF252528), // text primary light (gray800)
                      ),
                    ),
                    if (hasDialCode)
                      TextSpan(
                        text: ' ${country.dialCode ?? ''}',
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          fontSize: 16,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? const Color(0xFF969498) // text secondary dark (gray400)
                              : const Color(0xFF696870), // text secondary light (gray600)
                        ),
                      ),
                  ],
                ),
                textDirection: Directionality.of(context),
                textAlign: TextAlign.start,
              ),
            ),
          ),
          CustomRadioListTile<String>(
              value: country.alpha2Code?.toLowerCase() ?? '',
              groupValue: selectedCountry?.toLowerCase(),
              titleStyle: TextStyle(
                fontSize: Style.colors(context).primitives.fontSizeLg,
                fontWeight: FontWeight.w500,
                color: Style.colors(context).figma.titlesTitle700,
              ),
              contentPadding: EdgeInsets.symmetric(
                vertical: Style.colors(context).spacings.spacing6,
              ),
              radioSize: 30.0,
              borderWidth: 2.5,
              innerDotSize: 16.0,
              activeColor: Style.colors(context).bgPrimary,
              inactiveColor: Style.colors(context).grey400,
              onChanged: (String? value) {
                // Handle radio button selection
                if (onCountrySelected != null) {
                  onCountrySelected!(country);
                } else {
                  Navigator.of(context).pop(country);
                }
              })

          /* Radio<String>(
            value: country.alpha2Code?.toLowerCase() ?? '',
            groupValue: selectedCountry?.toLowerCase(),
            onChanged: (String? value) {
              // Handle radio button selection
              if (onCountrySelected != null) {
                onCountrySelected!(country);
              } else {
                Navigator.of(context).pop(country);
              }
            },
          ), */
        ],
      ),
      /*  subtitle: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(
          '${country.dialCode ?? ''}',
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.start,
        ),
      ), */
      onTap: () {
        if (onCountrySelected != null) {
          onCountrySelected!(country);
        } else {
          Navigator.of(context).pop(country);
        }
      },
    );
  }
}

class _Flag extends StatelessWidget {
  final Country? country;
  final bool? useEmoji;

  const _Flag({Key? key, this.country, this.useEmoji}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return country != null
        ? Container(
            child: useEmoji!
                ? Text(
                    Utils.generateFlagEmojiUnicode(country?.alpha2Code ?? ''),
                    style: Theme.of(context).textTheme.headlineSmall,
                  )
                : country?.flagUri != null
                    ? CircleAvatar(
                        backgroundImage: AssetImage(
                          country!.flagUri,
                          package: 'intl_phone_number_input',
                        ),
                      )
                    : SizedBox.shrink(),
          )
        : SizedBox.shrink();
  }
}
