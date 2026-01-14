import 'package:car_selector/car.dart';
import 'package:car_selector/gemini_api.dart';
import 'package:car_selector/seacrh_result_page.dart';
import 'package:car_selector/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dream Drive Finder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: CustomSplashScreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double budget = 0.0;
  bool hasSunroof = false;
  final geminiApi = GeminiAPI();
  bool vertical = false;
  final List<String> engineCc = <String>[
    "Select",
    '1.0-1.6 liters',
    '1.6-2.4 liters',
    '2.4-3.5 liters',
    '3.5-5.0 liters',
    '5.0-6.0 liters',
    '6.0-8.0 liters',
    '8.0-12.0 liters',
  ];
  final List<String> carType = <String>[
    "Select",
    'Sedan',
    'Hatchback',
    'SUV',
    'Crossover',
    'Coupe',
    'Convertible',
    'Wagon',
    'Minivan',
    'Truck'
  ];
  String selectedEngineCc = "Select";
  String selectedCarType = "Select";
  List<bool> _seatSelected = [false, false, true, false, false, false, false];
  List<bool> _transmissionSelected = [true, false];
  List<bool> _driveSelected = [true, false, false, false, false];

  int getSelectedDrive() {
    for (int i = 0; i < _driveSelected.length; i++) {
      if (_driveSelected[i]) {
        return i;
      }
    }

    return -1; // or some default value
  }

  String getSelectedDriveText() => _driveSelected.indexOf(true) != -1
      ? ['N/A', '4WD', 'AWD', 'FWD', 'RWD'][_driveSelected.indexOf(true)]
      : 'No drive selected';
  String getSelectedTransmission() {
    if (_transmissionSelected[0]) {
      return 'Auto';
    } else if (_transmissionSelected[1]) {
      return 'Manual';
    } else {
      return 'No transmission selected';
    }
  }

  String getSelectedSeat() => _seatSelected.indexOf(true) != -1
      ? ['2', '4', '5', '6', '7', '8', '9'][_seatSelected.indexOf(true)]
      : 'No seat selected';
  List<String> prompList = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Center(
          child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Column(
              children: [
                Text(
                  'Budget',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey[800],
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 5),
                TextField(
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    setState(() {
                      budget = double.tryParse(value) ?? 0.0;
                    });
                  },
                  decoration: InputDecoration(
                    labelText: 'Budget',
                    prefixText: '\$',
                  ),
                ),
                Text(
                  'Select Car Type',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey[800],
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 5),
                DropdownButton(
                  value: selectedCarType, // the currently selected value

                  onChanged: (newValue) {
                    setState(() {
                      selectedCarType = newValue!;
                    });
                  },

                  items: carType
                      .map((cc) => DropdownMenuItem(
                            value: cc,
                            child: Text(cc),
                          ))
                      .toList(),

                  isExpanded: true, // to take up the full width

                  elevation: 16, // to add a shadow

                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.red[500]), // to change the text color

                  icon:
                      Icon(Icons.arrow_downward), // to change the dropdown icon

                  underline: Container(
                      height: 2,
                      color: Colors.red[500]), // to change the underline color
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  'Select Engine Capacity',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey[800],
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 5),
                DropdownButton(
                  value: selectedEngineCc, // the currently selected value

                  onChanged: (newValue) {
                    setState(() {
                      selectedEngineCc = newValue!;
                    });
                  },

                  items: engineCc
                      .map((cc) => DropdownMenuItem(
                            value: cc,
                            child: Text(cc),
                          ))
                      .toList(),

                  isExpanded: true, // to take up the full width

                  elevation: 16, // to add a shadow

                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.red[500]), // to change the text color

                  icon:
                      Icon(Icons.arrow_downward), // to change the dropdown icon

                  underline: Container(
                      height: 2,
                      color: Colors.red[500]), // to change the underline color
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  'Select Seat Capacity',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey[800],
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                ToggleButtons(
                  isSelected: _seatSelected,
                  onPressed: (int index) {
                    setState(() {
                      for (int i = 0; i < _seatSelected.length; i++) {
                        _seatSelected[i] = i == index;
                      }
                    });
                  },
                  borderRadius: const BorderRadius.all(Radius.circular(8)),
                  selectedBorderColor: Colors.red[700],
                  selectedColor: Colors.white,
                  fillColor: Colors.red[200],
                  color: Colors.red[400],
                  children: [
                    Text('2'),
                    Text('4'),
                    Text('5'),
                    Text('6'),
                    Text('7'),
                    Text('8'),
                    Text('9'),
                  ],
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  'Transmission',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey[800],
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                ToggleButtons(
                  isSelected: _transmissionSelected,
                  onPressed: (int index) {
                    setState(() {
                      for (int i = 0; i < _transmissionSelected.length; i++) {
                        _transmissionSelected[i] = i == index;
                      }
                    });
                  },
                  borderRadius: const BorderRadius.all(Radius.circular(8)),
                  selectedBorderColor: Colors.red[700],
                  selectedColor: Colors.white,
                  fillColor: Colors.red[200],
                  color: Colors.red[400],
                  children: [
                    Text('Auto'),
                    Text('Manual'),
                  ],
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  'Drive Type',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey[800],
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                ToggleButtons(
                  isSelected: _driveSelected,
                  onPressed: (int index) {
                    setState(() {
                      for (int i = 0; i < _driveSelected.length; i++) {
                        _driveSelected[i] = i == index;
                      }
                    });
                  },
                  borderRadius: const BorderRadius.all(Radius.circular(8)),
                  selectedBorderColor: Colors.red[700],
                  selectedColor: Colors.white,
                  fillColor: Colors.red[200],
                  color: Colors.red[400],
                  children: [
                    Text('N/A'),
                    Text('4WD'),
                    Text('AWD'),
                    Text('FWD'),
                    Text('RWD'),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ],
        ),
      )),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          String driveValue = getSelectedDriveText();
          String transmissionValue = getSelectedTransmission();
          String seatValue = getSelectedSeat();
          prompList.add("$seatValue seater");
          if (driveValue != "N/A") {
            prompList.add("$driveValue");
          }
          prompList.add("$driveValue");
          prompList.add("$transmissionValue transmission");
          if (selectedEngineCc != "select") {
            prompList.add("$selectedEngineCc");
          }
          prompList.add("$selectedEngineCc");
          if (selectedCarType != "select") {
            prompList.add("$selectedCarType");
          }

          prompList.add("with budget $budget dollars");
          String prompString = prompList.join(',');

          List<Car> carList = await geminiApi.getCarSuggestions(prompString);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SearchResultPage(carList: carList),
            ),
          );
        },
        // tooltip: 'Increment',
        child: const Icon(Icons.search),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
