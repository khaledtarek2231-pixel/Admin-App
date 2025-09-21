class AppLink {
  // static const String server = "https://khaled.lovestoblog.com/ecommerce";
  static const String server = "https://10.0.2.2/ecommerce";
  // static const String server = "https://192.168.0.92/ecommerce";
  static const String imagesstatec = "https://10.0.2.2/ecommerce/upload";
  static const String imagescategories = "$imagesstatec/categories";
  static const String imagesitems = "$imagesstatec/items";

  static const String test = "$server/test.php";
  static const String offers = "$server/offers.php";
  static const String notification = "$server/notification.php";

  // =============================Auth==================================
  static const String loagin = "$server/admin/auth/loagin.php";
  // static const String loagin = "$server/auth/loagin.php";
  static const String verifycode = "$server/auth/verifycode.php";
  static const String resend = "$server/auth/resend.php";
  // =============================ForgetPassword==================================

  static const String checkEmail = "$server/forgetpassword/checkemail.php";
  static const String verifypas = "$server/forgetpassword/verifyepass.php";
  static const String restpassword = "$server/forgetpassword/resetpassword.php";

  // =====================<<<<<Home>>>==================================
  static const String homepage = "$server/home.php";
  static const String items = "$server/items/items.php";
  static const String ratingitems = "$server/items/ratingitems.php";
  static const String search = "$server/items/search.php";

  // =====================<<<<<Favorite>>>==================================
  static const String addfav = "$server/favoritee/add.php";
  static const String removefav = "$server/favoritee/remove.php";
  static const String myfvorite = "$server/favoritee/view.php";
  static const String deletefromfav = "$server/favoritee/deleteffavorite.php";

  // =====================<<<<<Cart>>>==================================
  static const String cartview = "$server/cart/view.php";
  static const String addcart = "$server/cart/add.php";
  static const String deletecart = "$server/cart/delete.php";
  static const String itemscount = "$server/cart/itemscount.php";
  static const String itemsprice = "$server/cart/itemsprice.php";
  // =====================<<<<<Address>>>==================================
  static const String addressview = "$server/address/view.php";
  static const String addaddress = "$server/address/add.php";
  static const String deleteaddress = "$server/address/delete.php";
  // =====================<<<<<Coupon>>>==================================
  static const String coupon = "$server/coupon/chieckcoupon.php";
  // =====================<<<<<CheckOutOrders>>>==================================
  static const String checkoutorders = "$server/orders/checkoutorders.php";
  static const String pendingOrdersDei = "$server/delivery/orders/pending.php";
  static const String acceptedOrdersD = "$server/delivery/orders/accepted.php";
  static const String doneOrdersD = "$server/delivery/orders/done.php";
  static const String approveOrdersD = "$server/delivery/orders/approve.php";
  static const String archiveOrders = "$server/delivery/orders/archive.php";
  static const String detailsOrders = "$server/delivery/orders/details.php";
  static const String rateOrders = "$server/orders/rating_orders.php";
  // =====================<<<<<Categories>>>==================================
  static const String categoriesView = "$server/admin/categories/view.php";
  static const String categoriesAdd = "$server/admin/categories/add.php";
  static const String categoriesEdite = "$server/admin/categories/edite.php";
  static const String categoriesDelete = "$server/admin/categories/delete.php";
  // =====================<<<<<Items>>>==================================
  static const String itemsView = "$server/admin/items/view.php";
  static const String itemsAdd = "$server/admin/items/add.php";
  static const String itemsEdite = "$server/admin/items/edite.php";
  static const String itemsDelete = "$server/admin/items/delete.php";
  // =====================<<<<<Orders>>>==================================

  static const String adminOviewaccapted =
      "$server/admin/order/viewaccapted.php";
  static const String adminOviewpennding =
      "$server/admin/order/viewpennding.php";
  static const String adminOprepaer = "$server/admin/order/prepaer.php";
  static const String adminOapprove = "$server/admin/order/approve.php";
  static const String adminarchive = "$server/admin/order/archive.php";
  static const String adminOdetails = "$server/admin/order/details.php";
  static const String users = "$server/users.php";
}
