import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ActionButtonsRow extends StatelessWidget {
  const ActionButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: const [
        _ActionButton(
            icon: FaIcon(
              FontAwesomeIcons.phone,
              size: 20,
              color: Colors.white,
            ),
            label: "Call",
            color: Color(0xFF007BFF)),
        _ActionButton(
            icon: FaIcon(
              FontAwesomeIcons.whatsapp,
              size: 20,
              color: Colors.white,
            ),
            label: "WhatsApp",
            color: Color(0xFF25D366)),
        _ActionButton(
          icon: FaIcon(
            FontAwesomeIcons.locationArrow,
            size: 20,
            color: Colors.white,
          ),
          label: "location",
          color: Color(0xFF2563EB),
        ),
        _ActionButton(
          icon: FaIcon(
            FontAwesomeIcons.share,
            size: 20,
            color: Colors.white,
          ),
          label: "",
          color: Color(0xFF374151),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final FaIcon icon;
  final String label;
  final Color color;

  const _ActionButton(
      {required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration:
          BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
      child: Row(
        spacing: 5,
        children: [
          icon,
          Text(
            label,
            style: GoogleFonts.roboto(
              fontSize: 12,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
