import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Everything that differs between white-label builds of the app.
/// Pick one at build time: `--dart-define=BRAND=cmb`.
@immutable
class Brand {
  const Brand({
    required this.id,
    required this.name,
    required this.shortName,
    required this.primary,
    required this.bright,
    required this.accent,
    required this.onAccent,
    required this.secondary,
    required this.fontFamily,
    required this.welcomeHeadline,
    required this.welcomeBody,
    required this.welcomeIcon,
    required this.showDemoHints,
    this.logoAsset,
    this.promoBannerAsset,
    this.heroImageAsset,
    this.heroAlignment = Alignment.center,
    this.hasMortgages = false,
    this.smsStyleAlerts = false,
    this.letterhead,
  });

  final String id;

  /// "Cooperative Mortgage Bank".
  final String name;

  /// Used in tight spots: "CMBank · 8123456790".
  final String shortName;

  /// Buttons, the balance card, the welcome screen. Dark enough for white
  /// text to pass WCAG AA.
  final Color primary;

  /// The brand's signature colour, for large fills and highlights.
  final Color bright;
  final Color accent;
  final Color onAccent;
  final Color secondary;

  /// A Google Fonts family name.
  final String fontFamily;
  final String welcomeHeadline;
  final String welcomeBody;

  /// Animated graphic on the welcome screen when there's no [heroImageAsset].
  final IconData welcomeIcon;

  /// Full-bleed photo at the top of the welcome screen.
  final String? heroImageAsset;

  /// Which part of [heroImageAsset] to keep in frame (the faces).
  final Alignment heroAlignment;

  /// Show demo passcodes/PINs/OTPs and developer tools in the UI. On for
  /// the public portfolio build so reviewers can get in; off for pitches,
  /// where the presenter knows the codes and it should feel real.
  final bool showDemoHints;

  /// Shown on a white tile; null draws [name] as a wordmark instead.
  final String? logoAsset;
  final String? promoBannerAsset;

  final bool hasMortgages;

  /// Transfer notifications read like the bank's SMS alerts: "CREDIT ALERT:
  /// N90,000.00. Acct No: ***330 TRF FROM … Avail BAL: … Ledger BAL: …".
  final bool smsStyleAlerts;

  /// The bank's official letterhead. When set, account statements use the
  /// bank's classic printed layout instead of the app's modern one.
  final Letterhead? letterhead;

  TextTheme textTheme(TextTheme base) =>
      GoogleFonts.getTextTheme(fontFamily, base);

  static const tally = Brand(
    id: 'tally',
    name: 'Tally',
    shortName: 'Tally',
    primary: Color(0xFF0E3B2E),
    bright: Color(0xFF14463A),
    accent: Color(0xFFC8F169),
    onAccent: Color(0xFF082A20),
    secondary: Color(0xFF3B6E5A),
    fontFamily: 'Plus Jakarta Sans',
    welcomeHeadline: 'Banking that keeps up with you.',
    welcomeBody:
        'Send money to any Nigerian bank, pay bills and grow your savings, '
        'all from one app.',
    welcomeIcon: Icons.account_balance_wallet_rounded,
    showDemoHints: true,
  );

  static const cmb = Brand(
    id: 'cmb',
    name: 'Cooperative Mortgage Bank',
    shortName: 'CMBank',
    // Brand green #00A859 is too light for white body text (3.1:1), so
    // actions use a deeper shade of it (5.3:1).
    primary: Color(0xFF007A45),
    bright: Color(0xFF00A859),
    accent: Color(0xFFBBCE61),
    onAccent: Color(0xFF0B3B22),
    secondary: Color(0xFF3A569C),
    fontFamily: 'Mulish',
    welcomeHeadline: "There's no feeling like having a place to call your own.",
    welcomeBody:
        'Save towards your home, manage your mortgage and bank on the go '
        'with Cooperative Mortgage Bank.',
    welcomeIcon: Icons.house_rounded,
    heroImageAsset: 'assets/brands/cmb/welcome_hero.jpg',
    heroAlignment: Alignment(-0.2, 0.3),
    showDemoHints: false,
    logoAsset: 'assets/brands/cmb/logo.jpg',
    promoBannerAsset: 'assets/brands/cmb/promo_home_ownership.jpg',
    hasMortgages: true,
    smsStyleAlerts: true,
    // From the bank's printed statements.
    letterhead: Letterhead(
      legalName: 'COOPERATIVE MORTGAGE BANK LIMITED',
      rcNumber: 'RC 210930',
      branch: 'BODIJA BRANCH',
      addressLines: [
        '11B, University Crescent,',
        'UI-Secretariat Road,',
        'Bodija, Ibadan, Oyo State.',
      ],
      phone: 'Tel: 08158793019, 09154138207',
      website: 'www.cmbankng.com',
      email: 'info@cmbankng.com',
      tagline: '...committed to giving you more',
      directors:
          'DIRECTORS: Mr. Olufemi Adewole (Chairman), Mr. Hakeem '
          'Ikumogunniyi (Ag. MD/CEO), High Chief Tajudeen Ayeola, Elder Felix '
          'Ajibode, Dr. Babatunde Obrimah, Ms. Kudi Badmus, Ahmadu Tijjani '
          'Abbas',
      accountType: 'COOP REGULAR SAVINGS ACCOUNT',
    ),
  );

  static final Brand current = switch (const String.fromEnvironment(
    'BRAND',
    defaultValue: 'tally',
  )) {
    'cmb' => cmb,
    _ => tally,
  };
}

/// A bank's printed letterhead, used on statements.
@immutable
class Letterhead {
  const Letterhead({
    required this.legalName,
    required this.rcNumber,
    required this.branch,
    required this.addressLines,
    required this.phone,
    required this.website,
    required this.email,
    required this.tagline,
    required this.directors,
    required this.accountType,
  });

  final String legalName;
  final String rcNumber;
  final String branch;
  final List<String> addressLines;
  final String phone;
  final String website;
  final String email;
  final String tagline;
  final String directors;

  /// Product name printed on statements, e.g. "COOP REGULAR SAVINGS ACCOUNT".
  final String accountType;
}
