import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class YoutubeButton extends StatelessWidget {
  final String url;

  const YoutubeButton({super.key, required this.url});

  Future<void> _open(BuildContext context) async {
    bool opened = false;
    try {

      opened = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      opened = false;
    }
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Не можам да го отворам линкот.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      onPressed: () => _open(context),
      icon: const Icon(Icons.play_circle_fill),
      label: const Text('Погледни го видеото на YouTube'),
    );
  }
}
