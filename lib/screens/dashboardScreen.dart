import 'package:flutter/material.dart';
import 'package:garrari_bicycle_admin/constants/appcolors.dart';
import 'package:garrari_bicycle_admin/constants/customButton.dart';
import 'package:google_fonts/google_fonts.dart';

class Dashboardscreen extends StatefulWidget {
  const Dashboardscreen({super.key});

  @override
  State<Dashboardscreen> createState() => _DashboardscreenState();
}

class _DashboardscreenState extends State<Dashboardscreen> {
  final List<Map<String, String>> activities = [
    {"message": "Order #1234 was placed by Rahul Sharma", "time": "10:32 AM"},
    {"message": "Product \"Hero Sprint 26T\" stock updated", "time": "9:18 AM"},
    {"message": "Order #1234 was placed by Rahul Sharma", "time": "9:18 AM"},
    {"message": "New user \"Pooja Verma\" registered", "time": "Yesterday"},
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final cardHeight = 250.0;
              return SizedBox(
                height: cardHeight,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left Column
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          SizedBox(
                            height: (cardHeight - 16) / 2,
                            child: dashboardCard(
                                "256", "Total Products", "assets/images/allProducts.png"),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: (cardHeight - 16) / 2,
                            child: dashboardCard(
                                "1,245", "Total Orders", "assets/images/orders.png"),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Middle Column
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          SizedBox(
                            height: (cardHeight - 16) / 2,
                            child: dashboardCard(
                                "₹3,25,000", "Total Sales", "assets/images/money.png"),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: (cardHeight - 16) / 2,
                            child: dashboardCard(
                                "256", "New Users", "assets/images/users.png"),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Right Column
                    Expanded(
                      flex: 3,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        height: cardHeight,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: const [BoxShadow(blurRadius: 3, color: Colors.black12)],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Recent Activities",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600, fontSize: 18),
                            ),
                            const SizedBox(height: 12),
                            Expanded(
                              child: ListView.separated(
                                itemCount: activities.length,
                                separatorBuilder: (context, index) =>
                                const Divider(color: Colors.grey),
                                itemBuilder: (context, index) {
                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          activities[index]["message"]!,
                                          style: GoogleFonts.poppins(
                                              fontSize: 14, fontWeight: FontWeight.w400),
                                        ),
                                      ),
                                      Text(
                                        activities[index]["time"]!,
                                        style: GoogleFonts.poppins(
                                            fontSize: 12, color: Colors.grey.shade600),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          SizedBox(height: height * 0.04),
          latestOrder()
        ]),
      ),
    );
  }

  Widget dashboardCard(String value, String label, String iconPath) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(blurRadius: 3, color: Colors.black12)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 32,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Image.asset(iconPath, width: 20, height: 20, color: Colors.black),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget latestOrder() {
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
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
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Latest Orders",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  CustomButton(
                    text: 'View all',
                    onPressed: () {},
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    textColor: Colors.black,
                    backgroundColor: Appcolors.yellow,
                    borderRadius: 10,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Responsive scrollable Data Table
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: screenWidth < 700 ? screenWidth : screenWidth*0.8,),
                  child: DataTable(
                    columnSpacing: 10,
                    headingRowHeight: 48,
                    dataRowHeight: 56,
                    headingRowColor: MaterialStateProperty.all(Colors.grey[300]),
                    columns: [
                      dataColumn("Order ID"),
                      dataColumn("Customer"),
                      dataColumn("Product"),
                      dataColumn("Amount"),
                      dataColumn("Date"),
                      dataColumn("Status"),
                      dataColumn("Action"),
                    ],
                    rows: [
                      dataRow("#1234", "Rahul Sharma", "Barcelona", "₹18,500", "28 Jul 2025", "Pending"),
                      dataRow("#1235", "Anita Verma", "GameChanger", "₹20,500", "28 Jul 2025", "Dispatched"),
                      dataRow("#1236", "Rishabh", "Super Woman", "₹10,500", "28 Jul 2025", "Delivered"),
                      dataRow("#1237", "Rahul Sharma", "Barcelona", "₹18,500", "28 Jul 2025", "Pending"),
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

  DataRow dataRow(String id, String customer, String product, String amount,
      String date, String status) {
    Color statusColor;
    switch (status) {
      case "Delivered":
        statusColor = Colors.green;
        break;
      case "Dispatched":
        statusColor = Colors.blue;
        break;
      case "Pending":
      default:
        statusColor = Appcolors.yellow2;
        break;
    }

    return DataRow(
      cells: [
        DataCell(SizedBox(
         // Limit width for Order ID
          child: Text(
            id,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
                fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
          ),
        )),
        DataCell(SizedBox(

          child: Text(
            customer,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
                fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
          ),
        )),
        DataCell(SizedBox(

          child: Row(
            children: [
              Image.asset("assets/images/$product.png", width: 20, height: 20),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  product,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
            ],
          ),
        )),
        DataCell(SizedBox(
           // Limit width for Amount
          child: Text(
            amount,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
                fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
          ),
        )),
        DataCell(SizedBox(

          child: Text(
            date,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
                fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
          ),
        )),
        DataCell(SizedBox(

          child: Text(
            status,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
                fontSize: 14, fontWeight: FontWeight.w500, color: statusColor),
          ),
        )),
        DataCell(SizedBox(
          width: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Image.asset("assets/images/edit.png", width: 16),
                onPressed: () {},
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              IconButton(
                icon: Image.asset("assets/images/delete.png", width: 18),
                onPressed: () {},
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        )),
      ],
    );
  }

  }
