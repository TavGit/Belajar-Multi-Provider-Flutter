import 'package:belajar_multi_provider/models/cart.dart';
import 'package:belajar_multi_provider/models/checkout.dart';
import 'package:belajar_multi_provider/models/saldo.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<Saldo>(create: (context) => Saldo()),
        ChangeNotifierProvider<Checkout>(create: (context) => Checkout()),
        ChangeNotifierProvider<Cart>(create: (context) => Cart()),
      ],
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text("Multi Provider", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.blueAccent,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Consumer<Saldo>(
                      builder:
                          (context, value, child) => Text(
                            "Saldo Anda: ${value.balance.toString()}",
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Row(
                      children: [
                        Icon(Icons.shopping_cart, size: 30),
                        SizedBox(width: 5),
                        Consumer<Cart>(
                          builder:
                              (context, value, child) => Text(
                                "Total Keranjang: ${value.cart.toString()} ",
                                style: TextStyle(fontSize: 25),
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Card(
                margin: EdgeInsets.all(20),
                color: Colors.amber[200],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 20,
                shadowColor: Colors.black,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Image.asset("images/nanas.jpg"),
                      Container(
                        width: 400,
                        height: 240,
                        color: Colors.teal[50],
                        child: Padding(
                          padding: const EdgeInsets.only(top: 30, left: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Buah Nanas",
                                style: TextStyle(
                                  fontSize: 25,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 3),
                              Text(
                                "Harga 5.000",
                                style: TextStyle(
                                  fontSize: 25,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 3),
                              Consumer<Checkout>(
                                builder:
                                    (context, value, child) => Text(
                                      "Total dibeli: ${value.quantity.toString()}",
                                      style: TextStyle(
                                        fontSize: 25,
                                        color: Colors.black,
                                      ),
                                    ),
                              ),
                              SizedBox(height: 40),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Consumer<Cart>(
                                    builder:
                                        (
                                          context,
                                          value,
                                          child,
                                        ) => ElevatedButton.icon(
                                          onPressed: () {
                                            if (value.cart < 1) {
                                              value.cart += 1;
                                              print(
                                                "Item ditambah ke keranjang",
                                              );
                                            } else if (value.cart >= 1) {
                                              null;
                                              print(
                                                "Item dikeranjang tidak boleh lebih dari 1",
                                              );
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    "Item dikeranjang tidak boleh lebih dari 1",
                                                    style: TextStyle(
                                                      fontSize: 17,
                                                    ),
                                                  ),
                                                  backgroundColor:
                                                      Colors.red[700],
                                                  showCloseIcon: true,
                                                  dismissDirection:
                                                      DismissDirection
                                                          .horizontal,
                                                  behavior:
                                                      SnackBarBehavior.floating,
                                                  duration: Duration(
                                                    seconds: 3,
                                                  ),
                                                ),
                                              );
                                            }
                                          },
                                          style: ButtonStyle(
                                            backgroundColor:
                                                WidgetStatePropertyAll(
                                                  Colors.deepOrange,
                                                ),
                                          ),
                                          label: Text(
                                            "Add to Cart",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                            ),
                                          ),
                                          icon: Icon(
                                            Icons.add_shopping_cart,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                        ),
                                  ),
                                  Consumer<Saldo>(
                                    builder: (context, saldo, child) {
                                      return Consumer<Checkout>(
                                        builder: (context, checkout, child) {
                                          return ElevatedButton(
                                            onPressed: () {
                                              if (saldo.balance >= 5000) {
                                                checkout.quantity += 1;
                                                saldo.balance -= 5000;
                                                print(
                                                  "Item Berhasil dibeli : ${checkout.quantity}",
                                                );
                                                print(
                                                  "Saldo anda tersisa : ${saldo.balance}",
                                                );
                                              } else if (saldo.balance < 5000) {
                                                null;
                                                print("Saldo anda tidak cukup");
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      "Saldo Anda Tidak Cukup!!!",
                                                      style: TextStyle(
                                                        fontSize: 17,
                                                      ),
                                                    ),
                                                    backgroundColor:
                                                        Colors.deepOrange[800],
                                                    showCloseIcon: true,
                                                    dismissDirection:
                                                        DismissDirection
                                                            .horizontal,
                                                    behavior:
                                                        SnackBarBehavior
                                                            .floating,
                                                    duration: Duration(
                                                      seconds: 3,
                                                    ),
                                                  ),
                                                );
                                              }
                                            },
                                            style: ButtonStyle(
                                              backgroundColor:
                                                  WidgetStatePropertyAll(
                                                    Colors.green,
                                                  ),
                                            ),
                                            child: Text(
                                              "Check Out",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 18,
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
