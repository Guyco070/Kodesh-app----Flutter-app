/// Public contact details shown on the accessibility statement and privacy
/// policy. Israeli accessibility regulations require the statement to name a
/// contact for accessibility requests.
class SiteContact {
  SiteContact._();

  /// Name of the person handling accessibility requests.
  static const String accessibilityCoordinatorName = 'Guy Cohen';

  /// The same name in Hebrew, for the Hebrew statement.
  static const String accessibilityCoordinatorNameHe = 'גיא כהן';

  /// Email for accessibility and privacy requests. The "+support" tag
  /// reaches the main Gmail inbox and lets a filter label these messages.
  static const String email = 'PressOnDev777+support@gmail.com';

  /// Optional phone number. Leave empty to omit.
  static const String phone = '';

  static bool get isConfigured =>
      accessibilityCoordinatorName.isNotEmpty && email.isNotEmpty;
}
