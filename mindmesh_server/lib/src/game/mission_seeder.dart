import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Seeds the two MindMesh missions idempotently on server startup.
class MissionSeeder {
  const MissionSeeder._();

  static const _missions = <_SeedMission>[
    _SeedMission(
      slug: '9pm-blackout',
      title: 'The 9 PM Blackout',
      question:
          'At 9:00 PM the Wi-Fi died in the Hostel and the Lab, but not in the '
          'Library. What happened?',
      clues: [
        'Library runs on Router R1. Hostel and Lab share Router R2.',
        'Library Wi-Fi stayed online all evening. Hostel and Lab went offline together.',
        'The outage began at exactly 9:00 PM. The maintenance crew left at 8:50 PM.',
        'Router R2 is on the same power circuit as the basement AC, which a timer switched on at 9:00 PM.',
      ],
      options: [
        'The internet provider had an outage',
        'Router R1 failed',
        'A cable to the Library was cut',
        'Router R2 lost power when the AC overloaded its circuit',
      ],
      correctOptionIndex: 3,
    ),
    _SeedMission(
      slug: 'missing-trophy',
      title: 'The Missing Trophy',
      question:
          'The college trophy vanished from its locked display case between '
          '5:00 and 5:30 PM. Who took it?',
      clues: [
        'The case was opened with a key, not forced. Only two keys exist: one in the security office, one with Professor Meena.',
        'The hall camera shows the trophy still there at 5:00 PM and gone at 5:30 PM. The security camera shows the guard, Ravi, at his desk from 4:45 to 5:45 PM.',
        'Professor Meena was in a faculty meeting on another floor from 4:30 to 6:00 PM. The attendance sheet was signed at 5:15 PM.',
        'The security key log shows the guard lent his key to the cleaner, Lakshmi, at 5:10 PM to get cleaning supplies.',
      ],
      options: [
        'Ravi, the security guard',
        'Professor Meena',
        'Arjun, a student',
        'Lakshmi, the cleaner',
      ],
      correctOptionIndex: 3,
    ),
    _SeedMission(
      slug: 'blackout-rounds',
      title: 'Blackout: Three Rounds',
      question:
          'At 9:00 PM the Wi-Fi died in the Hostel and the Lab, but not in the '
          'Library. What happened?',
      clues: [
        'Library Wi-Fi runs on Router R1. Hostel and Lab share Router R2.',
        'Hostel and Lab went offline together. The Library stayed online all evening.',
        'The outage began at exactly 9:00 PM.',
        'The maintenance crew left the building at 8:50 PM.',
        'The crew replaced a network cable near the Library at 8:40 PM.',
        'The internet provider reported no faults in the area tonight.',
        'During the outage, every light on Router R2 was dark.',
        'A timer switches on the basement AC at 9:00 PM every night.',
        'Router R2 and the basement AC are on the same power circuit.',
        'That power circuit was already close to its limit before 9:00 PM.',
        'The breaker for the basement circuit was found tripped.',
        'With the AC off and the breaker reset, Router R2 came back on.',
      ],
      options: [
        'The internet provider had an outage',
        'Router R1 failed',
        'A cable to the Library was cut',
        'Router R2 lost power when the AC overloaded its circuit',
      ],
      correctOptionIndex: 3,
    ),
  ];

  /// Ensures all missions and their clues exist in the database.
  static Future<void> seed(Session session) async {
    for (final seed in _missions) {
      var mission = await Mission.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(seed.slug),
      );

      mission ??= await Mission.db.insertRow(
        session,
        Mission(
          slug: seed.slug,
          title: seed.title,
          question: seed.question,
          options: seed.options,
          correctOptionIndex: seed.correctOptionIndex,
        ),
      );

      final missionId = mission.id!;
      final existingClues = await MissionClue.db.find(
        session,
        where: (t) => t.missionId.equals(missionId),
      );
      final existingSlots = existingClues.map((c) => c.slotNumber).toSet();

      for (var i = 0; i < seed.clues.length; i++) {
        final slot = i + 1;
        if (!existingSlots.contains(slot)) {
          await MissionClue.db.insertRow(
            session,
            MissionClue(
              missionId: missionId,
              slotNumber: slot,
              text: seed.clues[i],
            ),
          );
        }
      }
    }
  }
}

class _SeedMission {
  const _SeedMission({
    required this.slug,
    required this.title,
    required this.question,
    required this.clues,
    required this.options,
    required this.correctOptionIndex,
  });

  final String slug;
  final String title;
  final String question;
  final List<String> clues;
  final List<String> options;
  final int correctOptionIndex;
}
