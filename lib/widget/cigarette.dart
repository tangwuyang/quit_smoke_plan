import '../static/htimes.dart';

class Cigarette {
  final DateTime startDate;
  final double pricePerCigarette;
  final int dailyCigarettes;
  final String lang;

  double CigarettePerSecond;
  double moneyPerSecond;
  double toUp = 0;

  Cigarette({
    required this.startDate,
    required this.pricePerCigarette,
    required this.dailyCigarettes,
    required this.lang,
    required this.CigarettePerSecond,
    required this.moneyPerSecond,
  }) {
    CigarettePerSecond = dailyCigarettes / (24 * 60 * 60.0);
    moneyPerSecond = CigarettePerSecond * pricePerCigarette;
  }

  Duration calculatePassedTime() {
    DateTime now = DateTime.now();
    return now.difference(startDate);
  }

  double get getSavedMoney {
    return calculatePassedTime().inSeconds * moneyPerSecond;
  }

  double get getSavedCigarettes {
    return calculatePassedTime().inSeconds * CigarettePerSecond;
  }

  double get getDayPercentage {
    final now = DateTime.now();
    DateTime midnight = startDate.add(
      Duration(days: calculatePassedTime().inDays + 1),
    );
    return 100 - (midnight.difference(now).inSeconds * 100 / (24 * 60 * 60));
  }

  Map get upcomingEvent {
    Duration maDuration = calculatePassedTime();
    Map event;
    for (Map element in htimes) {
      if (element["time"].inSeconds > maDuration.inSeconds) {
        event = element;
        return event;
      }
    }
    return {"id": "15", "time": Duration(days: 365 * 100)};
  }

  List<int> get generateDayItem {
    List<int> dayList = [];

    for (
      int i = calculatePassedTime().inDays - 2;
      i < calculatePassedTime().inDays + 5;
      i++
    ) {
      if (i > 0) dayList.add(i);
    }
    for (int i = calculatePassedTime().inDays - 3; i < 0; i++) {
      dayList.add(i + 8);
    }

    return dayList;
  }
}