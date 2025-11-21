import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:muslim_pro_replica/hijri_date_tile.dart';
import 'package:muslim_pro_replica/provider/calender_provider.dart';
import 'package:provider/provider.dart';

class IslamicCalenderScreen extends StatelessWidget {
  const IslamicCalenderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CalenderProvider>();
    final days = provider.days;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Islamic Calender',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium!.copyWith(color: Colors.white),
        ),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: provider.previousMonth,
                  icon: Icon(Icons.chevron_left),
                ),
                const SizedBox(width: 20),
                Text(
                  '${provider.currentMonth!.getLongMonthName()} ${provider.currentMonth!.hYear}',

                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 20),
                IconButton(
                  onPressed: provider.nextMonth,
                  icon: Icon(Icons.chevron_right),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'S',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'M',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'T',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'W',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'T',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'F',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'S',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                ),
                itemCount: provider.day.length,
                itemBuilder: (context, index) {
                  final date = provider.days[index];
                  final today = HijriCalendar.now();
                  bool isToday =
                      date.hDay == today.hDay &&
                      date.hMonth == today.hMonth &&
                      date.hYear == today.hYear;

                  return GestureDetector(
                    onTap: () {
                      provider.selectDate(date);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isToday ? Colors.orange : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${date.hDay.toString()}',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isToday ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Expanded(child: HijriDateTile()),
          ],
        ),
      ),
    );
  }
}
