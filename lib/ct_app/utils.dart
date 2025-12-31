import 'package:ct_app/ct_app/global.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

Future<bool> hasPermissionsToReadNetworkInfo() async {
  await Permission.location.request();

  final PermissionStatus locationStatus = await Permission.location.status;

  if (locationStatus.isDenied || locationStatus.isPermanentlyDenied || locationStatus.isRestricted) {
    l.f("location permissions have been denied either temporarily or permanently or cannot be used due to access restrictions; locationStatus=$locationStatus");
    return false;
  }

  return true;
}

Future<bool> isConnectedToCorrectNetwork() async {
  final bool hasPermission = await hasPermissionsToReadNetworkInfo();

  if (!hasPermission) return false;

  final NetworkInfo netInfo = NetworkInfo();
  final String? networkSSID = await netInfo.getWifiName();

  l.d("netInfo=$netInfo;networkSSID=$networkSSID");

  return networkSSID != null && networkSSID.isNotEmpty && networkSSID.contains(correct_network_condition_must_include);
}