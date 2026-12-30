import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_colors.dart';

/// StrongStart (60-day bodyweight programme, ages 13+) is a web app that
/// installs from the browser. It is linked from the web version only: [kIsWeb]
/// is a compile-time constant, so iPhone and Android builds leave it out.
const bool showStrongStart = kIsWeb;

const String strongStartSummary =
    'A 60-day bodyweight training programme with short guided sessions, '
    'movement videos and rest days. Learners aged 13 to 17 start with a '
    'parent or guardian.';

Future<bool> openStrongStart() =>
    launchUrl(Uri.parse('https://strongstart.bsoedu.org/'),
        webOnlyWindowName: '_blank');

/// StrongStart as an extra course at the end of the teens' course list.
class StrongStartCourse extends StatelessWidget {
  const StrongStartCourse({super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Health & movement (1)',
              style: TextStyle(
                color: AppColors.accentGold,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              color: AppColors.nearWhite,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: const ListTile(
                contentPadding: EdgeInsets.all(16),
                leading: Icon(Icons.fitness_center,
                    color: AppColors.darkGreen, size: 36),
                title: Text(
                  'StrongStart',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: AppColors.darkGreen),
                ),
                subtitle: Padding(
                  padding: EdgeInsets.only(top: 6),
                  child: Text('$strongStartSummary\n'
                      'Ages 13 and over • 60 days • Opens in a new tab'),
                ),
                trailing: Icon(Icons.open_in_new, color: AppColors.darkGreen),
                onTap: openStrongStart,
              ),
            ),
          ],
        ),
      );
}
