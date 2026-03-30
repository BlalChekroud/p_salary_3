import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:p_salary_3/data/database.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});

final loggedInProfProvider = StateProvider<Prof?>((ref) => null);

class ThemeNotifier extends StateNotifier<ThemeMode> {
  final SharedPreferences prefs;
  ThemeNotifier(this.prefs) : super(_loadTheme(prefs));

  static ThemeMode _loadTheme(SharedPreferences prefs) {
    final theme = prefs.getString('theme') ?? 'system';
    if (theme == 'light') return ThemeMode.light;
    if (theme == 'dark') return ThemeMode.dark;
    return ThemeMode.system;
  }

  void toggleTheme(bool isDark) {
    state = isDark ? ThemeMode.dark : ThemeMode.light;
    prefs.setString('theme', isDark ? 'dark' : 'light');
  }
}

final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return ThemeNotifier(prefs);
});

class LocaleNotifier extends StateNotifier<Locale> {
  final SharedPreferences prefs;
  LocaleNotifier(this.prefs) : super(_loadLocale(prefs));

  static Locale _loadLocale(SharedPreferences prefs) {
    final lang = prefs.getString('language') ?? 'fr';
    return Locale(lang);
  }

  void setLocale(String langCode) {
    state = Locale(langCode);
    prefs.setString('language', langCode);
  }
}

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LocaleNotifier(prefs);
});

