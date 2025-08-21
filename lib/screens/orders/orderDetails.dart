import 'package:flutter/material.dart';
import 'package:garrari_bicycle_admin/constants/appcolors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/cupertino.dart';

class Orderdetails extends StatefulWidget {
  final Map<String, String> order;

  const Orderdetails({super.key, required this.order});

  @override
  State<Orderdetails> createState() => _OrderdetailsState();
}

class _OrderdetailsState extends State<Orderdetails> {
  String _selectedStatus = "Pending";

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLargeScreen = screenWidth > 800;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(

      padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),boxShadow: [BoxShadow(color: Colors.black12,blurRadius: 2)]),
              child: Row(
                children: [
                  IconButton(onPressed: (){
                    Navigator.pop(context);
                  }, icon: Icon(Icons.arrow_back_ios_new,size: 20,color: Colors.black,)),
                  Text("Back",style: GoogleFonts.poppins(fontSize: 18,fontWeight: FontWeight.w500,color: Colors.black),)
                
                ],
              ),
            ),
            const SizedBox(height: 30),
            if (isLargeScreen)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: _buildOrderDetailsCard(),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        _buildProductsCard(),
                        const SizedBox(height: 20),
                        _buildShippingAddressCard(),
                        const SizedBox(height: 20),
                        _buildUpdateStatusCard(),
                      ],
                    ),
                  ),
                ],
              )
            else
              Column(
                children: [
                  _buildOrderDetailsCard(),
                  const SizedBox(height: 20),
                  _buildProductsCard(),
                  const SizedBox(height: 20),
                  _buildShippingAddressCard(),
                  const SizedBox(height: 20),
                  _buildUpdateStatusCard(),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderDetailsCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Order Details",
              style: GoogleFonts.poppins(
                fontSize: 20,
                decoration: TextDecoration.none,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Divider(thickness: 1, height: 20),
            _buildDetailRow("Order ID", widget.order['id'] ?? "#N/A"),
            _buildDetailRow("Customer", widget.order['customer'] ?? "Unknown"),
            _buildDetailRow("Email", "rahul@mail.com"),
            _buildDetailRow("Phone", "+91-7814033918"),
            _buildDetailRow("Order Date", widget.order['date'] ?? "Unknown"),
            const SizedBox(height: 10),
            _buildPaymentStatusRow(),
            const SizedBox(height: 10),
            _buildInvoiceRow(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              decoration: TextDecoration.none,
              fontSize: 18,
              fontWeight: FontWeight.w400,
              color: Colors.grey[600],
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500,
              decoration: TextDecoration.none,
              fontSize: 18,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentStatusRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Payment Status",
          style: GoogleFonts.poppins(
            decoration: TextDecoration.none,
            fontSize: 18,
            fontWeight: FontWeight.w400,
            color: Colors.grey[600],
          ),
        ),
        Text(
          "Paid via Razorpay",
          style: GoogleFonts.poppins(
            decoration: TextDecoration.none,
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.green,
          ),
        ),
      ],
    );
  }

  Widget _buildInvoiceRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Invoice",
          style: GoogleFonts.poppins(
            decoration: TextDecoration.none,
            fontSize: 18,
            fontWeight: FontWeight.w400,
            color: Colors.grey[600],
          ),
        ),
        InkWell(
          onTap: () {
            // Handle download
          },
          child: Row(
            children: [
              Image.asset("assets/images/download.png", width: 18, color: Colors.red),
              const SizedBox(width: 6),
              Text(
                "Download PDF",
                style: GoogleFonts.poppins(
                  decoration: TextDecoration.none,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProductsCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Products in Order",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Divider(thickness: 1, height: 20),
            _buildProductRow(
                widget.order['product'] ?? "Product",
                "₹14,999",
                "assets/images/${widget.order['product']}.png"
            ),
            const SizedBox(height: 10),
            _buildProductRow("PVC Helmet", "₹3,500", "assets/images/helmet.png"),
          ],
        ),
      ),
    );
  }

  Widget _buildProductRow(String name, String price, String imagePath) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Image.asset(imagePath, width: 40, height: 40),
            const SizedBox(width: 10),
            Text(
              name,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.none,
                fontSize: 16,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              "× 1",
              style: GoogleFonts.poppins(
                color: Colors.grey[600],
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
        Text(
          price,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
            decoration: TextDecoration.none,
            fontSize: 18,
          ),
        ),
      ],
    );
  }

  Widget _buildShippingAddressCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Shipping Address",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.none,
              ),
            ),
            const Divider(thickness: 1, height: 20),
            Text(
              widget.order['customer'] ?? "Customer",
              style: GoogleFonts.poppins(
                decoration: TextDecoration.none,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "123 Bike Lane, Delhi – 110001",
              style: GoogleFonts.poppins(
                color: Colors.grey[600],
                decoration: TextDecoration.none,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUpdateStatusCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Update Status",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Divider(thickness: 1, height: 20),
            DropdownButtonFormField<String>(
              value: widget.order['status'] ?? "Pending",
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              items: ["Pending", "Dispatched", "Delivered", "Cancelled"]
                  .map((status) => DropdownMenuItem(
                value: status,
                child: Text(
                  status,
                  style: GoogleFonts.poppins(
                    color: status == "Pending"
                        ? Appcolors.yellow
                        : status == "Cancelled"
                        ? Colors.red
                        : status == "Delivered"
                        ? Colors.green
                        : status == "Dispatched"
                        ? Colors.blue
                        : Colors.black,
                  ),
                ),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedStatus = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    "Cancel",
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    // Handle update status
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolors.yellow,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    "Update",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}