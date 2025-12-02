import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/photo_viewmodel.dart';
import '../../domain/entities/photo.dart';
import '../routes/app_routes.dart';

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
          () => context.read<PhotoViewModel>().loadPhotos(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PhotoViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Picsum Gallery'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // ───── Búsqueda + Dropdown ─────
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: const InputDecoration(
                          labelText: 'Buscar por autor o ID',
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
                            DropdownMenuItem(value: 10, child: Text('10')),
                            DropdownMenuItem(value: 20, child: Text('20')),
                            DropdownMenuItem(value: 50, child: Text('50')),
                          ],
                          onChanged: (value) {
                            if (value != null) vm.changePageSize(value);
                          },
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),

          // ───── Contenido: Grid ─────
          Expanded(
            child: Builder(
              builder: (_) {
                if (vm.loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (vm.error != null) {
                  return Center(
                    child: Text('Error: ${vm.error}'),
                  );
                }
                if (vm.photos.isEmpty) {
                  return const Center(child: Text('No hay resultados.'));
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
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 3 / 4,
                      ),
                      itemCount: vm.photos.length,
                      itemBuilder: (_, index) {
                        final Photo photo = vm.photos[index];

                        return GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.detail,
                              arguments: photo,
                            );
                          },
                          child: Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Column(
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(18),
                                    ),
                                    child: Image.network(
                                      photo.imageUrl,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'ID: ${photo.id}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  child: Text(
                                    photo.author,
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(height: 6),
                              ],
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

          // ───── Paginación ─────
          Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Página: ${vm.currentPage}'),
                Row(
                  children: [
                    TextButton.icon(
                      onPressed: vm.currentPage > 1 ? vm.previousPage : null,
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
    );
  }
}
