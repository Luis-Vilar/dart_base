//* Utils

//! Just poor and simple implementation to hash strings only for tests dont use in production
String fakeHash(String string) {
  return string
      .replaceAll('a', '1')
      .replaceAll('e', '2')
      .replaceAll('i', '3')
      .replaceAll('o', '4')
      .replaceAll('u', '5')
      .replaceAll('A', '6')
      .replaceAll('E', '7')
      .replaceAll('I', '8')
      .replaceAll('O', '9')
      .replaceAll('U', '0');
}
