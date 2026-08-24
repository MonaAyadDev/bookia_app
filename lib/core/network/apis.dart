// base url and endpoints

abstract class Apis {
  static const String baseUrl = 'https://ecommerce.routemisr.com/api/v1';

  static const String signup = '/auth/signup';
  static const String signin = '/auth/signin';
  static const String forgotPassword = '/auth/forgotPasswords';
  static const String verifyResetCode = '/auth/verifyResetCode';
  static const String resetPassword = '/auth/resetPassword';
  static const String verifyToken = '/auth/verifyToken';

  static const String changeMyPassword = '/users/changeMyPassword';
  static const String updateMe = '/users/updateMe';
  static const String getAllUsers = '/users';
  // home
  static const sliders = '/sliders';
  static const productsBestseller = '/products-bestseller';

  // wishlist
  static const wishlist = '/wishlist';
  static const addToWishlist = '/add-to-wishlist';
  static const removeFromWishlist = '/remove-from-wishlist';

  // cart
  static const cart = '/cart';
  static const addToCart = '/add-to-cart';
  static const removeFromCart = '/remove-from-cart';
  static const updateCart = '/update-cart';
  static const checkout = '/checkout';

  // place order
  static const governorates = '/governorates';

  // profile
  static const profile = '/profile';
  static const updateProfile = '/update-profile';
}
