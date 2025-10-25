import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tutorial/blocs/product_bloc/product_bloc.dart';
import 'package:flutter_tutorial/data/data.dart';
import 'package:flutter_tutorial/widgets/card_item_widget.dart';
import 'package:flutter_tutorial/widgets/category_circular_widget.dart';
import 'package:get/get.dart';

import '../../controllers/product_controller.dart';
import '../../data/model/product_model.dart';
import '../../widgets/carousel_slider_widget.dart';
import '../../widgets/shimmer/product_card_shimmer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with AutomaticKeepAliveClientMixin {
  final StreamController<String> _streamController = StreamController<String>();

  final _productBloc = ProductBloc();
  final ProductController productController = Get.put(ProductController());

  @override
  void initState() {
    super.initState();
    productController.getProducts();
    _streamController.stream.listen((data) {
      print("Stream data => $data");
    });
    _productBloc.add(GetProductEvent());
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ecommerce"),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          CarouselSliderWidget(),
          Padding(
            padding: const EdgeInsets.only(top: 25.0, bottom: 15, left: 15),
            child: Text(
              "Category",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0, bottom: 20),
            child: SizedBox(
              width: double.infinity,
              height: 65,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (int i = 1; i <= 9; i++)
                    InkWell(
                        onTap: () {
                          _streamController.add(i.toString());
                        },
                        child: CategoryCircularWidget(i: i)),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10.0, bottom: 15, left: 15),
            child: Text(
              "Products",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          Expanded(child: Obx(
            () {
              if (productController.allProducts.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              } else {
                return GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10.0,
                  crossAxisSpacing: 10.0,
                  padding: const EdgeInsets.all(10.0),
                  children: [
                    for (int i = 0; i < productController.allProducts.length; i++)
                      CardItemWidget(
                        product: productController.allProducts[i],
                      ),
                  ],
                );
              }
            },
          )),
          // Expanded(
          //   child: BlocProvider(
          //     create: (_) => _productBloc,
          //     child: BlocListener<ProductBloc, ProductState>(
          //       listener: (context, state) {
          //         //
          //       },
          //       child: BlocBuilder<ProductBloc, ProductState>(
          //         builder: (context, state) {
          //           if (state is ProductLoading) {
          //             return productCardShimmer();
          //           } else if (state is ProductEmpty) {
          //             return const Center(child: Text("Empty Data!"));
          //           } else if (state is ProductLoadError) {
          //             return const Center(child: Text("Network Error :("));
          //           } else if (state is ProductLoaded) {
          //             return GridView.count(
          //               crossAxisCount: 2,
          //               mainAxisSpacing: 10.0,
          //               crossAxisSpacing: 10.0,
          //               padding: const EdgeInsets.all(10.0),
          //               children: [
          //                 for (int i = 0; i < products.length; i++)
          //                   CardItemWidget(
          //                     product: products[i],
          //                   ),
          //               ],
          //             );
          //           }
          //           return Container();
          //         },
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
