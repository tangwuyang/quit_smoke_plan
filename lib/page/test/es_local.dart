import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:quit_smoke_plan/l10n/app_localizations.dart';

class EsLocal extends StatelessWidget {
  const EsLocal({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.helloWorld)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(AppLocalizations.of(context)!.greeting('tom')),

            Text(AppLocalizations.of(context)!.nWombats(0)),
            // Returns '1 wombat'
            Text(AppLocalizations.of(context)!.nWombats(1)),
            // Returns '5 wombats'
            Text(AppLocalizations.of(context)!.nWombats(5)),
            Text(AppLocalizations.of(context)!.nWombats.toString()),
            Text(AppLocalizations.of(context)!.pronoun('male')),
            // Returns 'she'
            Text(AppLocalizations.of(context)!.pronoun('female')),
            // Returns 'they'
            Text(AppLocalizations.of(context)!.pronoun('other')),
            Text(AppLocalizations.of(context)!.helloWorld2),
            Text(AppLocalizations.of(context)!.numberOfDataPoints(1100000)),
            Text(AppLocalizations.of(context)!.helloWorldOn(DateTime.now())),
            () {
              List<String> fruits = List<String>.from(
                jsonDecode(AppLocalizations.of(context)!.stringList),
              );
              return Text(fruits[0]);
            }(),
            // Add the following code
            Localizations.override(
              context: context,
              locale: const Locale('ja'),
              // Using a Builder to get the correct BuildContext.
              // Alternatively, you can create a new widget and Localizations.override
              // will pass the updated BuildContext to the new widget.
              child: Builder(
                builder: (context) {
                  // A toy example for an internationalized Material widget.
                  return CalendarDatePicker(
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1900),
                    lastDate: DateTime(2100),
                    onDateChanged: (value) {},
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
