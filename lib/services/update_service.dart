import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:open_filex/open_filex.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import '../models/update_info.dart';

class UpdateService {
  UpdateService._();
  static final UpdateService instance = UpdateService._();

  static const String githubOwner = 'mynode32';
  static const String githubRepo = 'sunnet-zikir';

  static Uri get latestReleaseUri => Uri.parse(
        'https://api.github.com/repos/$githubOwner/$githubRepo/releases/latest',
      );

  Future<String> getCurrentVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      return info.version;
    } catch (_) {
      return '1.0.0';
    }
  }

  /// Returns [UpdateInfo] if a newer GitHub Release with an APK asset exists.
  Future<UpdateInfo?> checkForUpdate({http.Client? client}) async {
    final httpClient = client ?? http.Client();
    try {
      final currentVersion = await getCurrentVersion();
      final response = await httpClient
          .get(
            latestReleaseUri,
            headers: const {
              'Accept': 'application/vnd.github+json',
              'User-Agent': 'sunnet-zikir-app',
            },
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final rawTag = (data['tag_name'] as String? ?? '').trim();
      final latestVersion = rawTag.replaceFirst(RegExp(r'^[vV]'), '');
      if (latestVersion.isEmpty ||
          !isNewerVersion(latestVersion, currentVersion)) {
        return null;
      }

      final assets = (data['assets'] as List<dynamic>? ?? []);
      String apkUrl = '';
      for (final asset in assets) {
        if (asset is Map<String, dynamic>) {
          final name = (asset['name'] as String? ?? '').toLowerCase();
          if (name.endsWith('.apk')) {
            apkUrl = asset['browser_download_url'] as String? ?? '';
            break;
          }
        }
      }

      if (apkUrl.isEmpty) return null;

      return UpdateInfo(
        latestVersion: latestVersion,
        currentVersion: currentVersion,
        apkDownloadUrl: apkUrl,
        releaseNotes: (data['body'] as String? ?? '').trim(),
        releasePageUrl: data['html_url'] as String? ?? '',
      );
    } catch (e) {
      debugPrint('Update check failed: $e');
      return null;
    } finally {
      if (client == null) {
        httpClient.close();
      }
    }
  }

  /// Compares semantic versions like "1.0.1" > "1.0.0".
  static bool isNewerVersion(String latest, String current) {
    final latestParts = _parseVersion(latest);
    final currentParts = _parseVersion(current);
    final maxLen = latestParts.length > currentParts.length
        ? latestParts.length
        : currentParts.length;
    for (int i = 0; i < maxLen; i++) {
      final l = i < latestParts.length ? latestParts[i] : 0;
      final c = i < currentParts.length ? currentParts[i] : 0;
      if (l != c) return l > c;
    }
    return false;
  }

  static List<int> _parseVersion(String version) {
    final clean = version.split('+').first.split('-').first;
    return clean
        .split('.')
        .map((part) => int.tryParse(part.trim()) ?? 0)
        .toList();
  }

  /// Downloads the APK to temporary storage and opens Android's installer.
  Future<void> downloadAndInstallApk(
    UpdateInfo info, {
    void Function(double progress)? onProgress,
  }) async {
    final request = http.Request('GET', Uri.parse(info.apkDownloadUrl));
    final response = await request.send();
    if (response.statusCode != 200) {
      throw Exception('APK indirilemedi (HTTP ${response.statusCode})');
    }

    final totalBytes = response.contentLength ?? 0;
    final dir = await getTemporaryDirectory();
    final apkFile = File('${dir.path}/sunnet-zikir-${info.latestVersion}.apk');
    final sink = apkFile.openWrite();

    int received = 0;
    try {
      await for (final chunk in response.stream) {
        sink.add(chunk);
        received += chunk.length;
        if (totalBytes > 0 && onProgress != null) {
          onProgress((received / totalBytes).clamp(0.0, 1.0));
        }
      }
      await sink.flush();
    } finally {
      await sink.close();
    }

    final result = await OpenFilex.open(
      apkFile.path,
      type: 'application/vnd.android.package-archive',
    );
    if (result.type != ResultType.done) {
      throw Exception('Kurulum başlatılamadı: ${result.message}');
    }
  }
}
