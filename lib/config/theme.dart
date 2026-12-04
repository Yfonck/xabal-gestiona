import 'package:flutter/material.dart';

/// Paleta corporativa de XABAL Gestiona.
///
/// Organizada en tres capas:
/// 1. **Primitivos**: los colores crudos de la marca y los neutros.
/// 2. **Semánticos**: los roles que consumen las pantallas (alias).
/// 3. **Componentes**: `AppTheme` traduce los semánticos a `ThemeData`.
///
/// Regla: ningún `Color(0x...)` debe declararse fuera de este archivo.
/// Las pantallas usan siempre los alias semánticos (`AppPalette.primary`,
/// `AppPalette.textBody`, etc.).
abstract final class AppPalette {
  // -------------------------------------------------------------------------
  // 1. Primitivos de marca
  // -------------------------------------------------------------------------

  /// Rojo carmesí: botones principales, iconos activos y alertas importantes.
  static const Color carmesi = Color(0xFFB5202A);

  /// Azul marino: "Gestiona", títulos principales y encabezados.
  static const Color azulMarino = Color(0xFF1B396A);

  /// Rojo vibrante: solo ondas del login (color de marca gráfica).
  static const Color rojoVibrante = Color(0xFFD9382E);

  /// Naranja terracota: ondas del login y acentos cálidos.
  static const Color terracota = Color(0xFFE9772A);

  // -------------------------------------------------------------------------
  // 2. Neutros
  // -------------------------------------------------------------------------

  /// Blanco puro: tarjetas, modales y texto sobre fondos de color.
  static const Color blanco = Color(0xFFFFFFFF);

  /// Blanco roto: fondo de formularios e inputs.
  static const Color blancoRoto = Color(0xFFF9F9F9);

  /// Gris claro: bordes de tarjetas, separadores y deshabilitados.
  static const Color grisClaro = Color(0xFFE8E8E8);

  /// Gris medio: bordes de inputs en reposo.
  static const Color grisMedio = Color(0xFFCCCCCC);

  /// Fondo general de la aplicación (un punto más claro que [grisClaro] para
  /// que las tarjetas blancas respiren).
  static const Color grisFondo = Color(0xFFF4F4F6);

  /// Gris oscuro: texto de cuerpo e inputs.
  static const Color grisOscuro = Color(0xFF666666);

  /// Gris muy claro: solo texto deshabilitado o decorativo.
  static const Color grisMuyClaro = Color(0xFF999999);

  /// Gris legible: pie de página y metadatos (cumple AA sobre blanco).
  static const Color grisLegible = Color(0xFF767676);

  // -------------------------------------------------------------------------
  // 3. Derivados (tonos y contenedores)
  // -------------------------------------------------------------------------

  /// Carmesí oscuro: estado presionado de botones principales.
  static const Color carmesiOscuro = Color(0xFF8E1620);

  /// Carmesí profundo: errores (distinto del rojo de acción).
  static const Color carmesiProfundo = Color(0xFF9E1B24);

  /// Fondo suave del carmesí (badges y selección).
  static const Color carmesiSuave = Color(0xFFF7E4E5);

  /// Fondo suave del azul marino.
  static const Color marinoSuave = Color(0xFFE4E9F1);

  /// Terracota oscuro: texto y badges legibles (el terracota puro no cumple
  /// contraste con texto blanco).
  static const Color terracotaOscuro = Color(0xFFA85512);

  /// Fondo suave del terracota.
  static const Color terracotaSuave = Color(0xFFFBEADF);

  /// Texto oscuro sobre terracota puro.
  static const Color terracotaTexto = Color(0xFF3A1B00);

  /// Terracota claro: acciones sobre fondo marino (SnackBar).
  static const Color terracotaClaro = Color(0xFFFFD9BE);

  /// Azul interactivo: enlaces, foco, switch, FAB y progreso.
  static const Color azulInteractivo = Color(0xFF2F5AA8);

  /// Verde de éxito (legible como texto).
  static const Color verdeExito = Color(0xFF1E7A4D);

  /// Fondo suave del verde de éxito.
  static const Color verdeSuave = Color(0xFFE6F2EC);

  /// Fondo suave del error.
  static const Color rojoErrorSuave = Color(0xFFF9E3E4);

  /// Borde muy suave (separadores internos).
  static const Color bordeSuave = Color(0xFFF2F2F4);

