import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/appcolors.dart';
import 'orderDetails.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> {
  int _currentTabIndex = 0;

  final List<String> _tabs = [
    'All orders',
    'Pending',
    'Dispatched',
    'Delivered',
    'Cancelled'
  ];

  final List<Map<String, String>> _orders = [
    {
      "SNo": "1",
      "id": "#1234",
      "customer": "Rahul Sharma",
      "product": "Barcelona",
      "amount": "₹18,500",
      "date": "28 Jul 2025",
      "status": "Pending",
    },
    {
      "SNo": "2",
      "id": "#1235",
      "customer": "Anita Verma",
      "product": "GameChanger",
      "amount": "₹20,500",
      "date": "28 Jul 2025",
      "status": "Dispatched",
    },
    {
      "SNo": "3",
      "id": "#1236",
      "customer": "Rishabh",
      "product": "Super Woman",
      "amount": "₹10,500",
      "date": "28 Jul 2025",
      "status": "Delivered",
    },
    {
      "SNo": "4",
      "id": "#1237",
      "customer": "Rahul Sharma",
      "product": "Barcelona",
      "amount": "₹18,500",
      "date": "28 Jul 2025",
      "status": "Cancelled",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final tabWidth = screenWidth / 7;

    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  _tabs.length,
                      (index) => GestureDetector(
                    onTap: () => setState(() => _currentTabIndex = index),
                    child: Container(
                      width: tabWidth,
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _currentTabIndex == index
                            ? Colors.black
                            : Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ],
                      ),
                      child: Center(
                        child: Text(
                          _tabs[index],
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: _currentTabIndex == index
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            latestOrder(screenWidth),
          ],
        ),
      ),
    );
  }


  Widget latestOrder(double screenWidth) {
    // Filter orders based on selected tab
    final filteredOrders = _currentTabIndex == 0
        ? _orders
        : _orders
        .where((order) => order['status'] == _tabs[_currentTabIndex])
        .toList();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(blurRadius: 2, color: Colors.black12)],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Field
            SizedBox(
              width: screenWidth * 0.3,
              child: TextField(
                decoration: InputDecoration(

                  hintText: "Search ",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8,),
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search, color: Colors.grey),
                    onPressed: () {},
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Table
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: screenWidth < 700
                      ? screenWidth
                      : screenWidth * 0.8,
                ),
                child: DataTable(
                  columnSpacing: 10,
                  headingRowHeight: 48,
                  dataRowHeight: 56,
                  headingRowColor: MaterialStateProperty.all(
                    Colors.grey[300],
                  ),
                  columns: [
                    dataColumn("Sr. No."),
                    dataColumn("Order ID"),
                    dataColumn("Customer Name"),
                    dataColumn("Product Name"),
                    dataColumn("Amount"),
                    dataColumn("Date"),
                    dataColumn("Status"),
                    dataColumn("Action"),
                  ],
                  rows: filteredOrders.map((order) {
                    return dataRow(
                      order['SNo']!,
                      order['id']!,
                      order['customer']!,
                      order['product']!,
                      order['amount']!,
                      order['date']!,
                      order['status']!,
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  DataColumn dataColumn(String label) {
    return DataColumn(
      label: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.blueGrey.shade800,
          ),
        ),
      ),
    );
  }

  DataRow dataRow(
      String SNo,
      String id,
      String customer,
      String product,
      String amount,
      String date,
      String status,
      ) {
    Color statusColor;
    switch (status) {
      case "Delivered":
        statusColor = Colors.green;
        break;
      case "Dispatched":
        statusColor = Colors.blue;
        break;
      case "Cancelled":
        statusColor = Colors.red;
        break;
      case "Pending":
      default:
        statusColor = Appcolors.yellow;
        break;
    }

    return DataRow(
      cells: [
        DataCell(Text(SNo, style: _cellStyle())),
        DataCell(Text(id, style: _cellStyle())),
        DataCell(Text(customer, style: _cellStyle())),
        DataCell(Row(
          children: [
            Image.asset("assets/images/$product.png", width: 20, height: 20),
            const SizedBox(width: 6),
            Flexible(child: Text(product, style: _cellStyle())),
          ],
        )),
        DataCell(Text(amount, style: _cellStyle())),
        DataCell(Text(date, style: _cellStyle())),
        DataCell(Text(status, style: _cellStyle(color: statusColor))),
        DataCell(
          SizedBox(
            width: 100,
            child: Wrap(
              spacing: 4,
              runSpacing: 4,
              children: [
                if (status == "Delivered")
                  IconButton(
                    icon: const Icon(Icons.remove_red_eye,
                        size: 18, color: Colors.black),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Orderdetails(order: {
                            'SNo': SNo,
                            'id': id,
                            'customer': customer,
                            'product': product,
                            'amount': amount,
                            'date': date,
                            'status': status,
                          }),
                        ),
                      );
                    },
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                if (status != "Delivered")
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Orderdetails(order: {
                            'SNo': SNo,
                            'id': id,
                            'customer': customer,
                            'product': product,
                            'amount': amount,
                            'date': date,
                            'status': status,
                          }),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Appcolors.orange,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'Update',
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                IconButton(
                  icon: Image.asset("assets/images/delete.png", width: 18),
                  onPressed: () {},
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  TextStyle _cellStyle({Color? color}) => GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: color ?? Colors.black,
  );
}
