import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:test_bor_app/features/profile/data/profile_model.dart';
import '../../../core/graphql/graphql_client.dart';

class ProfileService {
  Future<ProfileModel> getProfile(String token) async {
    final client = buildClient(
      token,
      "https://api.testbor.com/profile/graphql",
    );

    const query = r'''
    query Profile {
      profile {
        addressLine
        birthDate
        email
        firstName
        gender
        id
        imageUrl
        jurisdictionId
        language
        lastName
        missingFields
        patronymic
        phone
        referralCode
        roles
        schoolId
        username
      }
    }
  ''';

    final result = await client.query(
      QueryOptions(document: gql(query), fetchPolicy: FetchPolicy.noCache),
    );

    if (result.hasException) {
      throw Exception(result.exception.toString());
    }

    final data = result.data?["profile"];

    if (data == null) {
      throw Exception("Profile ma'lumotlari topilmadi");
    }

    return ProfileModel.fromJson(data);
  }
}
