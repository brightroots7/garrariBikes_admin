import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/appcolors.dart';
import '../constants/customButton.dart';
import '../constants/customToggleSwitch.dart';

class Usermanagement extends StatefulWidget {
  const Usermanagement({super.key});

  @override
  State<Usermanagement> createState() => _UsermanagementState();
}

class _UsermanagementState extends State<Usermanagement> {
  final List<Map<String, String>> allProducts = [
    {
      "id": "1",
      "name": "Rahul Verma",
      "email": "rahul@mail.com ",
      "role": "Admin",
      "status": "Active"
    },
    {
      "id": "2",
      "name": "Pooja Verma",
      "email": "pooja@admin.com",
      "role": "Project Mgr",
      "status": "Blocked"
    },
    {
      "id": "3",
      "name": "Tina Joseph",
      "email": "tina@admin.com",
      "role": "Project Mgr",
      "status": "Active"
    },






  ];

  int currentPage = 1;
  final int itemsPerPage = 8;
  String searchQuery = "";

  List<Map<String, String>> get paginatedProducts {
    final filtered = allProducts.where((product) =>
    product["name"]!.toLowerCase().contains(searchQuery.toLowerCase()) ||
        product["category"]!.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    int startIndex = (currentPage - 1) * itemsPerPage;
    int endIndex = (startIndex + itemsPerPage > filtered.length)
        ? filtered.length
        : startIndex + itemsPerPage;

    return filtered.sublist(startIndex, endIndex);
  }

  int get totalPages {
    final filtered = allProducts.where((product) =>
    product["name"]!.toLowerCase().contains(searchQuery.toLowerCase()) ||
        product["category"]!.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();
    return (filtered.length / itemsPerPage).ceil();
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.blue),
      ),
    );
  }

  void _showAddUserDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Add User", style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600)),
                        const Divider(thickness: 1, height: 30),

                        // Full Name & Email
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Full Name", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400)),
                                  const SizedBox(height: 8),
                                  TextField(
                                    decoration: _inputDecoration("Enter full name"),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Email", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400)),
                                  const SizedBox(height: 8),
                                  TextField(
                                    decoration: _inputDecoration("Enter email"),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Role & Permission
                        Text("Role & Permission", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                items: ["Admin", "Editor", "Viewer"]
                                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                    .toList(),
                                onChanged: (_) {},
                                decoration: _inputDecoration("Select role"),
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                items: ["Full Access", "Limited Access", "Custom"]
                                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                    .toList(),
                                onChanged: (_) {},
                                decoration: _inputDecoration("Select permission"),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Password & Confirm Password
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Password", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400)),
                                  const SizedBox(height: 8),
                                  TextField(
                                    obscureText: true,
                                    decoration: _inputDecoration("Enter password"),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Confirm Password", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400)),
                                  const SizedBox(height: 8),
                                  TextField(
                                    obscureText: true,
                                    decoration: _inputDecoration("Confirm password"),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),

                        // Buttons
                        Align(
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CustomButton(
                                text: "Cancel",
                                onPressed: () => Navigator.pop(context),
                                fontSize: 16,
                                textPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                fontWeight: FontWeight.w500,
                                border: const BorderSide(),
                                textColor: Colors.black,
                                backgroundColor: Colors.white,
                                borderRadius: 10,
                              ),
                              const SizedBox(width: 12),
                              CustomButton(
                                text: "Create User",
                                onPressed: () {
                                  // Create user logic
                                },
                                textPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                textColor: Colors.black,
                                backgroundColor: Appcolors.yellow,
                                borderRadius: 10,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }



  @override
  Widget build(BuildContext context) {


    final screenWidth = MediaQuery
        .of(context)
        .size
        .width;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(blurRadius: 2, color: Colors.black12)
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Text(
                          "Latest Orders",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ),

                      SizedBox(
                        height: 40,
                        width: 250,
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Search",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            suffixIcon: Icon(Icons.search),
                          ),
                          onChanged: (value) {
                            setState(() {
                              searchQuery = value;
                              currentPage = 1;
                            });
                          },
                        ),
                      ),
                      Spacer(),
                      CustomButton(
                        text: '+ Add New User',

                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        textColor: Colors.black,
                        backgroundColor: Appcolors.yellow,
                        borderRadius: 10,
                        onPressed: () {
                          _showAddUserDialog();
                        },

                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Data Table
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minWidth: screenWidth < 700
                          ? screenWidth
                          : screenWidth * 0.8),
                      child: DataTable(
                        columnSpacing: 10,
                        headingRowHeight: 48,
                        dataRowHeight: 56,
                        headingRowColor: MaterialStateProperty.all(
                            Colors.grey[300]),
                        columns: [
                          dataColumn("Sr No."),
                          dataColumn("Name"),
                          dataColumn("Email"),
                          dataColumn("Role"),
                          dataColumn("Status"),
                          dataColumn("Action"),
                        ],
                        rows: paginatedProducts.map((product) {
                          return dataRow(
                            product["id"]!,
                            product["name"]!,
                            product["email"]!,
                            product["role"]!,
                            product["status"]!,
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Pagination Controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: currentPage > 1 ? () =>
                            setState(() => currentPage--) : null,
                        icon: const Icon(Icons.chevron_left),
                      ),
                      ...List.generate(
                        totalPages,
                            (index) =>
                            TextButton(
                              onPressed: () =>
                                  setState(() => currentPage = index + 1),
                              child: Text(
                                '${index + 1}',
                                style: TextStyle(
                                  fontWeight: currentPage == index + 1
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                      ),
                      IconButton(
                        onPressed: currentPage < totalPages ? () =>
                            setState(() => currentPage++) : null,
                        icon: const Icon(Icons.chevron_right),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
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

  DataRow dataRow(String id, String name, String email, String role,
       String status) {
    bool isActive = status == "Active";
    Color statusColor = isActive ? Colors.green : Colors.red;

    return DataRow(
      cells: [
        DataCell(Text(id,style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.black),)),
        DataCell(Text(name,style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.black),)),
        DataCell(Text(email,style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.black),)),
        DataCell(Text(role,style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.black),)),
        DataCell(
          Text(
            status,
            style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
          ),
        ),
        DataCell(
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: IconButton(
                    icon: Image.asset("assets/images/edit.png", width: 16),
                    onPressed: () {},
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: IconButton(
                    icon: Image.asset("assets/images/delete.png", width: 18),
                    onPressed: () {},
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ),
                // Toggle Button
                StatefulBuilder(
                  builder: (context, setInnerState) {
                    bool isToggled = status == "Active";
                    return CustomToggleButton(
                      isOn: isToggled,
                      onToggle: (val) {
                        setState(() {
                          allProducts[int.parse(id) - 1]["status"] = val ? "Active" : "Blocked";
                        });
                      },
                    );
                  },
                ),


              ],
            ),
          ),
        ),
      ],
    );
  }
}
