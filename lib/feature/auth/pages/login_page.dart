import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:msngr/common/extension/custom_theme_extension.dart';
import 'package:msngr/common/helper/show_alert_dilaog.dart';
import 'package:msngr/common/utils/colors.dart';
import 'package:msngr/common/widgets/custom_elevated_button.dart';
import 'package:msngr/feature/auth/controller/auth_controller.dart';
import 'package:msngr/feature/auth/widgets/custom_text_field.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  late TextEditingController countryNameController;
  late TextEditingController countryCodeController;
  late TextEditingController phoneNumberController;

  sendCodeToPhone() {
    final phoneNumber = phoneNumberController.text;
    final countryName = countryNameController.text;
    final countryCode = countryCodeController.text;
    print('+$countryCode$phoneNumber');

    if (phoneNumber.isEmpty) {
      return showAlertDilaog(
        context: context,
        message: 'Please enter your phone number',
      );
    } else if (phoneNumber.length < 9) {
      return showAlertDilaog(
        context: context,
        message:
            "The phone number you entered is too short for the country: $countryName.\n\nInclude your area code if you haven't.",
      );
    } else if (phoneNumber.length > 10) {
      return showAlertDilaog(
        context: context,
        message:
            'The phone number you entered is too long for the country: $countryName.',
      );
    }

    ref
        .read(authControllerProvider)
        .sendSmsCode(
          context: context,
          phoneNumber: "+$countryCode$phoneNumber",
        );
  }

  showCountryCodePicker() {
    showCountryPicker(
      context: context,
      showPhoneCode: true,
      favorite: ['IN'],
      countryListTheme: CountryListThemeData(
        bottomSheetHeight: 400,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        flagSize: 22,
        borderRadius: BorderRadius.circular(20),
        textStyle: TextStyle(color: context.theme.greyColor),
        inputDecoration: InputDecoration(
          labelStyle: TextStyle(color: context.theme.greyColor),
          prefixIcon: Icon(Icons.language, color: primaryBlue),
          hintText: 'Search country code or name',
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(
              color: context.theme.greyColor!.withValues(alpha: 0.2),
            ),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: primaryBlue),
          ),
        ),
      ),
      onSelect: (country) {
        countryNameController.text = country.name;
        countryCodeController.text = country.phoneCode;
      },
    );
  }

  @override
  void initState() {
    countryNameController = TextEditingController(text: 'India');
    countryCodeController = TextEditingController(text: '91');
    phoneNumberController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    countryNameController.dispose();
    countryCodeController.dispose();
    phoneNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text(
          '',
          style: TextStyle(
            color: Theme.of(context).textTheme.titleLarge?.color,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert_rounded),
            style: IconButton.styleFrom(
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            SizedBox(height: 32),
            // Logo/Icon section
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.phone_rounded,
                size: 48,
                color: Theme.of(context).primaryColor,
              ),
            ),
            SizedBox(height: 32),
            // Header text
            Text(
              'Verify your phone number',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.titleLarge?.color,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            // Description
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                text: 'MSNGR will need to verify your phone number. ',
                style: TextStyle(
                  color: context.theme.greyColor,
                  height: 1.5,
                  fontSize: 16,
                ),
                children: [
                  TextSpan(
                    text: "What's my number?",
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            // Country selection
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.light
                    ? Colors.grey[50]
                    : Colors.grey[800],
                borderRadius: BorderRadius.circular(16),
              ),
              child: CustomTextField(
                controller: countryNameController,
                onTap: () => showCountryCodePicker(),
                readOnly: true,
                suffixIcon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
            SizedBox(height: 16),
            // Phone number input
            Row(
              children: [
                Container(
                  width: 80,
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.light
                        ? Colors.grey[50]
                        : Colors.grey[800],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: CustomTextField(
                    controller: countryCodeController,
                    onTap: () => showCountryCodePicker(),
                    prefixText: '+',
                    readOnly: true,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.light
                          ? Colors.grey[50]
                          : Colors.grey[800],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: CustomTextField(
                      controller: phoneNumberController,
                      onTap: () {},
                      hintText: 'Phone Number',
                      textAlign: TextAlign.left,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            Text(
              'Carrier charges may apply',
              style: TextStyle(color: context.theme.greyColor, fontSize: 14),
            ),
            Spacer(),
            // Bottom button
            Padding(
              padding: EdgeInsets.only(bottom: 40),
              child: CustomElevatedButton(
                onPressed: () => sendCodeToPhone(),
                text: 'Continue',
                icon: Icons.arrow_forward_rounded,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
