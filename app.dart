import 'dart:io';

Future<void> main() async {
  final server = await HttpServer.bind(
    InternetAddress.loopbackIPv4, // 127.0.0.1
    8080, // Port
  );

  print('Server running on http://${server.address.host}:${server.port}');

  await for (HttpRequest request in server) {
    if (request.uri.path == '/hello') {
      request.response
        ..headers.contentType = ContentType.text
        ..write('Hello, Dart beginner!')
        ..close();
    } else {
      request.response
        ..statusCode = HttpStatus.notFound
        ..write('404 - Not Found')
        ..close();
    }
  }
}
