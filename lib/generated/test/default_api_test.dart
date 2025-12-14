import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for DefaultApi
void main() {
  final instance = Openapi().getDefaultApi();

  group(DefaultApi, () {
    // Get latest rates for base currency
    //
    //Future<Response> latestBaseGet(String base_) async
    test('test latestBaseGet', () async {
      // TODO
    });

  });
}
