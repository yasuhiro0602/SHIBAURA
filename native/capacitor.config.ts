import type { CapacitorConfig } from '@capacitor/cli';

// Shibaura native base, built from the MIKATA flight checklist (2026-12-24).
// Generated with the Capacitor CLI from scratch (no sibling-university files
// copied as the base), then aligned with the device-proven Sophia values by
// the native audit (audit_native_vs_sophia.py); appId/appName/background are
// Shibaura's own.
const config: CapacitorConfig = {
  appId: 'com.shibaura.mikata',
  appName: '芝浦生のミカタ',
  webDir: 'www',
  // WebView background = Shibaura theme colour (#008482, the Web theme-color
  // and splash background); without this the default background flashes
  // between the launch illustration and first web paint (same failure class
  // as Sophia/Komazawa).
  backgroundColor: '#008482',
  plugins: {
    // Splash hold: keep the native launch illustration up until the web
    // splash releases it (SplashScreen.hide in the web layer).
    // launchShowDuration must NOT be set to 0 — 0 disables the plugin hold
    // entirely (Kwansei master43 accident). Omit the key (default 500).
    SplashScreen: {
      launchAutoHide: false,
      backgroundColor: '#008482',
      showSpinner: false,
    },
    // Native sign-in: the plugin only fetches the provider credential
    // natively; the app finishes sign-in with the Firebase JS SDK
    // (signInWithCredential) so web and native share one auth state.
    FirebaseAuthentication: {
      skipNativeAuth: true,
      providers: ['google.com', 'apple.com'],
    },
    // CapacitorHttp global patch INTENTIONALLY NOT ENABLED: enabling it
    // turns on a global fetch/XHR patch that broke Firebase Auth
    // signInWithCredential (Komazawa build 11). The iCal import calls the
    // CapacitorHttp plugin API directly instead. Do not re-add this block.
  },
};

export default config;
