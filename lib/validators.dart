/// دوال التحقق من المدخلات. كل دالة بترجع رسالة خطأ، أو null إذا المدخل صحيح.
class Validators {
  static String? name(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'الرجاء إدخال اسم المستخدم';
    if (v.length < 3) return 'الاسم يجب أن يكون 3 أحرف على الأقل';
    return null;
  }

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'الرجاء إدخال البريد الالكتروني';
    final regex = RegExp(r'^[\w.\-]+@([\w\-]+\.)+[\w\-]{2,}$');
    if (!regex.hasMatch(v)) return 'صيغة البريد الالكتروني غير صحيحة';
    return null;
  }

  static String? phone(String? value) {
    final v = (value ?? '').replaceAll(' ', '');
    if (v.isEmpty) return 'الرجاء إدخال رقم الهاتف';
    final regex = RegExp(r'^\+?[0-9]{9,14}$');
    if (!regex.hasMatch(v)) return 'رقم الهاتف غير صحيح';
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'الرجاء إدخال كلمة المرور';
    if (v.length < 6) return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
    return null;
  }

  static String? confirmPassword(String? value, String original) {
    final v = value ?? '';
    if (v.isEmpty) return 'الرجاء تأكيد كلمة المرور';
    if (v != original) return 'كلمتا المرور غير متطابقتين';
    return null;
  }
}
