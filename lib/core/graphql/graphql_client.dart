import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:test_bor_app/core/storage/secure_storage.dart';

GraphQLClient buildClient(String token, String url) {
  final HttpLink httpLink = HttpLink(url);

  final AuthLink authLink = AuthLink(getToken: () async => "Bearer $token");

  return GraphQLClient(cache: GraphQLCache(), link: authLink.concat(httpLink));
}

class GraphQLClientFactory {
  final String url;

  GraphQLClientFactory(this.url);

  GraphQLClient build({Function? onLogout}) {
    final httpLink = HttpLink(url);

    final authLink = AuthLink(
      getToken: () async {
        final token = await SecureStorage.getAccess();
        return token != null ? "Bearer $token" : null;
      },
    );
    final errorLink = ErrorLink(
      onException: (request, forward, exception) async* {
        final newToken = await _refreshToken();
        if (newToken != null) {
          final newClient = build(onLogout: onLogout);

          final result7 = await newClient.query(
            QueryOptions(
              document: request.operation.document,
              variables: request.variables,
              fetchPolicy: FetchPolicy.networkOnly,
            ),
          );
        }

        await SecureStorage.clear();
        if (onLogout != null) onLogout!();

        // Original requestni davom ettirish (default behavior)
        yield* forward(request);
      },
    );
    final link = errorLink.concat(authLink).concat(httpLink);

    return GraphQLClient(cache: GraphQLCache(), link: link);
  }

  Future<String?> _refreshToken() async {
    final refresh = await SecureStorage.getRefresh();
    if (refresh == null) return null;

    try {
      final client = GraphQLClient(link: HttpLink(url), cache: GraphQLCache());

      const mutation = r'''
        mutation RefreshToken($refreshToken: String!) {
          refreshToken(refreshToken: $refreshToken) {
            token
            refreshToken
          }
        }
      ''';

      final result = await client.mutate(
        MutationOptions(
          document: gql(mutation),
          variables: {"refreshToken": refresh},
        ),
      );

      if (result.hasException || result.data == null) return null;

      final data = result.data!["refreshToken"];
      if (data == null) return null;

      await SecureStorage.saveAuthenticated(
        data["token"],
        data["refreshToken"],
      );

      return data["token"];
    } catch (_) {
      return null;
    }
  }
}
