import 'package:shimmer/shimmer.dart';
import 'package:flutter/material.dart';

Widget productCardShimmer() {
  return GridView.count(
    crossAxisCount: 2,
    mainAxisSpacing: 10.0,
    crossAxisSpacing: 10.0,
    padding: const EdgeInsets.all(10.0),
    children: [
      for (int i = 0; i < 6; i++)
        Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 7,
                child: Stack(
                  children: [
                    Center(
                      child: Shimmer.fromColors(
                        period: Duration(milliseconds: 1100),
                        baseColor: Colors.grey[100]!,
                        highlightColor: Colors.white,
                        child: Container(
                          width: double.infinity,
                          height: 150,
                          color: Colors.grey[100],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 10,
                      right: 10,
                      child: Shimmer.fromColors(
                        period: Duration(milliseconds: 1000),
                        baseColor: Colors.grey,
                        highlightColor: Colors.white,
                        child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                            ),
                            child: Icon(Icons.add_shopping_cart, color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, top: 6, bottom: 6),
                child: Shimmer.fromColors(
                    period: Duration(milliseconds: 900),
                    baseColor: Colors.grey,
                    highlightColor: Colors.white,
                    child: Container(
                      decoration:
                          BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.all(Radius.circular(6))),
                      width: 150,
                      height: 10,
                    )),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, bottom: 3),
                child: Shimmer.fromColors(
                    period: Duration(milliseconds: 800),
                    baseColor: Colors.grey,
                    highlightColor: Colors.white,
                    child: Container(
                        decoration:
                            BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.all(Radius.circular(6))),
                        width: 120,
                        height: 7)),
              ),
            ],
          ),
        ),
    ],
  );
}
/*
Widget productCardShimmer() {
  return SizedBox(
    width: 200.0,
    height: 100.0,
    child: Shimmer.fromColors(
      baseColor: Colors.red,
      highlightColor: Colors.yellow,
      child: Text(
        'Shimmer',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 40.0,
          fontWeight:
          FontWeight.bold,
        ),
      ),
    ),
  );
}
*/
