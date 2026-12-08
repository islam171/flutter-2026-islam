abstract final class ApiEndpoints {
  static const baseUrl = 'https://jsonplaceholder.typicode.com';

  static const users = '/users';
  static String userById(int id) => '/users/$id';
}
