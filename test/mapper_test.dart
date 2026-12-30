import 'package:flutter_network_core/flutter_network_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('exceptionToFailure', () {
    test('ServerException -> ServerFailure', () {
      const e = ServerException('boom', 500);
      final f = exceptionToFailure(e);
      expect(f, isA<ServerFailure>());
      expect(f.message, 'boom');
      expect(f.statusCode, 500);
    });

    test('NetworkException -> NetworkFailure', () {
      const e = NetworkException('No Internet Connection');
      final f = exceptionToFailure(e);
      expect(f, isA<NetworkFailure>());
      expect(f.message, 'No Internet Connection');
    });

    test('UnauthorizedException -> UnauthorizedFailure', () {
      const e = UnauthorizedException('no token');
      final f = exceptionToFailure(e);
      expect(f, isA<UnauthorizedFailure>());
      expect(f.statusCode, 401);
    });

    test('NotFoundException -> NotFoundFailure', () {
      const e = NotFoundException('missing');
      final f = exceptionToFailure(e);
      expect(f, isA<NotFoundFailure>());
      expect(f.statusCode, 404);
    });

    test('TimeoutException -> TimeoutFailure', () {
      const e = TimeoutException();
      final f = exceptionToFailure(e);
      expect(f, isA<TimeoutFailure>());
    });

    test('CacheException -> CacheFailure', () {
      const e = CacheException();
      final f = exceptionToFailure(e);
      expect(f, isA<CacheFailure>());
    });
  });
}
