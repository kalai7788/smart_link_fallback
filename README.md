# smart_link_fallback

Try ordered link destinations without unreliable preflight checks and report failed attempts in Dart.

## Install from GitHub

Add this entry to your app’s dependencies in pubspec.yaml and run `flutter pub get`. Pin a reviewed commit instead of main for reproducible builds.

~~~yaml
dependencies:
  smart_link_fallback:
    git:
      url: https://github.com/kalai7788/smart_link_fallback.git
      ref: main
~~~

## Using it with [url_launcher](https://pub.dev/packages/url_launcher)

This is an independent helper. Add the plugin separately and import `package:smart_link_fallback/smart_link_fallback.dart`. The snippet uses app-specific callbacks and assumes the plugin is imported.

~~~dart
final report = await launchInOrder([
  Uri.parse('mailto:help@example.org'),
  Uri.https('example.org', '/contact'),
], (uri) => launchUrl(uri));
if (report.opened == null) showCopyLinkButton();
~~~

Only pass trusted destinations. A null failure value means the launcher returned false. Exceptions are recorded. Browser popup rules can require a new user gesture for the fallback.

## Tests

Run `dart pub get` and `dart test` in this repository. See the [test cases](test/smart_link_fallback_test.dart) for executable examples.

[MIT license](LICENSE)
