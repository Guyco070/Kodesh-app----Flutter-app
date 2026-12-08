import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kodesh_app/models/event.dart';
import 'package:kodesh_app/models/holiday.dart';
import 'package:kodesh_app/providers/events.dart';
import 'package:kodesh_app/screens/tefilot/adlakat_nerot_chanukah.dart';
import 'package:kodesh_app/widgets/date_with_time_left.dart';
import 'package:kodesh_app/widgets/events_widgets/holiday_widget/fast_times_section.dart';
import 'package:kodesh_app/api/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class HolidayWidget extends StatelessWidget {
  const HolidayWidget({super.key, required this.data});
  final Event data;

  @override
  Widget build(BuildContext context) {
    AppLocalizations appLocalizations = AppLocalizations.of(context)!;
    bool isHebrewDate = Provider.of<Events>(context).isHebrewDate;
    final holiday = data;

    return Column(
      children: [
        if ((data.titleOrig != null && data.titleOrig!.contains("(CH''M)")) ||
            data.title.contains("(CH''M)")) ...{
          // Chole Mohed - no need for tefilin
          Text(
            appLocalizations.noTefilin,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 15),
        },
        if (holiday is Holiday && holiday.isFast)
          FastTimesSection(data: holiday, isHebrewDate: isHebrewDate)
        else ...[
          if (data.entryDate != null)
            entryDateFix(context, appLocalizations, isHebrewDate),
          if (data.releaseDate != null)
            ListTile(
              title: Text(DateFormat('HH:mm').format(data.releaseDate!)),
              subtitle: Text(appLocalizations.departureAndHavdalah),
              trailing: DateWithTimeLeft(
                date: data.releaseDate!,
                hebrewDate: isHebrewDate ? data.releaseHebrewDate : null,
              ),
              leading: const Icon(Icons.wine_bar),
            ),
        ],
      ],
    );
  }

  ListTile entryDateFix(
    BuildContext context,
    AppLocalizations appLocalizations,
    bool isHebrewDate,
  ) {
    final holiday = data;
    final bool isChanukah = holiday is Holiday && holiday.isChanukah;
    // On Hanukkah days, tapping the candle lighting row opens the
    // Hanukkah candle lighting screen.
    final VoidCallback? onTap =
        isChanukah
            ? () =>
                Navigator.of(context).pushNamed(AdlakatNerotChanukah.routeName)
            : null;

    String time = DateFormat('HH:mm').format(data.entryDate!);
    if (time == '00:00') {
      return ListTile(
        onTap: onTap,
        title: Text(
          (data.entryHebrewDate != null && isHebrewDate)
              ? data.entryHebrewDate!
              : DateFormat('dd/MM/yyyy').format(data.entryDate!),
        ),

        trailing: DateWithTimeLeft(
          date: data.entryDate!,
          isWithDate: false,
          hebrewDate: isHebrewDate ? data.entryHebrewDate : null,
        ),
        subtitle: Text(appLocalizations.eventDay),
        leading: const Icon(Icons.event),
      );
    }
    return ListTile(
      onTap: onTap,
      title: Text(time),
      subtitle: Text(appLocalizations.entryAndLightingCandles),
      trailing: DateWithTimeLeft(
        date: data.entryDate!,
        hebrewDate: isHebrewDate ? data.entryHebrewDate : null,
      ),
      leading: const Icon(Icons.fireplace_outlined),
    );
  }
}
