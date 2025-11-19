import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/src/models/country_model.dart';
import 'package:intl_phone_number_input/src/utils/test/test_helper.dart';
import 'package:intl_phone_number_input/src/utils/util.dart';

/// Creates a list of Countries with a search textfield that doesn't auto-navigate.
class CountrySearchListWidgetCustom extends StatefulWidget {
  final List<Country> countries;
  final InputDecoration? searchBoxDecoration;
  final String? locale;
  final ScrollController? scrollController;
  final bool autoFocus;
  final bool? showFlags;
  final bool? useEmoji;
  final bool hasDialCode;
  final Country? selectedCountry;
  final Function(Country) onCountrySelected;

  CountrySearchListWidgetCustom(
    this.countries,
    this.locale, {
    this.searchBoxDecoration,
    this.scrollController,
    this.showFlags,
    this.useEmoji,
    this.autoFocus = false,
    this.hasDialCode = true,
    this.selectedCountry,
    required this.onCountrySelected,
  });

  @override
  _CountrySearchListWidgetCustomState createState() => _CountrySearchListWidgetCustomState();
}

class _CountrySearchListWidgetCustomState extends State<CountrySearchListWidgetCustom> {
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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Country> _getFilteredAndSortedCountries(String query) {
    if (query.isEmpty) {
      return widget.countries;
    }

    return widget.countries.where((country) {
      final name = Utils.getCountryName(country, widget.locale)?.toLowerCase() ?? '';
      final dialCode = country.dialCode?.toLowerCase() ?? '';
      final alpha2Code = country.alpha2Code?.toLowerCase() ?? '';
      final queryLower = query.toLowerCase();

      return name.contains(queryLower) || dialCode.contains(queryLower) || alpha2Code.contains(queryLower);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search field
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            controller: _searchController,
            autofocus: widget.autoFocus,
            decoration: widget.searchBoxDecoration ??
                InputDecoration(
                  hintText: 'Search country',
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.clear),
                          onPressed: _clearQuery,
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
            onChanged: (value) {
              setState(() {
                filteredCountries = _getFilteredAndSortedCountries(value);
              });
            },
          ),
        ),
        // Countries list
        ...filteredCountries.map((country) {
          return DirectionalCountryListTileCustom(
            country: country,
            locale: widget.locale,
            showFlags: widget.showFlags ?? true,
            useEmoji: widget.useEmoji ?? false,
            hasDialCode: widget.hasDialCode,
            selectedCountry: widget.selectedCountry,
            onCountrySelected: widget.onCountrySelected,
          );
        }).toList(),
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

class DirectionalCountryListTileCustom extends StatelessWidget {
  final Country country;
  final String? locale;
  final bool showFlags;
  final bool useEmoji;
  final bool hasDialCode;
  final Country? selectedCountry;
  final Function(Country) onCountrySelected;

  DirectionalCountryListTileCustom({
    Key? key,
    required this.country,
    required this.locale,
    required this.showFlags,
    required this.useEmoji,
    required this.hasDialCode,
    this.selectedCountry,
    required this.onCountrySelected,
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
          Radio<String>(
            value: country.alpha2Code?.toLowerCase() ?? '',
            groupValue: selectedCountry?.alpha2Code?.toLowerCase(),
            onChanged: (String? value) {
              onCountrySelected(country);
            },
          ),
        ],
      ),
      onTap: () {
        onCountrySelected(country);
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
    if (country == null) return SizedBox.shrink();

    return Container(
      child: useEmoji!
          ? Text(
              Utils.generateFlagEmojiUnicode(country?.alpha2Code ?? ''),
              style: TextStyle(fontSize: 18),
            )
          : SizedBox.shrink(), // Simplificado sin flag image
    );
  }
}
