style: GoogleFonts.ubuntu(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.orange,
  ),


  Theme.of(context).brightness == Brightness.dark
      ? Colors.black26 // Dark mode color
      : Colors.indigo.shade50, // Light mode color


       TextField(
                      maxLength: 10,
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      style: Theme.of(context).textTheme.headlineSmall,
                      decoration: InputDecoration(
                        labelText: 'Enter your phone number',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide:
                              const BorderSide(color: Color(0xffFF750C)),
                        ),
                        prefixText: '+91  ',
                        prefixStyle: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),