import 'package:flutter/material.dart';

import '../../config/theme.dart';
import '../../models/estado_solicitud.dart';

/// Pantalla interna de revisión del sistema de color.
///
/// Solo se registra en el router cuando la app corre en modo debug
/// (`kDebugMode`). Sirve para validar los tokens sobre fondo real en el
/// teléfono, sin depender de Figma.
class PaletaScreen extends StatelessWidget {
  const PaletaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPalette.background,
      appBar: AppBar(title: const Text('Sistema de color')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: const [
          _Seccion(
            titulo: 'Marca',
            descripcion:
                'El marino estructura, el carmesí acciona, '
                'el terracota da calidez.',
            swatches: [
              _Swatch(
                nombre: 'Carmesí',
                hex: '#B5202A',
                color: AppPalette.carmesi,
                texto: AppPalette.onPrimary,
              ),
              _Swatch(
                nombre: 'Azul marino',
                hex: '#1B396A',
                color: AppPalette.azulMarino,
                texto: AppPalette.onSecondary,
              ),
              _Swatch(
                nombre: 'Rojo vibrante',
                hex: '#D9382E',
                color: AppPalette.rojoVibrante,
                texto: AppPalette.onPrimary,
              ),
              _Swatch(
                nombre: 'Terracota',
                hex: '#E9772A',
                color: AppPalette.terracota,
                texto: AppPalette.onAccent,
              ),
            ],
          ),
          SizedBox(height: 24),
          _Seccion(
            titulo: 'Neutros',
            descripcion: 'Fondo general, superficies y bordes.',
            swatches: [
              _Swatch(
                nombre: 'Blanco puro',
                hex: '#FFFFFF',
                color: AppPalette.blanco,
              ),
              _Swatch(
                nombre: 'Blanco roto',
                hex: '#F9F9F9',
                color: AppPalette.blancoRoto,
              ),
              _Swatch(
                nombre: 'Gris claro',
                hex: '#E8E8E8',
                color: AppPalette.grisClaro,
              ),
              _Swatch(
                nombre: 'Gris medio',
                hex: '#CCCCCC',
                color: AppPalette.grisMedio,
              ),
              _Swatch(
                nombre: 'Fondo general',
                hex: '#F4F4F6',
                color: AppPalette.grisFondo,
              ),
            ],
          ),
          SizedBox(height: 24),
          _SeccionTexto(),
          SizedBox(height: 24),
          _SeccionEstados(),
          SizedBox(height: 24),
          _SeccionComponentes(),
          SizedBox(height: 24),
          _SeccionContraste(),
        ],
      ),
    );
  }
}

class _Seccion extends StatelessWidget {
  const _Seccion({
    required this.titulo,
    required this.descripcion,
    required this.swatches,
  });

  final String titulo;
  final String descripcion;
  final List<_Swatch> swatches;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Titulo(titulo),
        const SizedBox(height: 4),
        Text(
          descripcion,
          style: const TextStyle(fontSize: 12, color: AppPalette.textMuted),
        ),
        const SizedBox(height: 12),
        Wrap(spacing: 10, runSpacing: 10, children: swatches),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.nombre,
    required this.hex,
    required this.color,
    this.texto = AppPalette.textBody,
  });

  final String nombre;
  final String hex;
  final Color color;
  final Color texto;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 78,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(color: AppPalette.borderInput),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            nombre,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: texto,
            ),
          ),
          Text(
            hex,
            style: TextStyle(fontSize: 11, color: texto.withValues(alpha: 0.8)),
          ),
        ],
      ),
    );
  }
}

class _SeccionTexto extends StatelessWidget {
  const _SeccionTexto();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Titulo('Texto'),
        const SizedBox(height: 4),
        const Text(
          'Jerarquía tipográfica sobre superficie blanca.',
          style: TextStyle(fontSize: 12, color: AppPalette.textMuted),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppPalette.surface,
            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            border: Border.all(color: AppPalette.outline),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Título principal',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppPalette.textTitle,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Texto de cuerpo e inputs',
                style: TextStyle(fontSize: 14, color: AppPalette.textBody),
              ),
              SizedBox(height: 8),
              Text(
                'Metadatos y pie de página',
                style: TextStyle(fontSize: 12, color: AppPalette.textMuted),
              ),
              SizedBox(height: 8),
              Text(
                'Texto deshabilitado',
                style: TextStyle(fontSize: 14, color: AppPalette.textDisabled),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SeccionEstados extends StatelessWidget {
  const _SeccionEstados();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Titulo('Estados de solicitud'),
        const SizedBox(height: 4),
        const Text(
          'Texto oscuro sobre contenedor suave en cada estado.',
          style: TextStyle(fontSize: 12, color: AppPalette.textMuted),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final estado in EstadoSolicitud.values)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: estado.colorFondo,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  estado.etiqueta,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: estado.color,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _SeccionComponentes extends StatelessWidget {
  const _SeccionComponentes();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Titulo('Componentes'),
        const SizedBox(height: 12),
        ElevatedButton(onPressed: () {}, child: const Text('Acción principal')),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: () {},
          child: const Text('Acción secundaria'),
        ),
        const SizedBox(height: 10),
        const TextField(
          decoration: InputDecoration(
            labelText: 'Correo institucional',
            hintText: 'usuario@uci.cu',
            prefixIcon: Icon(Icons.alternate_email),
          ),
        ),
        const SizedBox(height: 10),
        Switch(value: true, onChanged: (_) {}),
      ],
    );
  }
}

class _SeccionContraste extends StatelessWidget {
  const _SeccionContraste();

  static const List<(String, String)> _filas = [
    ('Blanco sobre carmesí', '6.55:1'),
    ('Blanco sobre azul marino', '11.41:1'),
    ('Cuerpo #666666 sobre #F9F9F9', '5.45:1'),
    ('Pie #767676 sobre blanco', '4.54:1'),
    ('Azul interactivo sobre blanco', '6.67:1'),
    ('Blanco sobre terracota (no usar)', '2.94:1'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Titulo('Contraste'),
        const SizedBox(height: 4),
        const Text(
          'Referencia WCAG AA (mínimo 4.5:1 para texto normal).',
          style: TextStyle(fontSize: 12, color: AppPalette.textMuted),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppPalette.surface,
            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            border: Border.all(color: AppPalette.outline),
          ),
          child: Column(
            children: [
              for (final (etiqueta, ratio) in _filas)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          etiqueta,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppPalette.textBody,
                          ),
                        ),
                      ),
                      Text(
                        ratio,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppPalette.textTitle,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Titulo extends StatelessWidget {
  const _Titulo(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppPalette.textTitle,
      ),
    );
  }
}
