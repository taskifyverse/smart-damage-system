class ChatbotService {
  // ============================================================
  // QUICK ACTIONS
  // ============================================================

  static const List<String> quickActions = [
    'How to Use the App',
    'How to Report Damage',
    'Track My Report',
    'Priority Levels',
    'Report Status',
    'Crack & Damage Information',
  ];

  // ============================================================
  // WELCOME MESSAGE
  // ============================================================

  static const String welcomeMessage =
      'Hi! I\'m the Smart Damage Assistant. '
      'I can help you use the app, submit and track damage reports, '
      'understand priority levels and report statuses, and provide '
      'general information about visible structural cracks. '
      'How can I help you?';

  // ============================================================
  // MAIN RESPONSE METHOD
  // ============================================================

  static String getResponse(String message) {
    final String input = _normalize(message);

    if (input.isEmpty) {
      return 'Please type a question or select one of the options below.';
    }

    // ----------------------------------------------------------
    // GREETINGS
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'hello',
      'hi',
      'hey',
      'salam',
      'assalam',
      'assalamualaikum',
      'good morning',
      'good afternoon',
      'good evening',
    ])) {
      return 'Hello! I\'m your Smart Damage Assistant. '
          'You can ask me how to use the app, report damage, '
          'track a report, understand priority levels, or learn '
          'about report statuses.';
    }

    // ----------------------------------------------------------
    // HOW TO USE THE APP
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'how to use the app',
      'how to use app',
      'use the app',
      'use app',
      'app instructions',
      'app instruction',
      'user guide',
      'guide me',
      'how does this app work',
      'how does the app work',
      'what can i do in this app',
    ])) {
      return '''
How to Use Smart Damage:

1. Create an account or log in.
2. Your User Dashboard gives you access to Report Damage, My Reports, My Profile and Notifications.
3. Select Report Damage when you want to submit structural damage.
4. Choose your saved property or use a different location.
5. Enter the required property and damage information.
6. Capture a new image or select a damage image from your device.
7. Review the information and submit the report.
8. The system analyzes the image for visible cracks.
9. If a crack is detected, the system calculates a priority level using the report information.
10. Open My Reports to view your submitted reports and their current status.
11. Notifications inform you when important report updates occur.

You can ask me about any of these steps.
''';
    }

    // ----------------------------------------------------------
    // HOW TO REPORT DAMAGE
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'how to report damage',
      'report damage',
      'submit damage',
      'submit a report',
      'create report',
      'new report',
      'upload crack',
      'upload damage',
      'report a crack',
      'how do i report',
      'how can i report',
    ])) {
      return '''
To report structural damage:

1. Open Report Damage from the User Dashboard.
2. Select Use Saved Property or Use Different Location.
3. Enter or confirm the property details.
4. Allow the app to capture your current GPS location.
5. Select the observed condition: Minor, Moderate or Major.
6. Add a description of the damage.
7. Capture a clear image or choose one from your gallery.
8. Review all information.
9. Select Submit Report.

The system will then analyze the image and process the report.
''';
    }

    // ----------------------------------------------------------
    // IMAGE / PHOTO GUIDANCE
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'how to take photo',
      'how to take image',
      'damage photo',
      'damage image',
      'clear image',
      'camera',
      'gallery',
      'upload image',
      'upload photo',
      'what image',
      'what photo',
    ])) {
      return '''
For a better damage image:

• Keep the damaged area clearly visible.
• Make sure there is enough light.
• Avoid excessive blur.
• Try to keep the crack or damaged surface in focus.
• Avoid covering the damaged area with objects.
• You can use the camera or select an existing image from your gallery.

The AI component analyzes the submitted image for visible cracks.
''';
    }

    // ----------------------------------------------------------
    // TRACK REPORT
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'track my report',
      'track report',
      'my reports',
      'previous report',
      'previous reports',
      'submitted report',
      'submitted reports',
      'where is my report',
      'check my report',
      'report progress',
    ])) {
      return '''
To track a report:

1. Open the User Dashboard.
2. Select My Reports.
3. Choose the report you want to view.
4. Check its current status and report details.

The report follows the workflow:

Pending → Under Review → Resolved

You may also receive a notification when an important status update occurs.
''';
    }

    // ----------------------------------------------------------
    // REPORT STATUS
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'report status',
      'status meaning',
      'status',
      'pending',
      'under review',
      'resolved',
      'what does pending mean',
      'what does under review mean',
      'what does resolved mean',
    ])) {
      if (input.contains('under review')) {
        return 'Under Review means the submitted report is currently being reviewed through the system\'s administrative workflow.';
      }

      if (input.contains('resolved')) {
        return 'Resolved means the report has completed the administrative status workflow and has been marked as resolved.';
      }

      if (input.contains('pending')) {
        return 'Pending means the report has been submitted successfully but has not yet moved to the Under Review stage.';
      }

      return '''
Smart Damage uses three report statuses:

• Pending — The report has been submitted and is waiting for review.

• Under Review — The report is currently being reviewed through the administrative workflow.

• Resolved — The report has completed the workflow and has been marked as resolved.

The normal workflow is:

Pending → Under Review → Resolved
''';
    }

    // ----------------------------------------------------------
    // PRIORITY LEVELS
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'priority',
      'priority level',
      'priority levels',
      'high priority',
      'medium priority',
      'low priority',
      'normal priority',
      'priority score',
      'how priority works',
      'how is priority calculated',
    ])) {
      if (input.contains('high priority')) {
        return 'High Priority represents the highest priority category in the Smart Damage system. '
            'It is assigned when the calculated priority score falls within the High range.';
      }

      if (input.contains('medium priority')) {
        return 'Medium Priority indicates an intermediate priority category based on the calculated priority score.';
      }

      if (input.contains('low priority')) {
        return 'Low Priority indicates the lower crack-report priority category based on the calculated priority score.';
      }

      if (input.contains('normal priority')) {
        return 'Normal is used when the AI result is No Crack. In that case, the system does not calculate a crack priority level.';
      }

      return '''
For reports where a crack is detected, Smart Damage calculates priority using four factors:

• Observed condition / severity
• Building risk
• Report frequency
• Location sensitivity

The priority categories are:

• Low
• Medium
• High

If the AI result is No Crack, the report is treated as Normal rather than receiving a crack priority level.

Priority helps organize reports for the system workflow. It is not a professional structural safety certification.
''';
    }

    // ----------------------------------------------------------
    // AI / CRACK DETECTION
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'ai',
      'artificial intelligence',
      'crack detection',
      'detect crack',
      'detect cracks',
      'model',
      'mobilenet',
      'mobilenetv2',
      'confidence',
      'ai result',
      'prediction',
      'no crack',
    ])) {
      return '''
The Smart Damage AI analyzes the submitted image and classifies it as:

• Crack
• No Crack

It also provides a confidence value for the classification.

The AI confidence represents confidence in the Crack/No-Crack classification. It does not represent structural severity.

The system should be used as a reporting and screening tool, not as a replacement for a qualified structural engineer.
''';
    }

    // ----------------------------------------------------------
    // CRACK / DAMAGE INFORMATION
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'crack information',
      'damage information',
      'crack and damage information',
      'structural crack',
      'structural damage',
      'cracks',
      'crack',
      'damage',
      'dangerous crack',
      'serious crack',
      'building crack',
      'wall crack',
    ])) {
      return '''
Visible cracks can occur for different reasons and should be documented clearly when reporting them.

If you notice visible damage:

• Take a clear photograph.
• Record the correct location.
• Describe what you observed.
• Submit the damage through Report Damage.
• Avoid relying only on an AI result to determine structural safety.

If there are signs of immediate danger, major movement, partial collapse, falling material or another urgent safety concern, move away from the unsafe area and seek assessment from appropriate emergency services or a qualified structural professional.

Smart Damage supports reporting and prioritization; it does not replace professional structural inspection.
''';
    }

    // ----------------------------------------------------------
    // OBSERVED CONDITION
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'observed condition',
      'minor',
      'moderate',
      'major',
      'severity',
      'condition',
    ])) {
      return '''
When submitting a report, you can select an observed condition:

• Minor
• Moderate
• Major

This is information provided by the user about the observed condition.

It is different from AI confidence. The AI predicts Crack or No Crack, while the observed condition is one of the factors used by the system when calculating priority for a crack report.
''';
    }

    // ----------------------------------------------------------
    // DUPLICATE REPORTS
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'duplicate',
      'duplicate report',
      'same crack',
      'same damage',
      'already reported',
      'similar damage',
      'similar report',
    ])) {
      return '''
Smart Damage checks for potentially similar existing reports using location proximity and image similarity.

If similar damage has already been reported, the system may identify it as a potential duplicate instead of creating an unnecessary separate report.

This feature detects potentially repeated or similar submissions. It does not determine whether a report is fake or fraudulent.
''';
    }

    // ----------------------------------------------------------
    // NOTIFICATIONS
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'notification',
      'notifications',
      'alert',
      'alerts',
      'notification bell',
    ])) {
      return '''
Notifications help you follow important report updates.

You can open Notifications from the bell icon on the User Dashboard. The notification badge shows the number of unread notifications.

After reading your notifications, you can return to the dashboard and continue using the app.
''';
    }

    // ----------------------------------------------------------
    // PROFILE / SAVED PROPERTY
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'profile',
      'my profile',
      'saved property',
      'property',
      'saved address',
      'building type',
      'my address',
    ])) {
      return '''
My Profile contains your saved account and property information.

Your saved property can make damage reporting faster because you can reuse its property information when creating a report.

A fresh GPS location is still captured when a new damage report is created.
''';
    }

    // ----------------------------------------------------------
    // GPS / LOCATION
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'gps',
      'location',
      'current location',
      'different location',
      'saved location',
      'location permission',
    ])) {
      return '''
When creating a damage report, you can use your saved property or enter a different location.

The app captures the current GPS coordinates for the new report. If location permission is requested, allow it so the report can include the required location information.
''';
    }

    // ----------------------------------------------------------
    // SAFETY / EMERGENCY
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'emergency',
      'collapse',
      'collapsing',
      'unsafe',
      'danger',
      'dangerous',
      'falling',
      'building moving',
    ])) {
      return '''
If you believe a building or damaged area may be immediately unsafe:

• Move away from the affected area.
• Do not enter or remain in an area at risk of collapse or falling material.
• Contact the appropriate emergency service or responsible authority when necessary.
• Arrange assessment by a qualified structural professional.

Do not use the Smart Damage AI result as confirmation that a building is structurally safe.
''';
    }

    // ----------------------------------------------------------
    // THANK YOU
    // ----------------------------------------------------------

    if (_containsAny(input, [
      'thank you',
      'thanks',
      'thankyou',
      'ok thanks',
    ])) {
      return 'You\'re welcome! You can ask me another question about Smart Damage whenever you need help.';
    }

    // ----------------------------------------------------------
    // FALLBACK
    // ----------------------------------------------------------

    return '''
I couldn't find a specific answer for that question.

I can help you with:

• How to use the app
• How to report damage
• Tracking your reports
• Priority levels
• Report statuses
• Notifications
• Saved property and GPS
• Crack/No-Crack AI results
• Potential duplicate reports
• General crack and damage information

Please try asking your question in a different way or select one of the quick options.
''';
  }

  // ============================================================
  // NORMALIZE INPUT
  // ============================================================

  static String _normalize(String text) {
    return text
        .toLowerCase()
        .trim()
        .replaceAll(RegExp(r'[^\w\s]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ');
  }

  // ============================================================
  // KEYWORD MATCHING
  // ============================================================

  static bool _containsAny(
    String input,
    List<String> keywords,
  ) {
    for (final keyword in keywords) {
      if (input.contains(keyword)) {
        return true;
      }
    }

    return false;
  }
}