// ignore_for_file: avoid_print

import 'package:bookia_app/core/helper/cache_helper.dart';
import 'package:bookia_app/core/network/apis.dart';
import 'package:bookia_app/core/network/dio_helper.dart';
import 'package:bookia_app/features/auth/data/models/auth_params.dart';
import 'package:bookia_app/features/auth/data/models/auth_respons/auth_response.dart';

class AuthRepo {
  // ----------------------------------------------------------------------
  // POST /auth/signin
  // Response shape (confirmed in Postman): { message, user, token }
  // token is TOP-LEVEL, not under 'data'.
  // ----------------------------------------------------------------------
  static Future<AuthRespons?> signin(AuthParams data) async {
    try {
      var response = await DioHelper.post(
        endPoint: Apis.signin,
        data: data.toJson(),
      );
      if (response.statusCode == 200) {
        String token = response.data['token'];
        await CacheHelper.setData(key: 'token', value: token);
        AuthRespons authRespons = AuthRespons.fromJson(response.data);
        return authRespons;
      } else {
        return null;
      }
    } catch (e) {
      print('LOGIN ERROR: $e');
      return null;
    }
  }

  // ----------------------------------------------------------------------
  // POST /auth/forgotPasswords
  // Response shape (confirmed in Postman): { statusMsg, message }
  // NO token here — code just sends the reset code to the email.
  // Don't try to read/cache a token from this response.
  // ----------------------------------------------------------------------
  static Future<AuthRespons?> forgetPassword(AuthParams data) async {
    try {
      var response = await DioHelper.post(
        endPoint: Apis.forgotPassword,
        data: data.toJson(),
      );
      if (response.statusCode == 200) {
        return AuthRespons.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      print('FORGET PASSWORD ERROR: $e');
      return null;
    }
  }

  // ----------------------------------------------------------------------
  // POST /auth/verifyResetCode
  // Response shape (confirmed in Postman): { status: "Success" }
  // NO token here either.
  // ----------------------------------------------------------------------
  static Future<AuthRespons?> verifyResetCode(AuthParams data) async {
    try {
      var response = await DioHelper.post(
        endPoint: Apis.verifyResetCode,
        data: data.toJson(),
      );
      if (response.statusCode == 200) {
        return AuthRespons.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      print('VERIFY RESET CODE ERROR: $e');
      return null;
    }
  }

  // ----------------------------------------------------------------------
  // PUT /auth/resetPassword   <-- was DioHelper.post, must be PUT
  // Only succeeds AFTER verifyResetCode succeeded for the same email.
  // Make sure AuthParams here includes `email`, since AuthParams.toJson()
  // needs it — check your createPassword() call in AuthCubit sends it.
  // ----------------------------------------------------------------------
  static Future<AuthRespons?> resetPassword(AuthParams data) async {
    try {
      var response = await DioHelper.put(
        endPoint: Apis.resetPassword,
        data: data.toJson(),
      );
      if (response.statusCode == 200) {
        String? token = response.data['token'];
        if (token != null) {
          await CacheHelper.setData(key: 'token', value: token);
        }
        return AuthRespons.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      print('RESET PASSWORD ERROR: $e');
      return null;
    }
  }

  // ----------------------------------------------------------------------
  // POST /auth/signup
  // ----------------------------------------------------------------------
  static Future<AuthRespons?> signup(AuthParams data) async {
    try {
      var response = await DioHelper.post(
        endPoint: Apis.signup,
        data: data.toJson(),
      );
      if (response.statusCode == 201) {
        String token = response.data['token'];
        await CacheHelper.setData(key: 'token', value: token);
        AuthRespons authRespons = AuthRespons.fromJson(response.data);
        return authRespons;
      } else {
        return null;
      }
    } catch (e) {
      print('SIGNUP ERROR: $e');
      return null;
    }
  }

  // ----------------------------------------------------------------------
  // PUT /users/changeMyPassword  (requires Bearer token header)
  // Response shape (confirmed in Postman): { message, user, token }
  // Was missing from your Repo entirely — added it since you already
  // tested and confirmed this endpoint works.
  // ----------------------------------------------------------------------
  static Future<AuthRespons?> changeMyPassword(AuthParams data) async {
    try {
      String? token = CacheHelper.getData(key: 'token');
      var response = await DioHelper.put(
        endPoint: Apis.changeMyPassword,
        data: data.toJson(),
        header: {'token': token ?? ''},
      );
      if (response.statusCode == 200) {
        String newToken = response.data['token'];
        await CacheHelper.setData(key: 'token', value: newToken);
        return AuthRespons.fromJson(response.data);
      } else {
        return null;
      }
    } catch (e) {
      print('CHANGE PASSWORD ERROR: $e');
      return null;
    }
  }
}