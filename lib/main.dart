import 'package:material_ui/material_ui.dart';

void main() => runApp(const PaletteApp());

class PaletteApp extends StatelessWidget {
  const PaletteApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorSchemeSeed: const Color(0xff3d4875),
      scaffoldBackgroundColor: const Color(0xfff5f6fa),
    ),
    home: const PalettePage(),
  );
}

class PalettePage extends StatefulWidget {
  const PalettePage({super.key});
  @override
  State<PalettePage> createState() => _PalettePageState();
}

class _PalettePageState extends State<PalettePage> {
  final values = [36, 122, 184];

  @override
  Widget build(BuildContext context) {
    final color = Color.fromARGB(255, values[0], values[1], values[2]);
    final hex = values
        .map((v) => v.toRadixString(16).padLeft(2, '0'))
        .join()
        .toUpperCase();
    return Scaffold(
      appBar: AppBar(title: const Text('Палітра RGB'), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 210,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                  const SizedBox(height: 18),
                  SelectableText(
                    '#$hex',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text('RGB(${values.join(', ')})'),
                  const Divider(height: 36),
                  for (int i = 0; i < 3; i++)
                    ChannelSlider(
                      name: const ['Червоний', 'Зелений', 'Синій'][i],
                      color: const [
                        Color(0xffce3645),
                        Color(0xff148655),
                        Color(0xff3362c5),
                      ][i],
                      value: values[i],
                      onChange: (v) => setState(() => values[i] = v),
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

class ChannelSlider extends StatelessWidget {
  const ChannelSlider({
    super.key,
    required this.name,
    required this.color,
    required this.value,
    required this.onChange,
  });
  final String name;
  final Color color;
  final int value;
  final ValueChanged<int> onChange;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Row(
        children: [
          Expanded(child: Text(name)),
          Text('$value', style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
      Slider(
        value: value.toDouble(),
        max: 255,
        divisions: 255,
        activeColor: color,
        semanticFormatterCallback: (v) => '$name ${v.round()}',
        onChanged: (v) => onChange(v.round()),
      ),
      const SizedBox(height: 10),
    ],
  );
}
