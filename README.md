# cicd_test_project

A new Flutter project.

## CI/CD

This repository includes a GitHub Actions workflow at
`.github/workflows/flutter_ci.yml`.

The workflow runs on pushes and pull requests targeting `main` or `master`:

1. Checks out the source code.
2. Installs a stable Flutter SDK.
3. Restores packages with `flutter pub get`.
4. Runs static analysis with `flutter analyze`.
5. Runs widget tests with `flutter test`.
6. Builds the web application.
7. Uploads `build/web` as a downloadable artifact for 7 days.

After pushing to GitHub, open the repository's **Actions** tab to view each run.
Select a completed run and open **flutter-web-&lt;commit SHA&gt;** under **Artifacts**
to download the built app. Learn about GitHub Actions in
[Understanding GitHub Actions](https://docs.github.com/en/actions/about-github-actions/understanding-github-actions).

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
