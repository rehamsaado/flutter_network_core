/// Abstract contract for checking network connectivity.
/// Consumers can plug in any connectivity checker (e.g., internet_connection_checker, connectivity_plus).
abstract class NetworkInfo {
  Future<bool> get isConnected;
}
