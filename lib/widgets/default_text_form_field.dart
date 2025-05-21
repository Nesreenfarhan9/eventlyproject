import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:test_ii/app_theme.dart';

class DefaultTextFormField extends StatefulWidget {
  String hintText;
  TextEditingController? controller;

  String? prefixIconImageNamed;
  String? Function(String?)? validator;
  void Function(String)? onchanged;
  bool isPassword;
  int maxLines;
  DefaultTextFormField({
    required this.hintText,
    this.controller,
    this.prefixIconImageNamed,
    this.validator,
    this.onchanged,
    this.isPassword = false,
     this.maxLines=1
  });

  @override
  State<DefaultTextFormField> createState() => _DefaultTextFormFieldState();
}

class _DefaultTextFormFieldState extends State<DefaultTextFormField> {
  late bool isObscure = widget.isPassword;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      onChanged: widget.onchanged,
      decoration: InputDecoration(
        hintText: widget.hintText,
        
        prefixIcon:  widget.prefixIconImageNamed != null
        ? Padding(
          padding: const EdgeInsets.all(8.0),
          child: SvgPicture.asset(
            "assets/icons/${widget.prefixIconImageNamed}.svg",
            height: 24,
            width: 24,
            fit: BoxFit.scaleDown,
            colorFilter: ColorFilter.mode(AppTheme.gray, BlendMode.srcIn),
          ),
        ):null,
        suffixIcon:
            widget.isPassword
                ? IconButton(
                  onPressed: () {
                    isObscure = !isObscure;
                    setState(() {});
                  },
                  icon: Icon(
                    isObscure
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                )
                : null,
      ),
      obscureText: isObscure,
      validator: widget.validator,
      maxLines:widget.maxLines ,
      autovalidateMode: AutovalidateMode.onUserInteraction,
    );
  }
}
