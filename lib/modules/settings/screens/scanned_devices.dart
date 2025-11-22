import 'dart:async';
import 'dart:developer';
import 'package:easacc_task/core/configs/colors_manager.dart';
import 'package:easacc_task/presentation/components/common_appbar.dart';
import 'package:easacc_task/presentation/components/my_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:network_port_scanner/network_port_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:universal_ble/universal_ble.dart';

class ScannedDevicesScreen extends StatefulWidget {
  const ScannedDevicesScreen({super.key});

  @override
  State<ScannedDevicesScreen> createState() => _ScanedDevicesScreenState();
}

class _ScanedDevicesScreenState extends State<ScannedDevicesScreen> {
  final ValueNotifier<DataState> dataState = ValueNotifier(DataState.initial);
  final ValueNotifier<String?> selectedDevice = ValueNotifier(null);
  final ValueNotifier<List<String>> allDevices = ValueNotifier([]);
  final ValueNotifier<List<String>> wifiDevices = ValueNotifier([]);
  final ValueNotifier<List<BleDevice>> bluetoothDevices = ValueNotifier([]);
  late StreamSubscription<BleDevice> blutoothScanStreamSubscription;

  @override
  void initState() {
    init();
    super.initState();
  }

  @override
  void dispose() {
    UniversalBle.stopScan();
    blutoothScanStreamSubscription.cancel();
    wifiDevices.dispose();
    bluetoothDevices.dispose();
    super.dispose();
  }

  // Source - https://stackoverflow.com/a/77636098
  // Posted by Maciej Iwan, modified by community. See post 'Timeline' for change history
  // Retrieved 2025-11-21, License - CC BY-SA 4.0

  Future<bool> requestBluetoothAccess() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
    ].request();

    if (statuses[Permission.bluetoothScan] == PermissionStatus.granted &&
        statuses[Permission.bluetoothConnect] == PermissionStatus.granted) {
      AvailabilityState availabilityState =
          await UniversalBle.getBluetoothAvailabilityState();

      if (availabilityState == AvailabilityState.poweredOn) {
        return true;
      } else {
        return await UniversalBle.enableBluetooth();
      }
    }
    return false;
  }

  Future<void> startBluetoothScan() async {
    await requestBluetoothAccess();
    try {
      await UniversalBle.startScan();

      // UniversalBle.onScanResult = (BleDevice device) {
      //   bluetoothDevices.value = [...bluetoothDevices.value, device];
      //   dataState.value = DataState.loaded;
      // };
      blutoothScanStreamSubscription = UniversalBle.scanStream.listen((device) {
        bluetoothDevices.value = [...bluetoothDevices.value, device];
        dataState.value = DataState.loaded;
      });
    } on Exception catch (e, s) {
      log(e.toString(), stackTrace: s);
      dataState.value = DataState.error;
    }
  }

  Future<void> init() async {
    await scanWifiDevices();
    await startBluetoothScan();
    allDevices.value = [
      ...wifiDevices.value,
      ...bluetoothDevices.value.map((e) => e.deviceId),
    ];
    Future.delayed(Durations.long2, () {
      dataState.value = DataState.loaded;
    });
  }

  Future<void> scanWifiDevices() async {
    String address = '192.168.1.1';
    final String subnet = address.substring(0, address.lastIndexOf('.'));
    final adresses = await NetworkScanner.scanNetwork(
      port: 22,
      customSubnet: subnet,
      timeout: 10000,
      skipDeviceIP: false,
    );

    log(adresses.toString());
    wifiDevices.value = adresses;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppbar(title: 'Your Devices'),
      body: ValueListenableBuilder(
        valueListenable: dataState,
        builder: (context, value, child) {
          switch (dataState.value) {
            case DataState.initial:
            case DataState.loading:
              return const Center(child: CircularProgressIndicator());
            case DataState.error:
              return const Center(
                child: Text('An error happened while scanning for the devices'),
              );
            case DataState.loaded:
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: allDevices.value.isEmpty
                      ? Text('No bluetooth or network devices found')
                      : ValueListenableBuilder(
                          valueListenable: selectedDevice,
                          builder: (context, value, child) {
                            return MyDropDownTextField(
                              value: value,
                              hintText:
                                  'You can select bluetooth and network devices',
                              dataList: allDevices.value.asMap().map((
                                key,
                                value,
                              ) {
                                return MapEntry(value, value);
                              }),
                              onChanged: (newValue) =>
                                  selectedDevice.value = newValue,
                              itemBuilder: (item) => DropdownMenuItem(
                                value: item.value,
                                child: Text(
                                  item.value,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: ColorsManager.textBlack,
                                  ),
                                ),
                              ),
                              selectedItemBuilder: (item) => Text(
                                item.value,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: ColorsManager.textBlack,
                                ),
                              ),
                            );
                          },
                        ),
                ),
              );
          }
        },
      ),
    );
  }
}

enum DataState { initial, loading, loaded, error }
