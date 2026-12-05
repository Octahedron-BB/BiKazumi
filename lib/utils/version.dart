import 'dart:math';

String _normalizeVersion(String version) {
  var normalized = version.trim();
  if (normalized.startsWith('v') || normalized.startsWith('V')) {
    normalized = normalized.substring(1);
  }
  final plusIndex = normalized.indexOf('+');
  if (plusIndex >= 0) {
    normalized = normalized.substring(0, plusIndex);
  }
  return normalized;
}

bool needUpdate(String localVersion, String remoteVersion) {
  final localVersionList = _normalizeVersion(localVersion).split('.');
  final remoteVersionList = _normalizeVersion(remoteVersion).split('.');
  final maxLength = max(localVersionList.length, remoteVersionList.length);
  for (var i = 0; i < maxLength; i++) {
    final localSegment = i < localVersionList.length
        ? (int.tryParse(localVersionList[i]) ?? 0)
        : 0;
    final remoteSegment = i < remoteVersionList.length
        ? (int.tryParse(remoteVersionList[i]) ?? 0)
        : 0;
    if (remoteSegment > localSegment) {
      return true;
    } else if (remoteSegment < localSegment) {
      return false;
    }
  }
  return false;
}
