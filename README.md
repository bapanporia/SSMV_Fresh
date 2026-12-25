# SSMV Android App

Flutter source starter for Sukumar Sengupta Mahavidyalaya.

- App display name: SSMV
- Website: https://ssmkeshpur.ac.in
- Student login: https://ssmv-cloud.in/StudentPortal/Login.aspx
- Staff login: https://ssmv-cloud.in/Login.aspx?redirecturl=College&type=S
- Alumni login: https://ssmv-cloud.in/alumni/alumnilogin.aspx

## GitHub upload

Upload the **contents** of this folder to the root of `https://github.com/bapanporia/SSMV` (not the enclosing folder and not the ZIP itself). Keep the `.github/workflows/main.yml` file and its folders. The repository root should contain `pubspec.yaml`, `lib/`, and `.github/`.

## Build APK

Open the repository's Actions tab, select **Build Android APK**, and choose **Run workflow**. When the run succeeds, open it and download the `SSMV-Android-APK` artifact. GitHub provides a ZIP containing `app-release.apk`.

The workflow generates the Android platform directory using Flutter before building. This starter uses the existing external student/staff/alumni portals; it does not store login credentials. Notice loading depends on the WordPress REST API being accessible at the configured domain. Verify the endpoint and all college links before public release.

## Release note

This workflow produces an unsigned release APK suitable for installation/testing. A Play Store release requires a properly configured signing key and Android App Bundle (`.aab`) signing setup.
