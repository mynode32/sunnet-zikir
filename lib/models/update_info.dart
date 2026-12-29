class UpdateInfo {
  const UpdateInfo({
    required this.latestVersion,
    required this.currentVersion,
    required this.apkDownloadUrl,
    required this.releaseNotes,
    required this.releasePageUrl,
  });

  final String latestVersion;
  final String currentVersion;
  final String apkDownloadUrl;
  final String releaseNotes;
  final String releasePageUrl;
}
