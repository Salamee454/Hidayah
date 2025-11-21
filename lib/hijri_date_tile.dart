import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:muslim_pro_replica/provider/hijri_calender_provider.dart';
import 'package:provider/provider.dart';

class HijriDateTile extends StatefulWidget {
  const HijriDateTile({super.key});

  @override
  State<HijriDateTile> createState() => _HijriDateTileState();
}

class _HijriDateTileState extends State<HijriDateTile> {
  @override
  Widget build(BuildContext context) {
    final hijridate = context.watch<HijriCalenderProvider>().todays;
    return ListTile(
      leading: Icon(FontAwesomeIcons.bookQuran),
      title: Text(
        '${hijridate.hDay}/${hijridate.hMonth}/${hijridate.hYear} AH',
        style: Theme.of(
          context,
        ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        'Todays Date',
        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
