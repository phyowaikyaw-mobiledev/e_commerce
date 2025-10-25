import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/product_bloc/product_bloc.dart';
import '../../data/data.dart';
import '../../widgets/card_item_widget.dart';

class MoreProductScreen extends StatefulWidget {
  const MoreProductScreen({super.key});

  @override
  State<MoreProductScreen> createState() => _MoreProductScreenState();
}

class _MoreProductScreenState extends State<MoreProductScreen> with AutomaticKeepAliveClientMixin {
  final _productBloc = ProductBloc();

  @override
  void initState() {
    super.initState();
    _productBloc.add(GetProductEvent());
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("More Product"),
      ),
      body: BlocProvider(
        create: (_) => _productBloc,
        child: BlocListener<ProductBloc, ProductState>(
          listener: (context, state) {
            //
          },
          child: BlocBuilder<ProductBloc, ProductState>(
            builder: (context, state) {
              if (state is ProductLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is ProductEmpty) {
                return const Center(child: Text("Empty Data!"));
              } else if (state is ProductLoadError) {
                return const Center(child: Text("Network Error :("));
              } else if (state is ProductLoaded) {
                return GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10.0,
                  crossAxisSpacing: 10.0,
                  padding: const EdgeInsets.all(10.0),
                  children: [
                    for (int i = 0; i < products.length; i++)
                      CardItemWidget(
                        product: products[i],
                      ),
                  ],
                );
              }
              return Container();
            },
          ),
        ),
      ),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
