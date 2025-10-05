/// Wraps the type of http requests allowed with it's associated string value
///
enum RequestType {
  get('GET'),
  post('POST'),
  put('PUT'),
  patch('PATCH'),
  head('HEAD'),
  delete('DELETE'),
  upload('UPLOAD');

  final String method;

  const RequestType(this.method);
}
