import 'package:graphql_flutter/graphql_flutter.dart';
import '../../../core/graphql/graphql_client.dart';
import 'auth_model.dart';
class AuthService {
  final client = GraphQLClient(
    link: HttpLink("https://api.testbor.com/auth/graphql"),
    cache: GraphQLCache(),
  );
  Future<Map<String, dynamic>?> anonymousToken() async {
    const query = r'''
      query AnonymousToken {
        anonymousToken {
          refreshToken
          token
        }
      }
    ''';

    final result = await client.query(QueryOptions(document: gql(query)));

    return result.data?["anonymousToken"];
  }

  Future<bool> requestOtp({
    required String phone,
    required String token,
  }) async {
    final client = buildClient(token, "https://api.testbor.com/auth/graphql");

    const mutation = r'''
      mutation Otp($phone: String!) {
        otp {
          createForPhone(phone: $phone)
        }
      }
    ''';

    final result = await client.mutate(
      MutationOptions(document: gql(mutation), variables: {"phone": phone}),
    );

    if (result.hasException) {
      throw Exception(result.exception.toString());
    }

    return result.data?["otp"]["createForPhone"] ?? false;
  }

  Future<AuthModel> loginOrSignup({
    required String phone,
    required String pinCode,
  }) async {
    final client = GraphQLClientFactory(
      "https://api.testbor.com/auth/graphql",
    ).build();

    const mutation = r'''
    mutation LoginOrSignup($phone: String!, $pinCode: String!) {
      loginOrSignup(phone: $phone, pinCode: $pinCode) {
        refreshToken
        token
      }
    }
  ''';

    final result = await client.mutate(
      MutationOptions(
        document: gql(mutation),
        variables: {"phone": phone, "pinCode": pinCode},
      ),
    );

    if (result.hasException) {
      throw Exception(result.exception.toString());
    }

    final data = result.data?["loginOrSignup"];

    return AuthModel.fromJson(data);
  }
}
