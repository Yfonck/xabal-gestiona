# Convenciones de Código y UI

## Convenciones de nomenclatura

| Tipo | Convención | Ejemplo |
|------|------------|---------|
| Clases de dominio | PascalCase, español | `SolicitudBaja`, `EstadoSolicitud` |
| Clases técnicas | PascalCase, inglés | `ApiClient`, `AuthProvider` |
| Variables/métodos | camelCase, español (dominio) | `cargarSolicitudes()`, `estadoActual` |
| Constantes | UPPER_SNAKE_CASE | `API_BASE_URL`, `TIMEOUT_SECONDS` |
| Archivos | snake_case | `solicitud_baja.dart`, `auth_provider.dart` |

## Reglas de código Flutter

1. **Usar `const`**: Siempre que sea posible, usar constructores `const` para reducir reconstrucciones.
2. **Separación de capas**: `screens/` no llama directamente a `services/`, debe pasar por `providers/`.
3. **Manejo de errores**: Todos los métodos de Provider capturan excepciones y establecen `errorMessage`, la UI lo muestra a través de SnackBar o widget de error.
4. **Estados de carga**: Toda pantalla que obtiene datos de forma asíncrona debe manejar tres estados: loading, error, data.
5. **Nunca hardcodear URLs**: Todas las URL base provienen de `config/api_config.dart`.

## Convenciones de UI

### Paleta (fuente única: `lib/config/theme.dart`)

Regla 60/30/10: **60 %** superficies neutras, **30 %** azul marino
(estructura y títulos), **10 %** carmesí y terracota (acción y acentos).
Ningún `Color(0x...)` se declara fuera de `theme.dart`.

| Rol | Hex | Uso |
|-----|-----|-----|
| `AppPalette.primary` | `#B5202A` | Botones principales, ítem activo, alertas |
| `AppPalette.secondary` | `#1B396A` | "Gestiona", títulos, AppBar |
| `AppPalette.tertiary` | `#2F5AA8` | Enlaces, foco, switch, FAB, progreso |
| `AppPalette.accent` | `#E9772A` | Ondas del login y acentos (nunca texto blanco) |
| `AppPalette.brandRed` | `#D9382E` | Solo degradado de las ondas del login |
| `AppPalette.background` | `#F4F4F6` | Fondo general de la app |
| `AppPalette.surface` | `#FFFFFF` | Tarjetas y modales |
| `AppPalette.surfaceAlt` | `#F9F9F9` | Formularios e inputs |
| `AppPalette.outline` | `#E8E8E8` | Bordes de tarjetas y separadores |
| `AppPalette.borderInput` | `#CCCCCC` | Borde de inputs en reposo |
| `AppPalette.textTitle` | `#1B396A` | Títulos |
| `AppPalette.textBody` | `#666666` | Cuerpo e inputs |
| `AppPalette.textMuted` | `#767676` | Pie de página y metadatos |
| `AppPalette.success` | `#1E7A4D` | Confirmaciones y estado Finalizada |
| `AppPalette.warning` | `#A85512` | En Trámite / pendientes (texto legible) |
| `AppPalette.error` | `#9E1B24` | Errores y acciones destructivas |

La pantalla interna `/dev/paleta` (solo `kDebugMode`) muestra todos los
tokens, estados y contrastes sobre fondo real.

| Elemento | Regla |
|----------|-------|
| Tarjetas | `Card` + `elevation: 0`, borde `Border.all(color: AppPalette.outline)` |
| Badge de estado | `EstadoSolicitud.color` sobre `EstadoSolicitud.colorFondo` (Iniciada=azul, En Trámite=terracota, Finalizada=verde, Baja=carmesí) |
| Botones | `ElevatedButton` con `minimumSize: Size(double.infinity, 48)` |
| Fuente | Tamaño predeterminado del sistema, títulos con `fontWeight: FontWeight.w600` |

## Reglas específicas de OpenCode

- No usar el paquete `http`, usar siempre `Dio` a través de `ApiClient`.
- No modificar `pubspec.yaml` sin confirmación.
- Antes de crear una nueva pantalla, verificar si ya existe un Widget similar en `widgets/`.