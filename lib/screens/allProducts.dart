import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/appcolors.dart';
import '../constants/customButton.dart';
import '../constants/customToggleSwitch.dart';

class Allproducts extends StatefulWidget {
  const Allproducts({super.key});

  @override
  State<Allproducts> createState() => _AllproductsState();
}

class _AllproductsState extends State<Allproducts> {
  final List<Map<String, String>> allProducts = [
    {
      "id": "1",
      "name": "Barcelona",
      "category": "Mountain",
      "price": "₹18,500",
      "stock": "12",
      "status": "Active"
    },
    {
      "id": "2",
      "name": "GameChanger",
      "category": "Road",
      "price": "₹20,500",
      "stock": "40",
      "status": "Out of Stock"
    },
    {
      "id": "3",
      "name": "Super Woman",
      "category": "Kids",
      "price": "₹10,500",
      "stock": "25",
      "status": "Active"
    },
    {
      "id": "4",
      "name": "Barcelona",
      "category": "Electric",
      "price": "₹18,500",
      "stock": "32",
      "status": "Out of Stock"
    },
    {
      "id": "5",
      "name": "Barcelona",
      "category": "Mountain",
      "price": "₹18,500",
      "stock": "12",
      "status": "Active"
    },
    {
      "id": "6",
      "name": "GameChanger",
      "category": "Road",
      "price": "₹20,500",
      "stock": "40",
      "status": "Out of Stock"
    },
    {
      "id": "7",
      "name": "Super Woman",
      "category": "Kids",
      "price": "₹10,500",
      "stock": "25",
      "status": "Active"
    },
    {
      "id": "8",
      "name": "Barcelona",
      "category": "Electric",
      "price": "₹18,500",
      "stock": "32",
      "status": "Out of Stock"
    },
    {
      "id": "9",
      "name": "Barcelona",
      "category": "Mountain",
      "price": "₹18,500",
      "stock": "12",
      "status": "Active"
    },
    {
      "id": "10",
      "name": "GameChanger",
      "category": "Road",
      "price": "₹20,500",
      "stock": "40",
      "status": "Out of Stock"
    },
    {
      "id": "11",
      "name": "Super Woman",
      "category": "Kids",
      "price": "₹10,500",
      "stock": "25",
      "status": "Active"
    },
    {
      "id": "12",
      "name": "Barcelona",
      "category": "Electric",
      "price": "₹18,500",
      "stock": "32",
      "status": "Out of Stock"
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

  void _showAddProductDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(

                  constraints: BoxConstraints(maxWidth: 900),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Add Product", style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600)),
                        const Divider(thickness: 1, height: 30),

                        // Title & Color
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Title", style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400)),
                                  const SizedBox(height: 8),
                                  TextField(
                                    decoration: _inputDecoration("Enter product title"),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Color", style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400)),
                                  const SizedBox(height: 8),
                                  DropdownButtonFormField<String>(
                                    items: ["Red", "Blue", "Green"]
                                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                        .toList(),
                                    onChanged: (_) {},
                                    decoration: _inputDecoration("Select color"),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Category & Type
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Category", style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400)),
                                  const SizedBox(height: 8),
                                  TextField(
                                    decoration: _inputDecoration("Enter category"),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Type", style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400)),
                                  const SizedBox(height: 8),
                                  DropdownButtonFormField<String>(
                                    items: ["Mountain", "Road", "Electric", "Kids"]
                                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                                        .toList(),
                                    onChanged: (_) {},
                                    decoration: _inputDecoration("Select type"),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Price & Discount Price
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Price", style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400)),
                                  const SizedBox(height: 8),
                                  TextField(
                                    decoration: _inputDecoration("Enter price"),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Discount Price", style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400)),
                                  const SizedBox(height: 8),
                                  TextField(
                                    decoration: _inputDecoration("Enter discount price"),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Age & Height
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Age", style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400)),
                                  const SizedBox(height: 8),
                                  TextField(
                                    decoration: _inputDecoration("Enter age range"),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Height", style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400)),
                                  const SizedBox(height: 8),
                                  TextField(
                                    decoration: _inputDecoration("Enter height range"),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Product Image & Description
                        SizedBox(
                          width: double.infinity,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Image Upload Section
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Product Image", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400)),
                                    const SizedBox(height: 8),
                                    Container(
                                      height: 220,
                                      decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(color: Colors.grey.shade400),
                                      ),
                                      padding: const EdgeInsets.all(16),
                                      child: Center(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.cloud_upload_outlined, size: 36, color: Colors.grey),
                                            const SizedBox(height: 8),
                                            Text("Browse", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                                            const SizedBox(height: 6),
                                            Text("Drop a file here", style: GoogleFonts.poppins(fontSize: 14)),
                                            const SizedBox(height: 6),
                                            Text("*File supported in .png, .jpeg format", style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 20),

                              // Description Section
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Product Features / Description", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400)),
                                    const SizedBox(height: 8),
                                    SizedBox(
                                      height: 220,
                                      child: TextField(
                                        expands: true,
                                        maxLines: null,
                                        minLines: null,
                                        textAlignVertical: TextAlignVertical.top,
                                        decoration: _inputDecoration("Enter description").copyWith(
                                          contentPadding: const EdgeInsets.all(12),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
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
                                textPadding: EdgeInsetsGeometry.symmetric(horizontal: 10,vertical: 2),
                                fontWeight: FontWeight.w500,
                                border: BorderSide(),
                                textColor: Colors.black,
                                backgroundColor: Colors.white,
                                borderRadius: 10,
                              ),
                              const SizedBox(width: 12),
                              CustomButton(
                                text: "Add Product",

                                onPressed: () {
                                  // Add product logic
                                }, textPadding: EdgeInsetsGeometry.symmetric(horizontal: 10,vertical: 2),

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
                        text: '+ Add New Product',

                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        textColor: Colors.black,
                        backgroundColor: Appcolors.yellow,
                        borderRadius: 10,
                        onPressed: () {
                          _showAddProductDialog();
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
                          dataColumn("Product Name"),
                          dataColumn("Category"),
                          dataColumn("Amount"),
                          dataColumn("Stock"),
                          dataColumn("Status"),
                          dataColumn("Action"),
                        ],
                        rows: paginatedProducts.map((product) {
                          return dataRow(
                            product["id"]!,
                            product["name"]!,
                            product["category"]!,
                            product["price"]!,
                            product["stock"]!,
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

  DataRow dataRow(String id, String name, String category, String price,
      String stock, String status) {
    bool isActive = status == "Active";
    Color statusColor = isActive ? Colors.green : Colors.grey;

    return DataRow(
      cells: [
        DataCell(Text(id,style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.black),)),
        DataCell(Text(name,style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.black),)),
        DataCell(Text(category,style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.black),)),
        DataCell(Text(price,style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.black),)),
        DataCell(Text(stock,style: GoogleFonts.poppins(fontSize: 16,fontWeight: FontWeight.w400),)),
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
                          allProducts[int.parse(id) - 1]["status"] = val ? "Active" : "Out of Stock";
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
