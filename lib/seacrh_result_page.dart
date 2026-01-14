import 'package:car_selector/car.dart';
import 'package:car_selector/details_page.dart';
import 'package:car_selector/gemini_api.dart';
import 'package:flutter/material.dart';

class SearchResultPage extends StatefulWidget {
  final List<Car> carList;
  const SearchResultPage({super.key, required this.carList});

  @override
  State<SearchResultPage> createState() => _SearchResultPageState();
}

class _SearchResultPageState extends State<SearchResultPage> {
  final geminiApi = GeminiAPI();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Your Desired Cars"),
        centerTitle: true,
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // number of columns

          mainAxisSpacing: 4.0,

          crossAxisSpacing: 4.0,
        ),
        itemCount: widget.carList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () async {
              String? carDetails =
                  await geminiApi.getCarDetails(widget.carList[index].name);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailsPage(
                    car: carDetails!,
                    carName: widget.carList[index].name,
                  ),
                ),
              );
            },
            child: GridTile(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),

                      spreadRadius: 2,

                      blurRadius: 7,

                      offset: Offset(0, 3), // changes position of shadow
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    widget.carList[index].name,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
