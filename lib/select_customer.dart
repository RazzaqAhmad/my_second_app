import 'package:flutter/material.dart';
import 'package:my_second_app/customer_home_page.dart';

class SelectCustomer extends StatelessWidget {
  const SelectCustomer({super.key});

  Widget buildIconButton(IconData icon, BuildContext context1, int i) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 8.0,
      ), // space above and below
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 2),
          borderRadius: BorderRadius.zero,
          boxShadow: [
            BoxShadow(
              color: Colors.white,
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: IconButton(
          icon: Icon(icon, color: Colors.green),
          iconSize: 40.0,
          onPressed: () {
            Navigator.push(
              context1,
              MaterialPageRoute(builder: (context) => CustomerHomePage()),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Find your Ride",
          style: TextStyle(backgroundColor: Colors.green),
          textAlign: TextAlign.center,
        ),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildIconButton(Icons.car_rental, context, 1),
                buildIconButton(
                  Icons.local_shipping,
                  context,
                  2,
                ), // for mini truck
                buildIconButton(
                  Icons.two_wheeler,
                  context,
                  3,
                ), // closest to auto rickshaw
                buildIconButton(Icons.fastfood, context, 4), // for food
                buildIconButton(
                  Icons.delivery_dining,
                  context,
                  5,
                ), // for courier
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildIconButton(Icons.motorcycle_rounded, context, 6), // valid
                buildIconButton(
                  Icons.local_shipping,
                  context,
                  7,
                ), // for heavy truck
                buildIconButton(
                  Icons.medical_services,
                  context,
                  8,
                ), // for ambulance
                buildIconButton(Icons.inventory_2, context, 9), // for parcel
                buildIconButton(
                  Icons.local_pharmacy,
                  context,
                  10,
                ), // for pharma
              ],
            ),
          ],
        ),
      ),
    );
  }
}