  // -------------------------------------------------------------------------
  // 4. Alias semánticos
  // -------------------------------------------------------------------------

  // Acción principal
  static const Color primary = carmesi;
  static const Color onPrimary = blanco;
  static const Color primaryPressed = carmesiOscuro;
  static const Color primaryDark = carmesiOscuro;
  static const Color primarySoft = carmesiSuave;
  static const Color cta = carmesi;

  // Estructura / tinta
  static const Color secondary = azulMarino;
  static const Color onSecondary = blanco;
  static const Color secondarySoft = marinoSuave;

  // Interactivo
  static const Color tertiary = azulInteractivo;
  static const Color onTertiary = blanco;
  static const Color tertiarySoft = marinoSuave;

  // Acento cálido
  static const Color accent = terracota;
  static const Color onAccent = terracotaTexto;
  static const Color accentSoft = terracotaSuave;

  // Marca gráfica (ondas del login)
  static const Color brandRed = rojoVibrante;

  // Semánticos de estado
  static const Color warning = terracotaOscuro;
  static const Color onWarning = blanco;
  static const Color warningSoft = terracotaSuave;

  static const Color success = verdeExito;
  static const Color onSuccess = blanco;
  static const Color successSoft = verdeSuave;

  static const Color error = carmesiProfundo;
  static const Color onError = blanco;
  static const Color errorSoft = rojoErrorSuave;

  // Superficies
  static const Color background = grisFondo;
  static const Color surface = blanco;
  static const Color surfaceAlt = blancoRoto;
  static const Color inputFill = blancoRoto;
  static const Color outline = grisClaro;
  static const Color outlineSoft = bordeSuave;
  static const Color borderInput = grisMedio;
  static const Color borderFocus = azulMarino;
  static const Color neutralSoft = grisClaro;
  static const Color disabled = grisClaro;

  // Texto
  static const Color textTitle = azulMarino;
  static const Color textPrimary = azulMarino;
  static const Color textBody = grisOscuro;
  static const Color textSecondary = grisOscuro;
  static const Color textMuted = grisLegible;
  static const Color textDisabled = grisMuyClaro;
  static const Color textOnPrimary = blanco;

  // Feedback
  static const Color snackAction = terracotaClaro;

  /// Velo de modales: azul marino al 45 %.
  static const Color scrim = Color(0x731B396A);
}

/// Colores semánticos que `ColorScheme` no cubre (éxito y advertencia).
///
/// Se exponen como [ThemeExtension] para que estén disponibles en cualquier
/// widget mediante `Theme.of(context).extension<AppColors>()!`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.scrim,
  });

  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color scrim;

  static const AppColors light = AppColors(
    warning: AppPalette.warning,
    onWarning: AppPalette.onWarning,
    warningContainer: AppPalette.warningSoft,
    success: AppPalette.success,
    onSuccess: AppPalette.onSuccess,
    successContainer: AppPalette.successSoft,
    scrim: AppPalette.scrim,
  );

  @override
  AppColors copyWith({
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? scrim,
  }) {
    return AppColors(
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      scrim: scrim ?? this.scrim,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
    );
  }
}

/// Acceso rápido a los colores semánticos desde cualquier `BuildContext`.
extension AppColorsX on BuildContext {
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
}

