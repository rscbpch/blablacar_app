import 'package:blablacar_app/models/ride/location.dart';
import 'package:blablacar_app/models/ride_pref/ride_pref.dart';
import 'package:blablacar_app/ui/screens/ride_pref/widgets/ride_pref_input.dart';
import 'package:blablacar_app/ui/theme/theme.dart';
import 'package:blablacar_app/ui/widgets/actions/bla_button.dart';
import 'package:blablacar_app/ui/widgets/display/bla_divider.dart';
import 'package:blablacar_app/ui/widgets/display/bla_location_picker.dart';
import 'package:blablacar_app/utils/date_time_util.dart';
import 'package:flutter/material.dart';

class RidePrefForm extends StatefulWidget {
  final RidePref? initRidePref;

  const RidePrefForm({super.key, this.initRidePref});

  @override
  State<RidePrefForm> createState() => _RidePrefFormState();
}

class _RidePrefFormState extends State<RidePrefForm> {
  Location? departure;
  late DateTime departureDate;
  Location? arrival;
  late int requestedSeats;

  @override
  void initState() {
    super.initState();
    departure = widget.initRidePref?.departure;
    arrival = widget.initRidePref?.arrival;
    departureDate = widget.initRidePref?.departureDate ?? DateTime.now();
    requestedSeats = widget.initRidePref?.requestedSeats ?? 1;
  }

  void _swapLocations() {
    setState(() {
      final temp = departure;
      departure = arrival;
      arrival = temp;
    });
  }

  Future<void> _pickLocation({required bool isDeparture}) async {
    final location = await Navigator.of(context).push<Location>(MaterialPageRoute(builder: (_) => const BlaLocationPicker()));
    if (location != null) {
      setState(() {
        if (isDeparture) {
          departure = location;
        } else {
          arrival = location;
        }
      });
    }
  }

  String get departureDateLabel {
    final now = DateTime.now();
    if (departureDate.year == now.year && departureDate.month == now.month && departureDate.day == now.day) {
      return 'Today';
    }
    return DateTimeUtils.formatDateTime(departureDate);
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.all(BlaSpacings.m),
            child: Column(
              children: [
                RidePrefInput(
                  icon: Icons.adjust,
                  label: departure?.name ?? 'Leaving from',
                  isPlaceholder: departure == null,
                  onPressed: () => _pickLocation(isDeparture: true),
                  onRightIconPressed: (departure != null || arrival != null) ? _swapLocations : null,
                ),
                const BlaDivider(),
                RidePrefInput(
                  icon: Icons.adjust,
                  label: arrival?.name ?? 'Going to',
                  isPlaceholder: arrival == null,
                  onPressed: () => _pickLocation(isDeparture: false)
                ),
                const BlaDivider(),
                RidePrefInput(
                  icon: Icons.calendar_month,
                  label: departureDateLabel,
                  onPressed: () {}
                ),
                const BlaDivider(),
                RidePrefInput(
                  icon: Icons.person_2_outlined,
                  label: '$requestedSeats',
                  onPressed: () {}
                ),
              ],
            ),
          ),
          BlaButton(
            type: (departure != null && arrival != null) ? ButtonType.primary : ButtonType.secondary,
            title: 'Search',
            borderRadius: (departure != null && arrival != null) ? 0 : 16,
            onPressed: (departure != null && arrival != null)
              ? () {}
              : () {},
          ),
        ],
      ),
    );
  }
}
