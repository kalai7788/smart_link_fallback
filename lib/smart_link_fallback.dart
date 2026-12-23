/// Result of trying explicitly supplied, trusted destinations in order.
typedef LaunchReport = ({Uri? opened, Map<Uri, Object?> failures});

/// A false return is recorded with a null error. Exceptions are preserved.
/// Unexpected programming errors propagate to the caller.
Future<LaunchReport> launchInOrder(
  Iterable<Uri> destinations,
  Future<bool> Function(Uri) launch,
) async {
  final failed = <Uri, Object?>{};
  for (final uri in destinations.toSet()) {
    if (!uri.hasScheme) {
      failed[uri] = ArgumentError('Expected an absolute URI');
      continue;
    }
    try {
      if (await launch(uri)) {
        return (opened: uri, failures: Map<Uri, Object?>.unmodifiable(failed));
      }
      failed[uri] = null;
    } on Exception catch (error) {
      failed[uri] = error;
    }
  }
  return (opened: null, failures: Map<Uri, Object?>.unmodifiable(failed));
}
