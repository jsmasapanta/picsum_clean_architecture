import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/pokemon_viewmodel.dart';
import '../../domain/entities/pokemon.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
          () => context.read<PokemonViewModel>().loadPokemons(),
    );
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PokemonViewModel>();
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        // 🖼 Fondo con imagen
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage("assets/fondo_pokemon.png"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.85), // suaviza para leer mejor
              BlendMode.srcATop,
            ),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ───────── AppBar simple ─────────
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
                    const Text(
                      'Pokédex',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 48), // para equilibrar el layout
                  ],
                ),
              ),

              // ───────── Filtros (búsqueda + dropdown) ─────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: const InputDecoration(
                              labelText: 'Buscar Pokémon',
                              prefixIcon: Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius:
                                BorderRadius.all(Radius.circular(12)),
                              ),
                              isDense: true,
                            ),
                            onChanged: vm.updateSearch,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text(
                              'Por página',
                              style: TextStyle(fontSize: 12),
                            ),
                            DropdownButton<int>(
                              value: vm.pageSize,
                              items: const [
                                DropdownMenuItem(
                                  value: 10,
                                  child: Text('10'),
                                ),
                                DropdownMenuItem(
                                  value: 20,
                                  child: Text('20'),
                                ),
                                DropdownMenuItem(
                                  value: 50,
                                  child: Text('50'),
                                ),
                              ],
                              onChanged: (value) {
                                if (value != null) {
                                  vm.changePageSize(value);
                                }
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // ───────── GRID de bloques ─────────
              Expanded(
                child: Builder(
                  builder: (_) {
                    if (vm.loading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    if (vm.error != null) {
                      return Center(
                        child: Text(
                          'Error: ${vm.error}',
                          style: TextStyle(color: theme.colorScheme.error),
                        ),
                      );
                    }
                    if (vm.pokemons.isEmpty) {
                      return const Center(
                        child: Text('No hay resultados'),
                      );
                    }

                    return LayoutBuilder(
                      builder: (context, constraints) {
                        int crossAxisCount = 2;
                        if (constraints.maxWidth > 900) {
                          crossAxisCount = 4;
                        } else if (constraints.maxWidth > 600) {
                          crossAxisCount = 3;
                        }

                        return GridView.builder(
                          padding:
                          const EdgeInsets.fromLTRB(16, 0, 16, 8),
                          gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 3 / 4,
                          ),
                          itemCount: vm.pokemons.length,
                          itemBuilder: (_, index) {
                            final Pokemon p = vm.pokemons[index];
                            final name = _capitalize(p.name);

                            return GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  '/detalle',
                                  arguments: p,
                                );
                              },
                              child: Card(
                                elevation: 4,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFFFF3F2),
                                        Color(0xFFFFF9F5),
                                      ],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      const SizedBox(height: 8),
                                      // Imagen grande centrada
                                      Hero(
                                        tag: 'pokemon_${p.id}',
                                        child: SizedBox(
                                          height: 90,
                                          child: Image.network(
                                            p.imagenUrl,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      // ID
                                      Text(
                                        '#${p.id}',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey.shade700,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      // Nombre
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0,
                                        ),
                                        child: Text(
                                          name,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),

              // ───────── Paginación ─────────
              Padding(
                padding:
                const EdgeInsets.fromLTRB(16, 4, 16, 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Página: ${vm.currentPage + 1}'),
                    Row(
                      children: [
                        TextButton.icon(
                          onPressed:
                          vm.currentPage == 0 ? null : vm.previousPage,
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Anterior'),
                        ),
                        const SizedBox(width: 8),
                        TextButton.icon(
                          onPressed: vm.nextPage,
                          icon: const Icon(Icons.arrow_forward),
                          label: const Text('Siguiente'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
