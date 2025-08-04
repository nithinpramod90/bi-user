import 'package:brands_info/presentation/detail/detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactBottomTab extends StatelessWidget {
  final BusinessDetailController controller =
      Get.put(BusinessDetailController());
  ContactBottomTab({super.key});

  void _showContactForm(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: EnquiryWidget(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Have a question for Rahath Restaurant?",
            style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
            overflow: TextOverflow.visible,
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  "Get in touch for quotes, bookings, or inquiries.",
                  style:
                      GoogleFonts.roboto(fontSize: 13, color: Colors.black54),
                  overflow: TextOverflow.visible,
                ),
              ),
              ElevatedButton(
                onPressed: () => {
                  if (!controller.appCtrl.isLoggedIn.value)
                    {controller.redirect()}
                  else
                    {_showContactForm(context)}
                },
                child: const Text("Enquire"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class EnquiryWidget extends StatefulWidget {
  const EnquiryWidget({super.key});

  @override
  State<EnquiryWidget> createState() => _EnquiryForm();
}

class _EnquiryForm extends State<EnquiryWidget> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();
  final BusinessDetailController controller =
      Get.put(BusinessDetailController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
            color: Color(0xFFF6F6F6),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.0),
              topRight: Radius.circular(10.0),
            )),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 15,
                children: [
                  Column(
                    spacing: 20,
                    children: [
                      Center(
                        child: Container(
                          height: 5,
                          width: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(2),
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      Center(
                        child: Text(
                          "Enquiry Form",
                          style: GoogleFonts.roboto(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      // Text(
                      //   "Reach out for inquiries, feedback, or special requests",
                      //   style: GoogleFonts.roboto(
                      //     fontSize: 16,
                      //     fontWeight: FontWeight.bold,
                      //   ),
                      //   overflow: TextOverflow.visible,
                      // ),
                    ],
                  ),
                  Column(
                    spacing: 10,
                    children: [
                      Column(
                        spacing: 5,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "Name",
                            style: GoogleFonts.roboto(
                                fontSize: 14, fontWeight: FontWeight.w500),
                            overflow: TextOverflow.visible,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  8), // Match the TextFormField's borderRadius
                              boxShadow: [
                                BoxShadow(
                                  color: const Color.fromARGB(
                                          255, 212, 212, 212)
                                      .withOpacity(
                                          0.3), // Shadow color with some transparency
                                  spreadRadius: 2, // How far the shadow spreads
                                  blurRadius:
                                      5, // The blur intensity of the shadow
                                  offset: const Offset(0,
                                      2), // Offset in x and y direction (horizontal, vertical)
                                ),
                              ],
                            ),
                            child: TextFormField(
                              controller: _nameController,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Name is required';
                                }
                                if (value.trim().length < 2) {
                                  return 'Name must be at least 2 characters';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                border: OutlineInputBorder(
                                  // Use OutlineInputBorder
                                  borderSide: BorderSide
                                      .none, // Your desired border style (none in this case)
                                  borderRadius: BorderRadius.circular(
                                      12), // Optional border radius
                                ),
                              ),
                              textInputAction: TextInputAction.next,
                              style: GoogleFonts.roboto(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        spacing: 5,
                        children: [
                          Text(
                            "Phone Number",
                            style: GoogleFonts.roboto(
                                fontSize: 14, fontWeight: FontWeight.w500),
                            overflow: TextOverflow.visible,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  8), // Match the TextFormField's borderRadius
                              boxShadow: [
                                BoxShadow(
                                  color: const Color.fromARGB(
                                          255, 212, 212, 212)
                                      .withOpacity(
                                          0.3), // Shadow color with some transparency
                                  spreadRadius: 2, // How far the shadow spreads
                                  blurRadius:
                                      5, // The blur intensity of the shadow
                                  offset: const Offset(0,
                                      2), // Offset in x and y direction (horizontal, vertical)
                                ),
                              ],
                            ),
                            child: TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              validator: (value) {
                                final phone = value?.trim();
                                if (phone == null || phone.isEmpty) {
                                  return 'Phone number is required';
                                }
                                if (!RegExp(r'^[6-9]\d{9}$').hasMatch(phone)) {
                                  return 'Enter a valid 10-digit phone number';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                border: OutlineInputBorder(
                                  // Use OutlineInputBorder
                                  borderSide: BorderSide
                                      .none, // Your desired border style (none in this case)
                                  borderRadius: BorderRadius.circular(
                                      12), // Optional border radius
                                ),
                              ),
                              textInputAction: TextInputAction.next,
                              style: GoogleFonts.roboto(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        spacing: 5,
                        children: [
                          Text(
                            "Message ( Optional )",
                            style: GoogleFonts.roboto(
                                fontSize: 14, fontWeight: FontWeight.w500),
                            overflow: TextOverflow.visible,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                  8), // Match the TextFormField's borderRadius
                              boxShadow: [
                                BoxShadow(
                                  color: const Color.fromARGB(
                                          255, 212, 212, 212)
                                      .withOpacity(
                                          0.3), // Shadow color with some transparency
                                  spreadRadius: 2, // How far the shadow spreads
                                  blurRadius:
                                      5, // The blur intensity of the shadow
                                  offset: const Offset(0,
                                      2), // Offset in x and y direction (horizontal, vertical)
                                ),
                              ],
                            ),
                            child: TextFormField(
                              controller: _messageController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                border: OutlineInputBorder(
                                  // Use OutlineInputBorder
                                  borderSide: BorderSide
                                      .none, // Your desired border style (none in this case)
                                  borderRadius: BorderRadius.circular(
                                      12), // Optional border radius
                                ),
                              ),
                              textInputAction: TextInputAction.done,
                              style: GoogleFonts.roboto(fontSize: 16),
                              maxLines: 2,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (controller.isLoadingEnquiry.value) {
                          return; // ✅ Block double submits
                        }

                        if (_formKey.currentState?.validate() ?? false) {
                          final businessId = controller.business.value?.id;
                          if (businessId != null) {
                            await controller.addReview(
                              bid: businessId, // Pass the real business ID here
                              name: _nameController.text.trim(),
                              mobilenumber: _phoneController.text.trim(),
                              message: _messageController.text.trim(),
                            );

                            // ignore: use_build_context_synchronously
                            Navigator.pop(context); // ✅ Close the form
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        "Submit Enquiry",
                        style: GoogleFonts.ubuntu(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
