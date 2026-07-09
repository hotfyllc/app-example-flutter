enum Goal {
  cut('cut', 'Shred'),
  build('build', 'Build Muscle'),
  maintain('maintain', 'Stay Active');

  const Goal(this.key, this.label);

  final String key;
  final String label;

  static Goal? fromKey(String? key) {
    for (final g in Goal.values) {
      if (g.key == key) return g;
    }
    return null;
  }
}
