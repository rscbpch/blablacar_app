import 'package:blablacar_app/models/ride_pref/ride_pref.dart';
import 'package:blablacar_app/services/ride_pref_service.dart';
import 'package:blablacar_app/ui/screens/ride_pref/widgets/ride_pref_form.dart';
import 'package:blablacar_app/ui/screens/ride_pref/widgets/ride_pref_history_tile.dart';
import 'package:blablacar_app/ui/theme/theme.dart';
import 'package:flutter/material.dart';

const String blablaHomeImagePath = 'assets/images/blabla_home.png';

class RidePrefScreen extends StatefulWidget {
  const RidePrefScreen({super.key});

  @override
  State<RidePrefScreen> createState() => _RidePrefScreenState();
}

class _RidePrefScreenState extends State<RidePrefScreen> {
  void onRidePrefSelected(RidePref ridePref) {
    // 1 - Navigate to the rides screen (with a buttom to top animation)
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BlaColors.white,
      body: Stack(children: [_buildBackground(), _buildForground()]),
    );
  }

  Widget _buildBackground() {
    return SizedBox(
      width: double.infinity,
      height: 340,
      child: Image.asset(
        blablaHomeImagePath,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildForground() {
    final topPadding = MediaQuery.of(context).padding.top;

    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: topPadding + 16),
          SizedBox(
            width: 250,
            child: Text(
              'Your pick of rides at low prices',
              style: BlaTextStyles.heading.copyWith(
                color: BlaColors.white,
                fontWeight: FontWeight.w500,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 100),
          Container(
            margin: EdgeInsets.symmetric(horizontal: BlaSpacings.xxl),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                RidePrefForm(),
                SizedBox(height: BlaSpacings.m),
                _buildRideHistory(),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildRideHistory() {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        shrinkWrap: true,
        physics: AlwaysScrollableScrollPhysics(),
        itemCount: RidePrefService.ridePrefsHistory.length,
        itemBuilder: (ctx, index) =>
            RidePrefHistoryTile(ridePref: RidePrefService.ridePrefsHistory[index], onTap: () => onRidePrefSelected(RidePrefService.ridePrefsHistory[index])),
      ),
    );
  }
}