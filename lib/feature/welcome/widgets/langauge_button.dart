import 'package:flutter/material.dart';
import 'package:msngr/common/extension/custom_theme_extension.dart';
import 'package:msngr/common/utils/colors.dart';
import 'package:msngr/common/widgets/custom_icon_button.dart';

class LanguageButton extends StatefulWidget {
  const LanguageButton({super.key});

  @override
  State<LanguageButton> createState() => _LanguageButtonState();
}

class _LanguageButtonState extends State<LanguageButton> {
  String selectedLanguage = 'English';

  showBottomSheet(context) {
    return showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: SizedBox(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 4,
                  width: 30,
                  decoration: BoxDecoration(
                    color: context.theme.greyColor!.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    SizedBox(width: 20),
                    CustomIconButton(
                      onTap: () => Navigator.pop(context),
                      icon: Icons.close_outlined,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'App Language',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                //
                Divider(
                  color: context.theme.greyColor!.withValues(alpha: 0.3),
                  thickness: 0.5,
                ),
                // Custom radio implementation without deprecated parameters
                Column(
                  children: [
                    _buildLanguageOption(
                      context,
                      value: 'English',
                      title: 'English',
                      subtitle: "Phone's Language",
                    ),
                    _buildLanguageOption(
                      context,
                      value: 'Hindi',
                      title: 'हिन्दी',
                      subtitle: 'Hindi',
                    ),
                  ],
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Material(
        color: context.theme.langBtnBgColor,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () => showBottomSheet(context),
          borderRadius: BorderRadius.circular(20),
          splashFactory: NoSplash.splashFactory,
          highlightColor: context.theme.langBtnHighlightColor,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.language, color: primaryBlue),
                SizedBox(width: 8),
                Text('English', style: TextStyle(color: primaryBlue)),
                SizedBox(width: 8),
                Icon(Icons.keyboard_arrow_down_rounded, color: primaryBlue),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageOption(
    BuildContext context, {
    required String value,
    required String title,
    required String subtitle,
  }) {
    final bool isSelected = selectedLanguage == value;
    return InkWell(
      onTap: () {
        setState(() {
          selectedLanguage = value;
        });
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? primaryBlue : Colors.grey,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: primaryBlue,
                        ),
                      ),
                    )
                  : null,
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: context.theme.greyColor,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
