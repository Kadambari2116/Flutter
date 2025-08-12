import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/theme_provider.dart';
import '../widgets/sidebar.dart';
import '../widgets/top_bar.dart';
import 'package:auto_route/annotations.dart';

@RoutePage()
class ChangeThemeScreen extends ConsumerStatefulWidget {
  const ChangeThemeScreen({super.key});

  @override
  ConsumerState<ChangeThemeScreen> createState() => _ChangeThemeScreenState();
}

class _ChangeThemeScreenState extends ConsumerState<ChangeThemeScreen> {
  String previewText = '12345';
  String selectedColor = 'Red';
  String selectedFontSize = '100%';
  bool connectToLastDevice = false;

  final colorMap = {
    'Red': Colors.red,
    'Green': Colors.green,
    'Blue': Colors.blue,
    'Black': Colors.black,
  };

  @override
  Widget build(BuildContext context) {
    final isDark = ref.watch(themeProvider);
    final themeNotifier = ref.watch(themeProvider.notifier);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Row(
        children: [
          AppSidebar(selectedIndex: 3, onTap: (ctx) {}),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TopBar(text: '', subText: 'Change theme'),
                  const SizedBox(height: 24),

                  _buildSettingCard(
                    context,
                    title: 'Theme',
                    subtitle: 'Switch between dark and light mode',
                    trailing: _buildDropdown(
                      context,
                      currentValue: isDark ? 'Dark' : 'Light',
                      items: ['Light', 'Dark'],
                      underline: true,
                      onChanged: (value) {
                        themeNotifier.state = value == 'Dark';
                      },
                    ),
                  ),
                  _buildSettingCard(
                    context,
                    title: 'Preview',
                    subtitle: 'Text value with KG suffix',
                    trailing: _buildPreviewInput(),
                  ),
                  _buildSettingCard(
                    context,
                    title: 'Color of Weighing Unit',
                    subtitle: 'Change the color of the weighing unit display',
                    trailing: _buildColorDropdown(),
                  ),
                  _buildSettingCard(
                    context,
                    title: 'Size of Weighing Digits',
                    subtitle: 'Set size of digits in %',
                    trailing: _buildDropdown(
                      context,
                      currentValue: selectedFontSize,
                      items: ['80%', '100%', '120%', '150%', '170%', '200%'],

                      underline: true,
                      onChanged: (value) {
                        setState(() => selectedFontSize = value);
                      },
                    ),
                  ),
                  _buildSettingCard(
                    context,
                    title: 'Connect to Last Used Weighing Device',
                    subtitle: 'Automatically connect to previous device',
                    trailing: Switch(
                      activeColor: Colors.blue,
                      thumbColor: WidgetStateProperty.all(Colors.white),
                      trackOutlineColor: WidgetStateProperty.all(Colors.white),

                      value: connectToLastDevice,
                      onChanged: (val) {
                        setState(() => connectToLastDevice = val);
                      },
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 24,
                    ),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Theme.of(
                            context,
                          ).colorScheme.onTertiaryFixed,
                          side: BorderSide(
                            width: 1.5,

                            color: Theme.of(
                              context,
                            ).colorScheme.onTertiaryFixed,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 20,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          "BACK",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: textColor?.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              SizedBox(width: 180, child: trailing),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(
    BuildContext context, {
    required String currentValue,
    required List<String> items,
    String? suffix,
    bool underline = false,
    required Function(String) onChanged,
  }) {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return Row(
      children: [
        Expanded(
          child: DropdownButton<String>(
            value: currentValue,
            isExpanded: true,
            icon: const Icon(Icons.keyboard_arrow_down),
            underline: underline
                ? Container(height: 1, color: Colors.grey)
                : null,
            dropdownColor: Theme.of(context).cardColor,
            iconEnabledColor: textColor,
            style: TextStyle(color: textColor, fontSize: 14),
            onChanged: (value) {
              if (value != null) onChanged(value);
            },
            items: items
                .map(
                  (item) => DropdownMenuItem(
                    value: item,

                    child: Text(item, style: TextStyle(color: textColor)),
                  ),
                )
                .toList(),
          ),
        ),
        if (suffix != null)
          Padding(
            padding: const EdgeInsets.only(left: 4.0),
            child: Text(suffix, style: TextStyle(color: textColor)),
          ),
      ],
    );
  }

  Widget _buildColorDropdown() {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return Row(
      children: [
        Container(
          width: 18,
          height: 18,
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: colorMap[selectedColor],
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.grey.shade400),
          ),
        ),
        Expanded(
          child: DropdownButton<String>(
            value: selectedColor,
            icon: const Icon(Icons.keyboard_arrow_down),
            isExpanded: true,
            underline: Container(height: 1, color: Colors.grey),
            dropdownColor: Theme.of(context).cardColor,

            style: TextStyle(color: textColor, fontSize: 14),
            onChanged: (value) {
              if (value != null) {
                setState(() => selectedColor = value);
              }
            },
            items: colorMap.keys
                .map(
                  (item) => DropdownMenuItem(
                    value: item,
                    child: Text(item, style: TextStyle(color: textColor)),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewInput() {
    final textColor = colorMap[selectedColor];
    final size =
        (int.parse(selectedFontSize.substring(0, selectedFontSize.length - 1)) /
            10) +
        10;

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          '$previewText KG',
          style: TextStyle(color: textColor, fontSize: size),
        ),
      ],
    );
  }
}