// Simple Localization Class
class S {
  final Locale locale;
  S(this.locale);

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'PS - Salary Manager',
      'professors': 'Professors',
      'etablissements': 'Establishments',
      'matieres': 'Subjects',
      'contrats': 'Contracts',
      'seances': 'Sessions',
      'add': 'Add',
      'edit': 'Edit',
      'delete': 'Delete',
      'confirm_delete': 'Are you sure you want to delete this item?',
      'cancel': 'Cancel',
      'save': 'Save',
      'username': 'Username',
      'email': 'Email',
      'password': 'Password',
      'role': 'Role',
      'name': 'Name',
      'tarif': 'Rate',
      'month_year': 'Month/Year',
      'salary': 'Salary',
      'total_salary': 'Total Salary',
      'monthly_report': 'Monthly Report',
      'dark_mode': 'Dark Mode',
      'language': 'Language',
      'no_data': 'No data available',
      'login': 'Login',
      'register': 'Register',
      'logout': 'Logout',
      'invalid_login': 'Invalid email or password',
      'email_exists': 'Email already exists',
      'remember_me': 'Remember me',
      'change_password': 'Change Password',
      'students': 'Students',
      'points': 'Points',
      'positive_points': 'Positive Points',
      'negative_points': 'Negative Points',
      'old_password': 'Old Password',
      'new_password': 'New Password',
      'password_changed': 'Password changed successfully',
      'wrong_old_password': 'Wrong old password',
      'import_file': 'Import File (Excel/PDF)',
      'import_success': 'Students imported successfully',
      'import_error': 'Error importing file',
      'export': 'Export',
      'export_pdf': 'Export to PDF',
      'export_excel': 'Export to Excel',
      'file_saved': 'File saved successfully',
      'add_seance': 'Add Session',
      'edit_seance': 'Edit Session',
      'date': 'Date',
      'nbr_heures': 'Number of Hours',
    },
    'fr': {
      'app_title': 'PS - Gestion de Salaire',
      'professors': 'Professeurs',
      'etablissements': 'Établissements',
      'matieres': 'Matières',
      'contrats': 'Contrats',
      'seances': 'Séances',
      'add': 'Ajouter',
      'edit': 'Modifier',
      'delete': 'Supprimer',
      'confirm_delete': 'Voulez-vous vraiment supprimer cet élément ?',
      'cancel': 'Annuler',
      'save': 'Enregistrer',
      'username': 'Nom d\'utilisateur',
      'email': 'E-mail',
      'password': 'Mot de passe',
      'role': 'Rôle',
      'name': 'Nom',
      'tarif': 'Tarif',
      'month_year': 'Mois/Année',
      'salary': 'Salaire',
      'total_salary': 'Salaire Total',
      'monthly_report': 'Rapport Mensuel',
      'dark_mode': 'Mode Sombre',
      'language': 'Langue',
      'no_data': 'Aucune donnée disponible',
      'login': 'Connexion',
      'register': 'Inscription',
      'logout': 'Déconnexion',
      'invalid_login': 'E-mail ou mot de passe invalide',
      'email_exists': 'Cet e-mail existe déjà',
      'remember_me': 'Se souvenir de moi',
      'change_password': 'Changer le mot de passe',
      'students': 'Étudiants',
      'points': 'Points',
      'positive_points': 'Points Positifs',
      'negative_points': 'Points Négatifs',
      'old_password': 'Ancien mot de passe',
      'new_password': 'Nouveau mot de passe',
      'password_changed': 'Mot de passe changé avec succès',
      'wrong_old_password': 'Ancien mot de passe incorrect',
      'import_file': 'Importer un fichier (Excel/PDF)',
      'import_success': 'Étudiants importés avec succès',
      'import_error': 'Erreur lors de l\'importation',
      'export': 'Exporter',
      'export_pdf': 'Exporter en PDF',
      'export_excel': 'Exporter en Excel',
      'file_saved': 'Fichier enregistré avec succès',
      'add_seance': 'Ajouter une séance',
      'edit_seance': 'Modifier la séance',
      'date': 'Date',
      'nbr_heures': 'Nombre d\'heures',
    },
    'ar': {
      'app_title': 'PS - مدير الرواتب',
      'professors': 'الأساتذة',
      'etablissements': 'المؤسسات',
      'matieres': 'المواد',
      'contrats': 'العقود',
      'seances': 'الحصص',
      'add': 'إضافة',
      'edit': 'تعديل',
      'delete': 'حذف',
      'confirm_delete': 'هل أنت متأكد من حذف هذا العنصر؟',
      'cancel': 'إلغاء',
      'save': 'حفظ',
      'username': 'اسم المستخدم',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'role': 'الدور',
      'name': 'الاسم',
      'tarif': 'التعريفة',
      'month_year': 'الشهر/السنة',
      'salary': 'الراتب',
      'total_salary': 'إجمالي الراتب',
      'monthly_report': 'التقرير الشهري',
      'dark_mode': 'الوضع الليلي',
      'language': 'اللغة',
      'no_data': 'لا توجد بيانات',
      'login': 'تسجيل الدخول',
      'register': 'إنشاء حساب',
      'logout': 'تسجيل الخروج',
      'invalid_login': 'البريد أو كلمة المرور غير صحيحة',
      'email_exists': 'البريد الإلكتروني مسجل مسبقاً',
      'remember_me': 'تذكرني',
      'change_password': 'تغيير كلمة المرور',
      'students': 'الطلاب',
      'points': 'النقاط',
      'positive_points': 'نقاط إيجابية',
      'negative_points': 'نقاط سلبية',
      'old_password': 'كلمة المرور القديمة',
      'new_password': 'كلمة المرور الجديدة',
      'password_changed': 'تم تغيير كلمة المرور بنجاح',
      'wrong_old_password': 'كلمة المرور القديمة غير صحيحة',
      'import_file': 'استيراد ملف (Excel/PDF)',
      'import_success': 'تم استيراد الطلاب بنجاح',
      'import_error': 'خطأ في استيراد الملف',
      'export': 'تصدير',
      'export_pdf': 'تصدير كـ PDF',
      'export_excel': 'تصدير كـ Excel',
      'file_saved': 'تم حفظ الملف بنجاح',
      'add_seance': 'إضافة حصة',
      'edit_seance': 'تعديل الحصة',
      'date': 'التاريخ',
      'nbr_heures': 'عدد الساعات',
    },
  };

  String get(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

final sProvider = Provider<S>((ref) {
  final locale = ref.watch(localeProvider);
  return S(locale);
});