/// Tema único de la aplicación (solo modo claro).
abstract final class AppTheme {
  /// Radio usado en tarjetas, inputs y modales según el diseño.
  static const double radiusMd = 12;
  static const double radiusLg = 16;

  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppPalette.primary,
      onPrimary: AppPalette.onPrimary,
      primaryContainer: AppPalette.primarySoft,
      onPrimaryContainer: AppPalette.primaryDark,
      secondary: AppPalette.secondary,
      onSecondary: AppPalette.onSecondary,
      secondaryContainer: AppPalette.secondarySoft,
      onSecondaryContainer: AppPalette.secondary,
      tertiary: AppPalette.tertiary,
      onTertiary: AppPalette.onTertiary,
      tertiaryContainer: AppPalette.tertiarySoft,
      onTertiaryContainer: AppPalette.tertiary,
      error: AppPalette.error,
      onError: AppPalette.onError,
      errorContainer: AppPalette.errorSoft,
      onErrorContainer: AppPalette.error,
      surface: AppPalette.surface,
      onSurface: AppPalette.textPrimary,
      onSurfaceVariant: AppPalette.textSecondary,
      surfaceContainerHighest: AppPalette.inputFill,
      outline: AppPalette.outline,
      outlineVariant: AppPalette.outlineSoft,
      shadow: AppPalette.azulMarino,
      scrim: AppPalette.scrim,
      inverseSurface: AppPalette.secondary,
      onInverseSurface: AppPalette.onSecondary,
      inversePrimary: AppPalette.primarySoft,
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppPalette.background,
      splashFactory: InkSparkle.splashFactory,
      // TODO: Validar con PO si se debe incluir el asset de la fuente Inter.
      // Mientras no exista el .ttf en el proyecto se usa la fuente del sistema.
    );

    return base.copyWith(
      extensions: const <ThemeExtension<dynamic>>[AppColors.light],
      appBarTheme: const AppBarTheme(
        backgroundColor: AppPalette.surface,
        foregroundColor: AppPalette.secondary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: AppPalette.secondary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: AppPalette.secondary),
      ),
      cardTheme: const CardThemeData(
        color: AppPalette.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(radiusLg)),
          side: BorderSide(color: AppPalette.outline),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppPalette.primary,
          foregroundColor: AppPalette.onPrimary,
          disabledBackgroundColor: AppPalette.disabled,
          disabledForegroundColor: AppPalette.textDisabled,
          minimumSize: const Size(double.infinity, 48),
          elevation: 0,
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppPalette.tertiary,
          foregroundColor: AppPalette.onTertiary,
          minimumSize: const Size(double.infinity, 48),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppPalette.secondary,
          minimumSize: const Size(double.infinity, 48),
          side: const BorderSide(color: AppPalette.borderInput),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppPalette.tertiary,
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppPalette.tertiary,
        foregroundColor: AppPalette.onTertiary,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppPalette.inputFill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: const TextStyle(color: AppPalette.textMuted),
        labelStyle: const TextStyle(color: AppPalette.textBody),
        prefixIconColor: AppPalette.textBody,
        suffixIconColor: AppPalette.textBody,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
          borderSide: BorderSide(color: AppPalette.borderInput),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
          borderSide: BorderSide(color: AppPalette.borderInput),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
          borderSide: BorderSide(color: AppPalette.borderFocus, width: 1.5),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
          borderSide: BorderSide(color: AppPalette.error),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
          borderSide: BorderSide(color: AppPalette.error, width: 1.5),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => AppPalette.onPrimary,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppPalette.tertiary
              : AppPalette.outline,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppPalette.tertiary
              : AppPalette.outline,
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppPalette.tertiary,
        linearTrackColor: AppPalette.outlineSoft,
      ),
      dividerTheme: const DividerThemeData(
        color: AppPalette.outline,
        thickness: 1,
        space: 1,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppPalette.inputFill,
        selectedColor: AppPalette.primarySoft,
        side: const BorderSide(color: AppPalette.outline),
        labelStyle: const TextStyle(color: AppPalette.textBody),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(24)),
        ),
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: AppPalette.surface,
        surfaceTintColor: Colors.transparent,
        barrierColor: AppPalette.scrim,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(radiusLg)),
        ),
        titleTextStyle: TextStyle(
          color: AppPalette.secondary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        contentTextStyle: TextStyle(
          color: AppPalette.textBody,
          fontSize: 14,
          height: 1.4,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppPalette.surface,
        surfaceTintColor: Colors.transparent,
        modalBarrierColor: AppPalette.scrim,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radiusLg)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppPalette.secondary,
        contentTextStyle: const TextStyle(color: AppPalette.onSecondary),
        actionTextColor: AppPalette.snackAction,
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
        ),
      ),
      listTileTheme: const ListTileThemeData(
        iconColor: AppPalette.secondary,
        textColor: AppPalette.textPrimary,
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppPalette.textTitle,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppPalette.textTitle,
        ),
        titleSmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppPalette.textTitle,
        ),
        bodyLarge: TextStyle(fontSize: 16, color: AppPalette.textBody),
        bodyMedium: TextStyle(fontSize: 14, color: AppPalette.textBody),
        bodySmall: TextStyle(fontSize: 12, color: AppPalette.textMuted),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppPalette.textPrimary,
        ),
      ),
    );
  }
}
