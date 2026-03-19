import 'dart:convert';
import 'dart:io';
import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';
import 'package:quit_smoke_plan/common/local/local_storage.dart';
import 'package:quit_smoke_plan/page/HomePage.dart';

import '../common/config/config.dart';
import '../common/config/size_config.dart';
import '../static/currencies.dart';
import '../static/lang.dart';
import '../widget/snappable.dart';
import 'package:intl/intl.dart';
class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  List<String> reason = [];
  String? currentReason;
  String lang = "en";
  final myController = TextEditingController();
  final myController2 = TextEditingController();
  final myController3 = TextEditingController();
  double? pricePerCigarette;
  int? dailyCigarettes;
  int? index = 0;
  String? currency;
  final snapKey = GlobalKey<SnappableState>();
  late DateTime stopDate;

  bool starting = false;

  bool get _isFirstPage => index == 0;

  bool get _isLastPage => index == 2;

  Icon get _rightArrowIcon =>
      Icon(Icons.keyboard_arrow_right, size: getProportionateScreenWidth(32));

  Icon get _leftArrowIcon =>
      Icon(Icons.keyboard_arrow_left, size: getProportionateScreenWidth(32));

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
    stopDate = DateTime.now();
    super.initState();
  }

  _startNow() async {
    if (pricePerCigarette == null ||
        dailyCigarettes == null ||
        reason.isEmpty ||
        currency == null) {
      return false;
    }
    setState(() {
      starting = true;
    });
    snapKey.currentState?.snap();

    Future.delayed(Duration(seconds: 1), ()  {
      LocalStorage.saveString(Config.START_TIME, stopDate.toIso8601String());
      LocalStorage.saveDouble(Config.PRICE_PER_CIGARETTE, pricePerCigarette);
      LocalStorage.saveInt(Config.DAILY_CIGARETTES, dailyCigarettes);
      LocalStorage.saveString(Config.CURRENCY, currency);
      LocalStorage.saveString(Config.REASON, jsonEncode(reason));

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (BuildContext context) => Homepage()),
      );

      // String reason2 = await LocalStorage.get(Config.REASON);
      // print( 'hello2${reason2}');
    });
  }

  Widget router(BuildContext context, int i) {
    switch (i) {
      case 0:
        return Container(
          height: SizeConfig.screenHeight / 1.4,
          padding: EdgeInsets.all(25),
          child: Column(
            children: [
              Text(
                langs[lang]["welcome"]["welcometext"],
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
                textScaleFactor: 1,
              ),
              SizedBox(height: getProportionateScreenHeight(50)),
              Text(
                langs[lang]["welcome"]["tellreason"],
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: getProportionateScreenHeight(15)),
              TextField(
                controller: myController,
                textAlign: TextAlign.center,
                maxLines: 1,
                onChanged: (value) => currentReason = value,
                decoration: InputDecoration(
                  hintText: langs[lang]["welcome"]["reasonhint"],
                ),
              ),
              Column(
                children: [
                  TextButton(
                    onPressed: () {
                      if (currentReason?.trim() == "") {
                        return;
                      }
                      if (reason.contains(currentReason?.trim())) return;
                      reason.add(currentReason!.trim());
                      currentReason = "";
                      myController.clear();
                      setState(() {});
                    },
                    child: Text(
                      "\u{2795} ${langs[lang]["welcome"]["addtolist"]}",
                    ),
                  ),
                ],
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: reason
                        .map(
                          (e) => Row(
                            children: [
                              Text("${reason.indexOf(e) + 1}. "),
                              Expanded(
                                child: Text(
                                  e,
                                  style: TextStyle(
                                    fontSize: getProportionateScreenWidth(20),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
              SizedBox.shrink(),
            ],
          ),
        );

      case 1:
        return Container(
          padding: EdgeInsets.all(25),
          child: Column(
            children: [
              Text(
                langs[lang]["welcome"]["weneedtoknow"],
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: getProportionateScreenWidth(20),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: getProportionateScreenHeight(55)),
              TextFormField(
                controller: myController2,
                onChanged: (value) => dailyCigarettes = int.parse(value),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: new InputDecoration(
                  labelText: langs[lang]["welcome"]["howmanyperday"],
                  fillColor: Colors.white,
                  border: new OutlineInputBorder(
                    borderRadius: new BorderRadius.circular(25.0),
                    borderSide: new BorderSide(),
                  ),

                  //fillColor: Colors.green
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(15)),
              TextFormField(
                controller: myController3,
                onChanged: (value) => pricePerCigarette = double.parse(
                  value.replaceAll(",", "."),
                ),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: new InputDecoration(
                  labelText: langs[lang]["welcome"]["howmuchpercigcost"],
                  fillColor: Colors.white,
                  border: new OutlineInputBorder(
                    borderRadius: new BorderRadius.circular(25.0),
                    borderSide: new BorderSide(),
                  ),
                  //fillColor: Colors.green
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(15)),
              FittedBox(
                child: DropdownButton<String>(
                  value: currency ?? null,
                  hint: Text(
                    langs[lang]["welcome"]["choosecurrency"],
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: getProportionateScreenWidth(26),
                    ),
                  ),
                  items: currencyList.map((Map value) {
                    return DropdownMenuItem<String>(
                      value: value["symbol"],
                      child: Text("${value["name"]} ${value["symbol"]}"),
                    );
                  }).toList(),
                  onChanged: (p) {
                    currency = p;
                    setState(() {});
                  },
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(15)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text("${langs[lang]["settings"]["youstopped"]}"),
                      Text(
                        "${DateFormat.yMMMMEEEEd().format(stopDate)}\n${DateFormat.Hms().format(stopDate)}",
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  SizedBox(width: 10),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: OutlinedButton(
                      onPressed: () => _pickDate(context),
                      child: Text(langs[lang]["settings"]["change"]),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: Theme.of(context).primaryColor,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );

      case 2:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Snappable(
                key: snapKey,
                onSnapped: () {  },
                child: Image.asset("./assets/images/cigarette.png",
                    width: getProportionateScreenWidth(200),
                    height: getProportionateScreenWidth(200)),
              ),
              if (!starting)
                AvatarGlow(
                  glowColor: Colors.blue,
                  duration: Duration(milliseconds: 2000),
                  repeat: true,
                  child: ElevatedButton(
                    child: Text(langs[lang]["welcome"]["start"]),
                    onPressed: () => _startNow(),
                  ),
                ),
            ],
          ),
        );

    }


    return Container();
  }

  _pickDate(BuildContext context) async {
    DateTime? date = await showDatePicker(
      context: context,
      firstDate: DateTime(DateTime.now().year - 5),
      lastDate: DateTime.now(),
      initialDate: stopDate,
    );

    TimeOfDay? t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (date != null && t != null) {
      setState(() {
        stopDate = date;
        stopDate = stopDate.add(Duration(hours: t.hour, minutes: t.minute));
      });
    }
    print(stopDate);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      appBar: AppBar(),
      body: SizedBox(
        width: double.infinity,
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(color: Colors.red, child: router(context, index!)),
              Column(children: [_pageIndicators, _pageNavigation]),
            ],
          ),
        ),
      ),
    );
  }

  Widget get _pageIndicators => Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildpageindicator(0),
          SizedBox(width: 5),
          buildpageindicator(1),
          SizedBox(width: 5),
          buildpageindicator(2),
        ],
      ),
    ],
  );

  AnimatedContainer buildpageindicator(int i) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 100),
      width: index == i ? 15 : 10,
      height: 10,
      decoration: BoxDecoration(
        color: index == i ? Colors.blue : Colors.grey,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }

  Widget get _pageNavigation => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _isFirstPage
            ? SizedBox()
            : _makeNavigationButton(
                icon: _leftArrowIcon,
                action: _moveToPrevious,
              ),
        _isLastPage
            ? SizedBox()
            : _makeNavigationButton(
                icon: _rightArrowIcon,
                action: _moveToNextPage,
                isEnabled: _canMoveToNextScreen(),
              ),
      ],
    ),
  );

  Widget _makeNavigationButton({
    required Icon icon,
    required VoidCallback action,
    bool isEnabled = true,
  }) {
    return IconButton(
      color: Colors.blue,
      onPressed: isEnabled ? action : null,
      icon: icon,
    );
  }

  _moveToPrevious() {
    if (index == 0 || starting) return false;
    setState(() {
      index = index! - 1;
    });
  }

  _moveToNextPage() {
    if (index == 2 || starting) return false;
    setState(() {
      if (reason.isNotEmpty && index == 0 ||
          (index == 1 &&
              !(pricePerCigarette == null ||
                  dailyCigarettes == null ||
                  currency == null))) {
        index = index! + 1;
      }
    });
  }

  bool _canMoveToNextScreen() {
    if (_isLastPage) return false;

    switch (index) {
      case 0:
        return reason.isNotEmpty;
      case 1:
        return _hasCompletedConsumptionFields();
      default:
        return true;
    }
  }

  bool _hasCompletedConsumptionFields() {
    if (pricePerCigarette == null) return false;
    if (dailyCigarettes == null) return false;
    if (currency == null) return false;
    return true;
  }
}
