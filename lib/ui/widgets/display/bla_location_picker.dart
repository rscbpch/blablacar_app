import 'package:blablacar_app/models/ride/location.dart';
import 'package:blablacar_app/services/locations_service.dart';
import 'package:blablacar_app/ui/theme/theme.dart';
import 'package:blablacar_app/ui/widgets/display/bla_divider.dart';
import 'package:blablacar_app/ui/widgets/inputs/bla_searchbar.dart';
import 'package:flutter/material.dart';

class BlaLocationPicker extends StatefulWidget {
  const BlaLocationPicker({super.key});

  @override
  State<BlaLocationPicker> createState() => _BlaLocationPickerState();
}

class _BlaLocationPickerState extends State<BlaLocationPicker> {
  final TextEditingController _controller = TextEditingController();
  List<Location> _filteredLocations = [];

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredLocations = [];
      } else {
        _filteredLocations = LocationsService.availableLocations.where(
          (loc) => loc.name.toLowerCase().startsWith(query.toLowerCase())
        ).toList();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BlaColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: BlaSpacings.m),
          child: Column(
            children: [
              BlaSearchBar(
                hint: 'Search a city',
                controller: _controller,
                onChanged: _onSearchChanged,
                onBackPressed: () => Navigator.of(context).pop(),
                onClearPressed: () {
                  _controller.clear();
                  _onSearchChanged('');
                },
              ),
              Expanded(
                child: _filteredLocations.isEmpty && _controller.text.isNotEmpty
                    ? Center(
                        child: Text(
                          'No result matched',
                          style: BlaTextStyles.body.copyWith(color: BlaColors.textLight),
                        ),
                      )
                    : ListView.separated(
                        itemCount: _filteredLocations.length,
                        separatorBuilder: (_, _) => const BlaDivider(),
                        itemBuilder: (context, index) =>
                            _buildLocationTile(_filteredLocations[index]),
                      ),
              ),
            ],
          ),
        )
      ),
    );
  }

  Widget _buildLocationTile(Location location) {
    return ListTile(
      title: Text(
        location.name,
        style: BlaTextStyles.body.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        location.country.name,
        style: BlaTextStyles.label.copyWith(color: BlaColors.neutralLighter)
      ),
      trailing: Icon(Icons.chevron_right, color: BlaColors.iconLight),
      onTap: () => Navigator.of(context).pop(location),
    );
  }
}
