import 'package:flutter/material.dart';
import '../../domain/entities/pokemon.dart';

class DetallePage extends StatelessWidget {
  const DetallePage({super.key});

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  // Descripciones por Pokémon (puedes agregar más)
  String _getDescription(Pokemon p) {
    const descriptions = <int, String>{
      1: "Bulbasaur almacena energía en la semilla de su espalda. Le encanta tomar el sol para fortalecerla.",
      2: "Ivysaur desarrolla un bulbo que florece cuando ha acumulado suficiente energía solar.",
      3: "Venusaur libera un aroma que calma a los Pokémon y estimula el crecimiento de las plantas.",
      4: "Charmander mantiene una llama en su cola que indica su salud y estado de ánimo.",
      5: "Charmeleon es muy combativo y golpea con su cola en llamas para intimidar a sus rivales.",
      6: "Charizard puede derretir rocas con sus llamaradas y prefiere pelear contra enemigos fuertes.",
      7: "Squirtle se protege en su caparazón y expulsa agua con fuerza para atacar.",
      8: "Wartortle simboliza longevidad. Usa su cola peluda para estabilizarse en el agua.",
      9: "Blastoise dispara agua a alta presión desde los cañones de su caparazón.",
      10: "Caterpie desprende un olor fuerte para ahuyentar enemigos. Le encanta comer hojas.",
      11: "Metapod endurece su caparazón para protegerse mientras evoluciona internamente.",
      12: "Butterfree recoge néctar con sus alas, que son capaces de repeler agua.",
      13: "Weedle usa su aguijón venenoso para defenderse de depredadores en el bosque.",
      14: "Kakuna permanece casi inmóvil, pero su interior hierve de energía evolutiva.",
      15: "Beedrill es territorial y ataca en grupo con sus temibles aguijones triples.",
      16: "Pidgey es muy dócil. Prefiere evitar peleas y se defiende levantando arena.",
      17: "Pidgeotto vigila su territorio desde el aire y atrapa presas pequeñas.",
      18: "Pidgeot puede volar a gran velocidad. Sus alas generan potentes ráfagas.",
      19: "Rattata es muy ágil y puede morder casi cualquier cosa para abrirse paso.",
      20: "Raticate usa sus incisivos ultrafortes para cortar madera y atravesar obstáculos.",
    };


    // Si no hay descripción específica, mostramos una genérica
    return descriptions[p.id] ??
        'Este es un ejemplo de pantalla de detalle. Aquí podrías mostrar más '
            'información del Pokémon (tipos, estadísticas, peso, altura, etc.) si la '
            'obtuvieras de otros endpoints de la API.';
  }

  @override
  Widget build(BuildContext context) {
    final Pokemon p =
    ModalRoute.of(context)!.settings.arguments as Pokemon;
    final theme = Theme.of(context);
    final name = _capitalize(p.name);
    final description = _getDescription(p);

    return Scaffold(
      body: Container(
        // 🖼 mismo fondo que en el Home
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage("assets/fondo_pokemon.png"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.9),
              BlendMode.srcATop,
            ),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ───────── AppBar ─────────
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              // ───────── Contenido ─────────
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Imagen central
                        Hero(
                          tag: 'pokemon_${p.id}',
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: theme.colorScheme.onPrimaryContainer
                                  .withOpacity(0.08),
                            ),
                            padding: const EdgeInsets.all(24),
                            child: Image.network(
                              p.imagenUrl,
                              height: 120,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Tarjeta de info
                        Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  style:
                                  theme.textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Chip(
                                      label: Text('ID: #${p.id}'),
                                      avatar: const Icon(
                                        Icons.tag,
                                        size: 18,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  description,
                                  textAlign: TextAlign.justify,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Botón volver
                        FilledButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Volver a la Pokédex'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
