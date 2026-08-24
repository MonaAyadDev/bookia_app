import 'package:bookia_app/core/Routes/routes.dart';
import 'package:bookia_app/core/constants/app_color.dart';
import 'package:bookia_app/core/constants/images_app.dart';
import 'package:bookia_app/core/helper/app_dialogs.dart';
import 'package:bookia_app/core/helper/extinsions.dart';
import 'package:bookia_app/core/widgets/app_button.dart';
import 'package:bookia_app/core/widgets/my_arrow_app.dart';
import 'package:bookia_app/core/widgets/my_text_form_field.dart';
import 'package:bookia_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:bookia_app/features/auth/presentation/widgets/end_line.dart';
import 'package:bookia_app/generated/lib/gen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<AuthCubit>();
    return Scaffold(
      appBar: AppBar(leading: MyArrowBack(), leadingWidth: 85.w),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthLoading) {
              AppDialogs.loadingDialog(context);
            } else if (state is AuthSuccess) {
              context.pop();
              context.pushToBase(Routes.mainScreen);
            } else if (state is AuthError) {
              context.pop();
              AppDialogs.errorDialog(
                context,
                message: 'Invalid email or password',
              );
            }
          },
          child: Column(
            children: [
              25.verticalSpace,
              Text(
                LocaleKeys.auth_welcome_back.tr(),
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontSize: 28.sp),
              ),
              45.verticalSpace,
              MyTextFormField(
                hint: LocaleKeys.auth_enter_your_email.tr(),
                keyboardType: TextInputType.emailAddress,
                controller: cubit.emailController,
              ),
              22.verticalSpace,
              MyTextFormField(
                controller: cubit.passwordController,
                hint: LocaleKeys.auth_enter_your_password.tr(),
                keyboardType: TextInputType.visiblePassword,
                ispass: true,
              ),
              5.verticalSpace,
              Row(
                children: [
                  Spacer(),
                  TextButton(
                    onPressed: () {
                      context.pushNamed(Routes.forgotPasswordScreen);
                    },
                    child: Text(LocaleKeys.auth_forgot_password.tr()),
                  ),
                ],
              ),
              15.verticalSpace,
              AppButton(
                text: LocaleKeys.auth_login_now.tr(),
                onPressed: () {
                  cubit.login();
                },
              ),
              22.verticalSpace,

              Row(
                children: [
                  Expanded(child: Divider(color: AppColors.lightTextSecondary)),
                  20.horizontalSpace,
                  Text('OR', style: Theme.of(context).textTheme.bodySmall),
                  20.horizontalSpace,
                  Expanded(child: Divider(color: AppColors.lightTextSecondary)),
                ],
              ),
              22.verticalSpace,
              AppButton(
                text: LocaleKeys.auth_sign_in_with_google.tr(),
                icon: AppImages.googleSvg,
                onPressed: () {},
                isOutlined: true,
              ),
              13.verticalSpace,
              AppButton(
                text: LocaleKeys.auth_sign_in_with_apple.tr(),
                icon: AppImages.appleSvg,
                onPressed: () {},
                isOutlined: true,
              ),
              30.verticalSpace,
              EndLine(
                text: LocaleKeys.auth_dont_have_account.tr(),
                clickText: LocaleKeys.auth_register_now.tr(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
